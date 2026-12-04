#!/bin/sh

AMD64_LIB_ROOT="/usr/lib/x86_64-linux-gnu"
I386_LIB_ROOT="/usr/lib/i386-linux-gnu"
if [ "${TARGETARCH}" = "arm64" ]; then
    AMD64_LIB_ROOT="/usr/lib/box64-x86_64-linux-gnu"
    I386_LIB_ROOT="/usr/lib/box64-i386-linux-gnu"
fi

EMULATOR=""
if [ "${TARGETARCH}" = "arm64" ]; then
    EMULATOR="/usr/local/bin/box64"
fi

unset LD_LIBRARY_PATH
LD_LIBRARY_PATH="${AMD64_LIB_ROOT}:${I386_LIB_ROOT}:/srcds:/srcds/bin:/srcds/bin/linux64:/srcds/bin/linux32:/srcds/linux64:/srcds/linux32:/home/steam/Steam/linux64:/home/steam/Steam/linux32"

if [[ -f "${SRCDS_BIN}_x64" ]]; then
    SRCDS_PLATFORM="linux64"
    SRCDS_BIN="${SRCDS_BIN}_x64"
fi

export AMD64_LIB_ROOT
export EMULATOR
export I386_LIB_ROOT
export LD_LIBRARY_PATH
export SRCDS_PLATFORM
export SRCDS_BIN
