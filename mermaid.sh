#!/bin/bash
# Mermaid Diagram Helper
# Usage: mermaid.sh <command> <input> [output]

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_FILE="$SCRIPT_DIR/mermaid-config.json"
NPX_PATH="$(command -v npx)"
if [ -z "$NPX_PATH" ]; then
    echo "Error: npx not found in PATH. Install Node.js (https://nodejs.org) first." >&2
    exit 1
fi
MMDC="@mermaid-js/mermaid-cli"

SCALE="2"
WIDTH="1200"
HEIGHT="800"
BACKGROUND="white"

usage() {
    cat << 'EOF'
Usage: mermaid.sh <command> <input> [output]

Commands:
  validate <code>           Validate inline mermaid code
  validate-file <file>      Validate mermaid file
  generate <code> <output>  Generate PNG from inline code
  generate-file <in> <out>  Generate PNG from file

Examples:
  mermaid.sh validate "flowchart TD
      A --> B"
  mermaid.sh generate "flowchart LR
      A --> B" diagram.png
  mermaid.sh generate-file input.mmd output.png
EOF
    exit 1
}

validate_inline() {
    local code="$1"
    local temp_in=$(mktemp)
    local temp_out=$(mktemp)
    temp_in="${temp_in}.mmd"
    temp_out="${temp_out}.svg"

    echo "$code" > "$temp_in"

    if "$NPX_PATH" --yes "$MMDC" -i "$temp_in" -o "$temp_out" -c "$CONFIG_FILE" -q 2>&1; then
        echo "Syntax valid"
        rm -f "$temp_in" "$temp_out"
        exit 0
    else
        rm -f "$temp_in" "$temp_out"
        exit 1
    fi
}

validate_file() {
    local input="$1"
    local temp_out=$(mktemp)
    temp_out="${temp_out}.svg"

    if [ ! -f "$input" ]; then
        echo "Error: File not found: $input" >&2
        exit 1
    fi

    if "$NPX_PATH" --yes "$MMDC" -i "$input" -o "$temp_out" -c "$CONFIG_FILE" -q 2>&1; then
        echo "Syntax valid"
        rm -f "$temp_out"
        exit 0
    else
        rm -f "$temp_out"
        exit 1
    fi
}

generate_inline() {
    local code="$1"
    local output="$2"
    local temp_in=$(mktemp)
    temp_in="${temp_in}.mmd"

    if [ -z "$output" ]; then
        echo "Error: Output file required" >&2
        usage
    fi

    echo "$code" > "$temp_in"

    "$NPX_PATH" --yes "$MMDC" \
        -i "$temp_in" \
        -o "$output" \
        -c "$CONFIG_FILE" \
        -s "$SCALE" \
        -w "$WIDTH" \
        -H "$HEIGHT" \
        -b "$BACKGROUND"

    rm -f "$temp_in"

    if [ -f "$output" ]; then
        echo "Generated: $output"
        ls -lh "$output"
    fi
}

generate_file() {
    local input="$1"
    local output="$2"

    if [ ! -f "$input" ]; then
        echo "Error: File not found: $input" >&2
        exit 1
    fi

    if [ -z "$output" ]; then
        echo "Error: Output file required" >&2
        usage
    fi

    "$NPX_PATH" --yes "$MMDC" \
        -i "$input" \
        -o "$output" \
        -c "$CONFIG_FILE" \
        -s "$SCALE" \
        -w "$WIDTH" \
        -H "$HEIGHT" \
        -b "$BACKGROUND"

    if [ -f "$output" ]; then
        echo "Generated: $output"
        ls -lh "$output"
    fi
}

case "${1:-}" in
    validate)
        shift
        validate_inline "$@"
        ;;
    validate-file)
        shift
        validate_file "$@"
        ;;
    generate)
        shift
        generate_inline "$@"
        ;;
    generate-file)
        shift
        generate_file "$@"
        ;;
    *)
        usage
        ;;
esac
