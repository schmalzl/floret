#!/bin/sh
# floret - build_assets.sh POSIX shell script
# Convert assets required for building floret into c++ headers (e.g. .ttf fonts)

set -eu

INPUT_DIR="${1:-assets}"
OUTPUT_DIR="${2:-src/headers}"

if [ ! -d "$INPUT_DIR" ]; then
    echo "Error: Input directory '$INPUT_DIR' does not exist." >&2
    exit 1
fi

mkdir -p "$OUTPUT_DIR"

# Convert a filename into a valid C++ identifier.
make_identifier() {
    printf '%s' "$1" |
        sed 's/[^a-zA-Z0-9_]/_/g; s/^[0-9]/_&/'
}

# Process every file recursively.
find "$INPUT_DIR" -type f | while IFS= read -r file; do

    # Preserve the relative directory structure.
    relative="${file#"$INPUT_DIR"/}"

    # Determine output path.
    relative_dir=$(dirname "$relative")
    filename=$(basename "$relative")
    name="${filename%.*}"

    output_subdir="$OUTPUT_DIR/$relative_dir"
    output_file="$output_subdir/$name.h"

    mkdir -p "$output_subdir"

    # Generate a descriptive variable name.
    identifier=$(make_identifier "$name")

    echo "Generating: $output_file"

    # Generate header.
    {
        printf '#pragma once\n\n'
        printf '#include <cstddef>\n\n'

        printf 'namespace Assets {\n\n'

        xxd -i "$file" |
            sed \
                -e "s/^unsigned char [^[]*/inline unsigned char ${identifier}_data/" \
                -e "s/^unsigned int [^ ]*_len/inline unsigned int ${identifier}_size/"

        printf '\n} // namespace Assets\n'
    } > "$output_file"

done

echo "Asset headers generated successfully."
