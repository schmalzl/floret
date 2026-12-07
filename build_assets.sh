#!/bin/sh
# floret - build_assets.sh POSIX shell script
# Convert assets required for building floret into c++ headers (e.g. .ttf fonts)

set -eu

INPUT_DIR="${1:-assets}"
OUTPUT="${2:-assets.h}"

if [ ! -d "$INPUT_DIR" ]; then
    echo "Error: directory '$INPUT_DIR' does not exist."
    exit 1
fi

OUTPUT_DIR=$(dirname "$OUTPUT")
mkdir -p "$OUTPUT_DIR"

# Header
cat > "$OUTPUT" <<'EOF'
#pragma once

#include <cstddef>
#include <cstdint>

namespace Assets {
EOF

# process every file recursively
find "$INPUT_DIR" -type f | sort | while IFS= read -r file; do

    # Generate c++ compatible identifier
    name=$(printf '%s' "$file" | sed \
        -e 's/[^a-zA-Z0-9_]/_/g' \
        -e 's/^[0-9]/_&/')

    echo "Embedding: $file"

    # generate byte array
    xxd -i "$file" | sed \
        -e "s/unsigned char [^[]*/inline constexpr unsigned char ${name}/" \
        -e "s/unsigned int .*_len/inline constexpr unsigned int ${name}_len/"

done >> "$OUTPUT"

# close namespace
cat >> "$OUTPUT" <<'EOF'

} // namespace Assets
EOF

echo "Generated: $OUTPUT"
