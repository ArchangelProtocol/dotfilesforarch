#!/usr/bin/env python3
"""Cyberpunk volume slider popup for Waybar, using wpctl + gtk-layer-shell."""

import os
import re
import signal
import subprocess
import sys

import gi

gi.require_version("Gdk", "3.0")
gi.require_version("Gtk", "3.0")
gi.require_version("GtkLayerShell", "0.1")
from gi.repository import Gdk, GLib, Gtk, GtkLayerShell

SINK = "@DEFAULT_AUDIO_SINK@"
PIDFILE = f"/run/user/{os.getuid()}/waybar-volume-popup.pid"

CSS = """
window {
    background-color: rgba(@@bg:, @@, 0.92);
    border: 1px solid #@@cyan@@;
    border-radius: @@radius_small@@px;
}
box {
    margin: 10px 14px;
}
label {
    font-family: "JetBrainsMono Nerd Font Propo", monospace;
    font-size: 16px;
    color: #@@cyan@@;
}
scale {
    min-width: 200px;
}
scale trough {
    background-color: #@@panel2@@;
    border-radius: @@radius_small@@px;
    min-height: 8px;
}
scale highlight {
    background-color: #@@pink@@;
    border-radius: @@radius_small@@px;
    min-height: 8px;
}
scale slider {
    background-color: #@@cyan@@;
    border-radius: @@radius_small@@px;
    min-width: 16px;
    min-height: 16px;
    margin: -4px;
}
button {
    background-color: #@@panel2@@;
    background-image: none;
    border: none;
    box-shadow: none;
    border-radius: @@radius_small@@px;
    padding: 4px 10px;
    font-family: "JetBrainsMono Nerd Font Propo", monospace;
    font-size: 14px;
    color: #@@cyan@@;
}
button label {
    color: #@@cyan@@;
}
button:hover {
    background-color: #@@hover@@;
}
"""


def state():
    out = subprocess.check_output(["wpctl", "get-volume", SINK], text=True)
    vol = float(re.search(r"Volume:\s*([\d.]+)", out).group(1))
    return round(vol * 100), "[MUTED]" in out


def set_volume(value):
    subprocess.run(["wpctl", "set-volume", "-l", "1", SINK, f"{value / 100:.3f}"], check=False)


def toggle_mute():
    subprocess.run(["wpctl", "set-mute", SINK, "toggle"], check=False)


def kill_existing():
    try:
        with open(PIDFILE) as f:
            pid = int(f.read().strip())
        os.kill(pid, 0)
    except (FileNotFoundError, ValueError, ProcessLookupError, PermissionError):
        return False
    try:
        os.kill(pid, signal.SIGTERM)
    except ProcessLookupError:
        pass
    return True


class VolumePopup(Gtk.Window):
    def __init__(self):
        super().__init__(title="Volume", type=Gtk.WindowType.TOPLEVEL)
        self.set_decorated(False)
        self.set_keep_above(True)
        self.updating = False
        self.idle_source = None

        GtkLayerShell.init_for_window(self)
        GtkLayerShell.set_layer(self, GtkLayerShell.Layer.OVERLAY)
        GtkLayerShell.set_namespace(self, "waybar-volume")
        GtkLayerShell.set_anchor(self, GtkLayerShell.Edge.TOP, True)
        GtkLayerShell.set_anchor(self, GtkLayerShell.Edge.BOTTOM, False)
        GtkLayerShell.set_anchor(self, GtkLayerShell.Edge.LEFT, False)
        GtkLayerShell.set_anchor(self, GtkLayerShell.Edge.RIGHT, False)
        # Bar margin-top (8) + bar height (38) + gap (10)
        GtkLayerShell.set_margin(self, GtkLayerShell.Edge.TOP, 56)
        GtkLayerShell.set_exclusive_zone(self, -1)
        if hasattr(GtkLayerShell, "set_keyboard_mode"):
            GtkLayerShell.set_keyboard_mode(self, GtkLayerShell.KeyboardMode.EXCLUSIVE)
        else:
            GtkLayerShell.set_keyboard_interactivity(self, True)

        box = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=12)
        self.add(box)

        self.icon = Gtk.Label()
        box.pack_start(self.icon, False, False, 0)

        self.scale = Gtk.Scale.new_with_range(Gtk.Orientation.HORIZONTAL, 0, 100, 1)
        self.scale.set_draw_value(False)
        self.scale.connect("value-changed", self.on_value_changed)
        box.pack_start(self.scale, True, True, 0)

        self.pct = Gtk.Label()
        self.pct.set_width_chars(4)
        box.pack_start(self.pct, False, False, 0)

        self.mute_btn = Gtk.Button()
        self.mute_btn.connect("clicked", self.on_mute_clicked)
        box.pack_start(self.mute_btn, False, False, 0)

        self.connect("key-press-event", self.on_key_press)
        # Give the compositor a moment to focus us before watching focus-out.
        GLib.timeout_add(400, self.connect_focus_out)

        self.refresh()
        self.show_all()
        self.schedule_close()

    def connect_focus_out(self):
        self.connect("focus-out-event", lambda *_: self.destroy())
        return False

    def refresh(self):
        vol, muted = state()
        self.updating = True
        self.scale.set_value(vol)
        self.updating = False
        self.icon.set_label("󰝟" if muted else ("󰖀" if vol < 25 else "󰕾"))
        self.pct.set_label(f"{vol:3d}%")
        self.mute_btn.set_label("󰝟" if muted else "󰕾")
        accent = "#@@pink@@" if muted else "#@@cyan@@"
        color = Gdk.RGBA()
        color.parse(accent)
        self.icon.override_color(Gtk.StateFlags.NORMAL, color)
        self.pct.override_color(Gtk.StateFlags.NORMAL, color)

    def on_value_changed(self, _scale):
        if self.updating:
            return
        value = int(round(self.scale.get_value()))
        set_volume(value)
        self.pct.set_label(f"{value:3d}%")
        self.schedule_close()

    def on_mute_clicked(self, _button):
        toggle_mute()
        self.refresh()
        self.schedule_close()

    def on_key_press(self, _widget, event):
        if event.keyval == Gtk.keysyms.Escape:
            self.destroy()
            return True
        return False

    def schedule_close(self):
        if self.idle_source:
            GLib.source_remove(self.idle_source)
        self.idle_source = GLib.timeout_add_seconds(8, self.destroy)

    def do_destroy(self):
        if self.idle_source:
            GLib.source_remove(self.idle_source)
            self.idle_source = None
        try:
            os.unlink(PIDFILE)
        except FileNotFoundError:
            pass
        Gtk.Window.do_destroy(self)


def main():
    if kill_existing():
        return
    with open(PIDFILE, "w") as f:
        f.write(str(os.getpid()))
    provider = Gtk.CssProvider()
    provider.load_from_data(CSS.encode())
    Gtk.StyleContext.add_provider_for_screen(
        Gdk.Screen.get_default(), provider, Gtk.STYLE_PROVIDER_PRIORITY_APPLICATION
    )
    win = VolumePopup()
    win.connect("destroy", Gtk.main_quit)
    Gtk.main()


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        sys.exit(0)
