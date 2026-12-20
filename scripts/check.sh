#!/usr/bin/env sh

set -eu

PROJECT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
CHECKS_DIR="$PROJECT_DIR/checks"
CHECKS_OUT=$(mktemp -d)
trap 'rm -rf "$CHECKS_OUT"' EXIT

"$PROJECT_DIR/scripts/build.sh"

cd "$PROJECT_DIR"
failed=0
for source in $(find "$CHECKS_DIR" -type f -name '*.java' | sort); do
    relative=${source#"$CHECKS_DIR"/}
    class=$(printf '%s' "${relative%.java}" | tr '/' '.')
    javac -encoding UTF-8 -cp "bin:." -d "$CHECKS_OUT" "$source"
    if java -Djava.awt.headless=true -cp "bin:$CHECKS_OUT:." "$class" > /dev/null; then
        echo "OK    $class"
    else
        echo "FAIL  $class"
        failed=1
    fi
done

exit "$failed"
