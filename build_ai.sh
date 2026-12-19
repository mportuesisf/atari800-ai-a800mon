#!/bin/bash
# Build atari800 with AI interface (Linux/macOS)

set -e

cd "$(dirname "$0")"

# Run autoconf if needed
if [ ! -f configure ]; then
    echo "Running autoreconf..."
    autoreconf -i
fi

# Configure with SDL 1.2 (NOT SDL2 - SDL2 has broken keyboard trigger!)
echo "Configuring with SDL 1.2..."
./configure \
    --with-video=sdl \
    --with-sound=sdl \
    CFLAGS="-O2 -g"

# Build
echo "Building..."
make -j4

echo ""
echo "Build complete!"
echo "Binary: src/atari800"
echo ""
echo "Usage:"
echo "  ./src/atari800 -ai -xl -run your_program.xex"
echo ""
echo "Then connect to socket: /tmp/atari800_ai.sock"
echo "Send JSON commands with length prefix (e.g., '14\\n{\"cmd\":\"ping\"}')"
