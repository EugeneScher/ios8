#!/bin/bash
# Открывает именно workspace (в нём подключены CocoaPods).
cd "$(dirname "$0")" || exit 1
open BasicApp.xcworkspace
