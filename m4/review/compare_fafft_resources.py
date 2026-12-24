#!/usr/bin/env python3
"""Measure SFAFFT and the paper's FAFFT baseline with one physical-board harness."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import time

import serial
from evaluate_cortex_m4 import ROOT, PQM4, implementation_name, stage


def command(args, log, cwd=PQM4):
    with log.open('w') as stream:
        subprocess.run(args, cwd=cwd, stdout=stream, stderr=subprocess.STDOUT, check=True)
    return log.read_text()


def sizes(path, log, archive=False):
    args = ['arm-none-eabi-size'] + (['-t'] if archive else []) + [str(path)]
    raw = command(args, log)
    return dict(zip(('text', 'data', 'bss'), map(int, raw.splitlines()[-1].split()[:3])))


def stack_sample(raw):
    values = [int(value) for value in re.findall(r'(?:keypair|encaps|decaps) stack usage:\s*(\d+)', raw)]
    if len(values) != 3 or raw.count('OK KEYS') != 1 or 'ERROR' in raw or 'FAIL' in raw:
        raise ValueError('incomplete stack measurement or incorrect KEM keys')
    return dict(zip(('keygen', 'encap', 'decap'), values))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--baseline', type=Path, required=True)
    parser.add_argument('--port', required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    baseline = args.baseline.resolve()
    result = {'platform': 'nucleo-l4r5zi', 'clock_hz': 120000000, 'samples': 5,
              'compiler': subprocess.check_output(['arm-none-eabi-gcc', '--version'], text=True).splitlines()[0],
              'pqm4_commit': subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=PQM4, text=True).strip(),
              'source_commits': {}, 'harness_sha256': {}, 'measurements': {}}
    for label, root in [('sfafft', ROOT), ('fafft', baseline)]:
        result['source_commits'][label] = (subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=root, text=True).strip()
                                           if (root / '.git').exists() else None)
    for name in ['mupq/crypto_kem/stack.c', 'common/hal-opencm3.c']:
        result['harness_sha256'][name] = hashlib.sha256((PQM4 / name).read_bytes()).hexdigest()
    for level in (1, 3, 5):
        for label, root in [('sfafft', ROOT), ('fafft', baseline)]:
            folder = output / f'{label}-{level}'
            folder.mkdir(exist_ok=True)
            implementation = folder / 'crypto_kem' / f'hqc-{level}' / 'm4f'
            stage(root / f'hqc-{level}', implementation, 'm4')
            name = implementation_name(implementation)
            binary = PQM4 / f'bin/{name}_stack.bin'
            elf = PQM4 / f'elf/{name}_stack.elf'
            archive = PQM4 / f'obj/lib{name}.a'
            command(['make', 'PLATFORM=nucleo-l4r5zi', 'AIO=1', 'MUPQ_ITERATIONS=1',
                     f'IMPLEMENTATION_PATH={implementation}', str(binary.relative_to(PQM4)), 'libs'],
                    folder / 'build.log')
            entry = {'implementation': sizes(archive, folder / 'archive-size.txt', True),
                     'executable': sizes(elf, folder / 'elf-size.txt'),
                     'firmware_sha256': hashlib.sha256(binary.read_bytes()).hexdigest(),
                     'source_sha256': {str(path.relative_to(implementation)): hashlib.sha256(path.read_bytes()).hexdigest()
                                       for path in sorted(implementation.rglob('*')) if path.is_file()},
                     'stack_samples': []}
            symbols = command(['arm-none-eabi-nm', '-S', '--size-sort', '--radix=d', str(elf)],
                              folder / 'symbols.txt')
            entry['kem_global_buffers'] = {name: int(size) for size, name in
                re.findall(r'^\d+\s+(\d+)\s+[BbDd]\s+(pk|sk_a|sendb|key_a|key_b)$', symbols, re.M)}
            with serial.Serial(args.port, 38400, timeout=1) as uart:
                for sample in range(5):
                    uart.reset_input_buffer()
                    flash = ['st-flash', '--reset', 'write', str(binary), '0x08000000'] if sample == 0 else ['st-flash', 'reset']
                    command(flash, folder / f'reset-{sample}.log')
                    deadline = time.monotonic() + 180
                    lines = []
                    started = False
                    while time.monotonic() < deadline:
                        line = uart.readline().decode('ascii', errors='replace').strip()
                        if line.startswith('================'):
                            started = True
                        if started:
                            lines.append(line)
                        if started and line == '#':
                            break
                    else:
                        raise TimeoutError(f'{label}-{level}: stack output timed out')
                    raw = '\n'.join(lines) + '\n'
                    (folder / f'uart-{sample}.log').write_text(raw)
                    entry['stack_samples'].append(stack_sample(raw))
                    print(f'{label} HQC-{level}: sample {sample+1}/5 OK KEYS', flush=True)
            entry['stack'] = {op: max(row[op] for row in entry['stack_samples']) for op in ('keygen', 'encap', 'decap')}
            entry['static_ram'] = entry['executable']['data'] + entry['executable']['bss']
            entry['peak_ram'] = entry['static_ram'] + max(entry['stack'].values())
            result['measurements'][f'{label}-{level}'] = entry
            (output / 'results.json').write_text(json.dumps(result, indent=2) + '\n')
            print(f'{label} HQC-{level}: Flash={entry["implementation"]["text"]}, static={entry["static_ram"]}, '
                  f'stack={entry["stack"]}, peak={entry["peak_ram"]}', flush=True)
    for level in (1, 3, 5):
        assert result['measurements'][f'sfafft-{level}']['kem_global_buffers'] == result['measurements'][f'fafft-{level}']['kem_global_buffers']
    print('PASS: both implementations include the same KEM global buffers', flush=True)


if __name__ == '__main__':
    main()
