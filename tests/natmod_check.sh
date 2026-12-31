#!/bin/bash
# qrio's tests against a native .mpy on a stock Unix port: the example, the
# tests and the encoding names. MICROPYTHON is the port and NATMOD_RUN the
# folder holding qrio.mpy; the release workflow sets both.
set -euo pipefail
export MICROPYPATH="$NATMOD_RUN"
timeout 60 "$MICROPYTHON" examples/qrio_simpletest.py | grep -x 0123456789012345
timeout 300 "$MICROPYTHON" -X heapsize=16M tests/test_qrio.py
timeout 120 "$MICROPYTHON" -X heapsize=16M tests/check_eci.py
