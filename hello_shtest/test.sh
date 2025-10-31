#!/bin/bash

# --- begin runfiles.bash initialization v3 ---
# Copy-pasted from the Bazel Bash runfiles library v3.
set -uo pipefail
set +e
f=bazel_tools/tools/bash/runfiles/runfiles.bash
# shellcheck disable=SC1090
source "${RUNFILES_DIR:-/dev/null}/$f" 2>/dev/null ||
	source "$(grep -sm1 "^$f " "${RUNFILES_MANIFEST_FILE:-/dev/null}" | cut -f2- -d' ')" 2>/dev/null ||
	source "$0.runfiles/$f" 2>/dev/null ||
	source "$(grep -sm1 "^$f " "$0.runfiles_manifest" | cut -f2- -d' ')" 2>/dev/null ||
	source "$(grep -sm1 "^$f " "$0.exe.runfiles_manifest" | cut -f2- -d' ')" 2>/dev/null ||
	{
		echo >&2 "ERROR: cannot find $f"
		exit 1
	}
f=
set -e
# --- end runfiles.bash initialization v3 ---

set -eo pipefail

# An example of running the rust_binary target from an sh_test target.

# Get the binary location.
binary=$(rlocation _main/hello_world/hello_world)

# Run it, capturing its output.
output=$($binary)

# Make assertions.
if [ "$output" != "Hello world" ]; then
	echo "output '$output' was not equal to 'Hello world'"
	exit 1
fi

# rlocationpath works the same as in rust_test.
if [ "_main/hello_world/hello_world" != "$HELLO_WORLD_RLOC" ]; then
	echo "HELLO_WORLD_LOC env var was not equal to _main/hello_world/hello_world"
	exit 1
fi

# We can also run rust_test targets from here. The same would
# be expected to work for running data dependency rust_test targets from a
# rust_test.
#
# In my testing, these targets have less trasnparent rlocationpaths by
# default, and so I always access it through rlocationpath provided
# by bazel to the test target.
binary=$(rlocation "$HELLO_ITEST_RLOC")
"$binary"
