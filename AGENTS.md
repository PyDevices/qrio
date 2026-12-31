# AGENTS.md

- MicroPython tests need a MicroPython with qrio in it, built from v1.29.0 with `USER_C_MODULES=<this folder>` ([README](README.md#build-it-into-firmware)), or `qrio.mpy` on `MICROPYPATH`. Run `tests/test_qrio.py` and `tests/check_eci.py` with `-X heapsize=16M`.
- On CPython, `pip install .` into a venv and run the same tests from outside the checkout, so the source folder doesn't shadow the extension.
- `tests/fuzz_core.c` builds with gcc and the address sanitizer, no MicroPython: the command is in the [README](README.md#tests).
- `src/qrio_core.c` is shared by two bindings: `src/mod_qrio.c` (firmware and the native module) and `cpython/qrio_cpython.c`. Keep the module tables that only firmware uses under `#if !MICROPY_ENABLE_DYNRUNTIME`, and see the [kit's traps](https://github.com/PyDevices/micropython-natmod) before adding statics.
- List any change to `third_party/quirc/` in its `ORIGIN.txt`.
- The native build needs `MPY_DIR`, pyelftools and `ar`; `NATMOD_KIT_REF` in `natmod/Makefile` pins the kit.
- `MICROPYTHON_ONLY` tells OmniPython's CircuitPython builds to leave qrio out: CircuitPython has its own.
- On a board, a frozen `qrio` wins over `/lib` on MicroPython.
- Releases are tagged `vX.Y.Z` and each new one is marked latest.
- Examples follow one style. Start a file under `examples/` with the three REUSE licence lines, then a docstring: a one-line imperative summary, a short paragraph on what it shows, then `Needs:`, `Run it:` and `Tested on:` in that order, naming only where it ran. Put settings under `# Change these to match your setup.` and a full-sentence comment above each step. Leave out issue numbers, bench port names and session history. A style-only rewrite never changes behaviour.
