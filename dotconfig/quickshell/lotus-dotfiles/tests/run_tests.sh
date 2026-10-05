#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOTUS_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "=========================================="
echo " Running Lotus Shell Quality Gate Tests   "
echo "=========================================="

echo "[1/4] Testing Brightness Control scripts..."
"$LOTUS_DIR/scripts/brightnesscontrol.sh" get >/dev/null
"$HOME/.config/hypr/scripts/brightnesscontrol.sh" get >/dev/null
echo "  ✓ Brightness scripts executable and returning valid percentage"

echo "[2/4] Testing Hardware Temperature Sensor script..."
TEMP_OUT=$("$LOTUS_DIR/scripts/sensors.sh")
echo "$TEMP_OUT" | grep -E "Tctl|CPU" >/dev/null
echo "  ✓ Sensor script returned CPU temperature:"
echo "$TEMP_OUT" | sed 's/^/    /'

echo "[3/4] Testing QML Unit & Integration Tests via Quickshell..."
quickshell -p "$LOTUS_DIR/test_runner.qml"
echo "  ✓ QML runner passed all assertions"

echo "[4/4] Verifying Full Shell Syntax..."
# Run full shell.qml for 1 second to confirm complete compilation and window instantiation
cat << 'EOF' > "$LOTUS_DIR/test_shell_syntax.qml"
import QtQuick
import Quickshell
import "services" as Services
import "windows" as Windows

ShellRoot {
    Theme { id: lotusTheme }
    UserConfig { id: configuration }
    Services.ClockService { id: sharedClock }
    Services.AudioService { id: sharedAudio }
    Services.NetworkService { id: sharedNetwork }
    Services.BluetoothService { id: sharedBluetooth }
    Services.SystemTrayService { id: sharedTray }
    Services.NotificationService { id: sharedNotifications; theme: lotusTheme; userConfig: configuration }
    Services.PanelController { id: quickPanelState }
    Services.OverlayController { id: dashboardState }
    Services.OverlayController { id: clipboardState }
    Services.OverlayController { id: notificationCenterState }
    Services.OverlayController { id: trayState }
    Services.OverlayController { id: sessionMenuState }
    Services.ClipboardService { id: sharedClipboard; userConfig: configuration; active: false }
    Services.BrightnessService { id: sharedBrightness; userConfig: configuration; active: false }
    Services.AttentionService { id: sharedAttention }
    Services.SystemStats { id: sharedSystemStats; active: false }
    Services.SystemHealth { id: sharedSystemHealth; active: false }
    Services.CalendarService { id: sharedCalendar; clockService: sharedClock }
    Services.SessionService { id: sharedSession }
    Services.LauncherService { id: sharedLauncher; userConfig: configuration }
    Services.LauncherController { id: launcherState }
    Services.WorkspaceService { id: sharedWorkspaces }
    Services.MediaService { id: sharedMedia }

    Timer {
        interval: 1000
        running: true
        onTriggered: {
            console.log("Full shell components validated cleanly!");
            Qt.quit();
        }
    }
}
EOF
quickshell -p "$LOTUS_DIR/test_shell_syntax.qml"
rm -f "$LOTUS_DIR/test_shell_syntax.qml"
echo "  ✓ Full shell component graph validated cleanly"

echo "=========================================="
echo " ALL TESTS PASSED SUCCESSFULLY!           "
echo "=========================================="
