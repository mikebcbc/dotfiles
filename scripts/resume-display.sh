#!/usr/bin/env bash
#
# systemd system-sleep hook — VT switch to force KMS re-acquisition after resume.
#
# After S3 resume, amdgpu does a MODE1 GPU reset but doesn't retrain the
# HDMI FRL link. The monitor stays in standby even though the kernel reports
# it as connected. A VT switch forces the compositor to release and re-acquire
# DRM master, triggering a full modeset + link retrain.
#
# This is the widely-used community workaround for this amdgpu bug.
# See: https://github.com/hyprwm/aquamarine/issues/271
#
# Install:
#   sudo cp ~/dotfiles/scripts/resume-display.sh /usr/lib/systemd/system-sleep/resume-display.sh
#   sudo chmod +x /usr/lib/systemd/system-sleep/resume-display.sh

case "$1" in
    post)
        sleep 3
        chvt 2
        sleep 2
        chvt 1
        ;;
esac
