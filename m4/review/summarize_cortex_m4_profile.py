#!/usr/bin/env python3
"""Verify a 1,000-run in-KEM profile UART log and recompute its shares."""
import argparse
import json
from pathlib import Path
import re
import statistics


def summarize(raw):
    if raw.count("PROFILE BEGIN") != 1:
        raise ValueError("expected one PROFILE BEGIN marker")
    raw = raw.split("PROFILE BEGIN", 1)[1]
    if "#" not in raw or "ERROR" in raw or raw.count("OK KEYS") != 1000:
        raise ValueError("expected 1,000 successful KEM checks and a completion marker")
    rows = [tuple(map(int, row)) for row in re.findall(
        r"sample (\d+) op (\d+) total (\d+) mul (\d+) calls (\d+)", raw)]
    if [(trial, op) for trial, op, *_ in rows] != [
            (trial, op) for trial in range(1000) for op in range(3)]:
        raise ValueError("missing, duplicate or reordered operation samples")
    result = {}
    for op, name in enumerate(("keygen", "encap", "decap")):
        samples = [row for row in rows if row[1] == op]
        if not all(calls == (2 if op == 2 else 1) and 0 < mul < total
                   for _, _, total, mul, calls in samples):
            raise ValueError(f"invalid multiplication call counts or cycles for {name}")
        total = statistics.median(row[2] for row in samples)
        mul = statistics.median(row[3] for row in samples)
        result[name] = dict(samples=1000, total_median=total, mul_median=mul,
                            share_percent=100 * mul / total)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("log", type=Path)
    args = parser.parse_args()
    print(json.dumps(summarize(args.log.read_text()), indent=2))


if __name__ == "__main__":
    main()
