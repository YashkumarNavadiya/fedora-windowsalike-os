import configparser
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def test_dconf_ini_valid():
    cp = configparser.ConfigParser()
    cp.read(ROOT / "dconf" / "01-windowsalike", encoding="utf-8")
    assert cp.has_section("org/gnome/desktop/wm/preferences")
    assert "minimize,maximize,close" in cp.get("org/gnome/desktop/wm/preferences", "button-layout")
    assert cp.get("org/gnome/shell/extensions/clipboard-history", "toggle-menu") == "['<Super>v']"


def test_kickstart_structure():
    ks = (ROOT / "kickstart" / "fedora-windowsalike.ks").read_text(encoding="utf-8")
    for required in ("%packages", "%post", "%end", "flathub", "button-layout", "clipboard-history"):
        assert required in ks
