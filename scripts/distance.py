#!/usr/bin/env python3

import sys
from difflib import SequenceMatcher

if len(sys.argv) != 3:
    print("Usage: ./scripts/distance.py <generated_file> <reference_file>")
    print("Computes text similarity between two files (0-100)")
    sys.exit(1)

with open(sys.argv[1]) as f:
    generated = f.read()
with open(sys.argv[2]) as f:
    original = f.read()

sm = SequenceMatcher(None, generated, original)
percent = sm.ratio() * 100

print(f"{percent:.2f}")
