#!/bin/bash
# Modified by Iqbal Uddin Khan, 2026. See NOTICE.

# Wrapper script for Iukwire macOS app
# This script launches the Iukwire binary in a terminal
# Note: Iukwire requires sudo for packet capture. Run: sudo iukwire

# Get the directory where the app bundle is located
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"

# Check if we're running in Terminal already
if [[ "$TERM_PROGRAM" == "Apple_Terminal" ]] || [[ "$TERM_PROGRAM" == "iTerm.app" ]]; then
    # Already in terminal, just run the binary
    exec "$DIR/iukwire" "$@"
else
    # Not in terminal, open Terminal and prompt for sudo
    # This will open a new Terminal window with iukwire running with sudo
    osascript -e "tell application \"Terminal\" to do script \"cd '$DIR' && sudo ./iukwire; exit\""
fi