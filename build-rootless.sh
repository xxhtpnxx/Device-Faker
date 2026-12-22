#!/bin/bash
set -euo pipefail
make clean
make package ROOTLESS=1 FINALPACKAGE=1
