#!/bin/bash
set -euo pipefail
make clean
make package ROOTHIDE=1 FINALPACKAGE=1
