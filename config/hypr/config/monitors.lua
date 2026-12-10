-- Monitors and Workspaces configuration
-- Generated directly from Quickshell Settings

hl.monitor({
    output = "DP-1",
    mode = "1920x1080@165",
    position = "0x0",
    scale = 1.0
})

hl.monitor({
    output = "DP-2",
    mode = "1280x1024@75.03",
    position = "-1280x56",
    scale = 1.0
})

hl.monitor({
    output = "HDMI-A-2",
    mode = "1920x1080@60",
    position = "1920x0",
    scale = 1.0
})

hl.workspace_rule({ workspace = "1", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "2", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "3", monitor = "DP-1" })
