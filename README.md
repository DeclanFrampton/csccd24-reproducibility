# CSCCD(24,5,69) reproducibility materials

This repository contains the computational certificate and verification code accompanying the manuscript *A tight circular single-change covering design on 24 points with block size five* (Declan Messer, 2026). The manuscript has been submitted to a journal but is not yet peer-reviewed, accepted, or published. This repository does not contain the manuscript.

The explicit cyclic sequence contains 69 blocks on symbols 0–23, each of size five. Adjacent blocks, including the last and first, differ by exactly one point. Each of the 276 unordered pairs is introduced exactly once by a change. The compact certificate describes 23 updates and their translates by 8 and 16 modulo 24.

## Verify

Use Python 3 without the `-O` flag; assertions are essential to verification.

```sh
python3 orbit_certificate.py
python3 independent.py blocks69.txt
```

The first check verifies the 92 pair orbit representatives, expands the explicit construction and verifies all 276 pair-introduction events. The independent check reads the explicit block list directly and checks all 276 pairs.

With the official Lean 4.19.0 compiler:

```sh
lean CSCCD24.lean
```

The theorem `CSCCD24.csccd_24_5_69_exact_exists` proves existence with exact pair coverage. The output from the axiom checks should list only standard Lean foundations; the source uses no `sorry` or native-computation trust axiom.

## Files

- `solution24.txt`: 23-update certificate (first line is search score and iteration count).
- `blocks69.txt`: full explicit witness.
- `orbit_certificate.py`, `independent.py`: independently structured deterministic verifiers.
- `CSCCD24.lean`: kernel-checked existence certificate.
- `verify.py`: alternate certificate expansion and check; it writes `blocks69.txt` in the working directory. Run in a scratch directory if needed.
- `diverse.cpp`: stochastic search heuristic (not a proof); compiling/running it is unnecessary for verification. It writes best/near candidate data in its working directory.

## Authorship and acknowledgement

Research directed and reviewed by Declan Messer (Independent researcher, UK; [ORCID](https://orcid.org/0009-0009-9828-3494)). Substantive problem selection, construction search, formalisation, verification, and drafting assistance were provided by ChatGPT Dots (Kernel). The finite existence result can be independently verified from these files; a claim of publication priority is not established solely by this repository.
