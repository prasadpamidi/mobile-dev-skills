#!/bin/sh
# Copy the fixture app (not its answer key) into the run's empty working directory.
set -e
cp -R "$(dirname "$0")/../../fixtures/macro-today/." .
rm -rf .build
