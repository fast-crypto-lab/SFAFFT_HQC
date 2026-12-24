#!/usr/bin/env python3
"""Check independent reference arithmetic and benchmark log validation."""
from contextlib import redirect_stdout
import hashlib
from io import StringIO
from pathlib import Path
import random
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

from measure_cortex_m4_multiplication import carryless_mul, source_metadata, summarize


def schoolbook(a, b):
    product = 0
    while a:
        if a & 1:
            product ^= b
        a >>= 1
        b <<= 1
    return product


class ReferenceTests(unittest.TestCase):
    def test_archive_metadata(self):
        with TemporaryDirectory() as temporary:
            root = Path(temporary)
            source = root / "hqc-1/src/common/gf2x.c"
            source.parent.mkdir(parents=True)
            source.write_bytes(b"archive source")
            with patch("measure_cortex_m4_multiplication.subprocess.check_output",
                       side_effect=AssertionError("archive must not query Git")):
                metadata = source_metadata(root)
                self.assertIsNone(metadata["source_commit"])
                self.assertEqual(metadata["source_sha256"]["hqc-1/src/common/gf2x.c"],
                                 hashlib.sha256(source.read_bytes()).hexdigest())
                source.write_bytes(b"modified archive source")
                self.assertNotEqual(source_metadata(root)["source_sha256"], metadata["source_sha256"])

    def test_recursive_product(self):
        rng = random.Random(1)
        for bits in (0, 1, 32, 256, 257, 512, 1024, 2048):
            for _ in range(5):
                a, b = rng.getrandbits(bits), rng.getrandbits(bits)
                self.assertEqual(carryless_mul(a, b), schoolbook(a, b))

    def test_samples_and_errors(self):
        samples = 1000
        state = 0x6d2b79f5
        lines = []
        for run in range(samples):
            operands = []
            for _ in range(2):
                state ^= (state << 13) & 0xffffffff
                state ^= state >> 17
                state ^= (state << 5) & 0xffffffff
                operands.append(state)
            digest = hashlib.sha256(schoolbook(*operands).to_bytes(8, "little")).hexdigest()
            lines.append(f"SAMPLE bits=32 trial={run} cycles={2**40} sha256={digest}")
        raw = "\n".join(lines) + "\nMULTIPLICATION COMPLETE\nMULTIPLICATION END"
        with redirect_stdout(StringIO()):
            result = summarize(raw, [32], samples)["32"]
            self.assertEqual(result["verified"], samples)
            self.assertEqual(result["median"], 2**40)
            self.assertEqual(result["discarded_samples"], 0)
            for bad in (raw.replace("trial=1 ", "trial=0 "),
                        raw.replace(digest, "0" * 64), raw + "\nFAIL",
                        raw.replace("MULTIPLICATION COMPLETE", "")):
                with self.assertRaises(ValueError):
                    summarize(bad, [32], samples)


if __name__ == "__main__":
    unittest.main()
