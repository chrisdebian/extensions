#!/bin/bash
# Drives luet-revbump-github against test_packages/ (one call per fixture
# package, mirroring how luet-autobump-github's revdep loop calls it),
# then validate_yaml_files.sh diffs the result against the .golden files.
set -e

export ROOT_DIR="$PWD"
export TREE_DIR="$PWD/test_packages"
export FAIL_ON_ERROR=true

./luet-revbump-github test/simple
./luet-revbump-github test/bumped
./luet-revbump-github test/colA
