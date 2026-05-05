#!/bin/bash
set -e
swift build -c release
mkdir -p bin
cp .build/release/fledge-plugin-uuid bin/fledge-plugin-uuid
echo "Built bin/fledge-plugin-uuid"
