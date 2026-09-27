#!/bin/sh
# Runs the process / product flow cross-check scenarios through ilcd-validation.
# Usage: run.sh <path to an ilcd-validation checkout (3.1.0 or later)>
set -e
if [ -z "$1" ]; then
    echo "usage: $0 <path to an ilcd-validation checkout (3.1.0 or later)>" >&2
    exit 2
fi
here=$(cd "$(dirname "$0")" && pwd)
profile=$(cd "$here/../../.." && pwd)
lib=$(cd "$1" && pwd)
cp="$here/target/classpath.txt"
mkdir -p "$here/target"

(cd "$lib" && mvn -q -DskipTests package && mvn -q dependency:build-classpath -Dmdep.outputFile="$cp")
(cd "$profile" && mvn -q -DskipTests package)

java -cp "$(ls "$lib"/target/ilcd-validation-*.jar | grep -v -e sources -e javadoc | head -1):$(cat "$cp")" \
    "$here/RunScenarios.java" "$(ls "$profile"/target/EPD-1.2-OEKOBAUDAT-*.jar | head -1)" "$here" 2>/dev/null
