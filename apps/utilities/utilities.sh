# apps/utilities/utilities.sh — general-purpose tools

UTILITIES_IDS=(flameshot stacer clamtk rustdesk vlc gparted qbittorrent)

APP_flameshot_NAME="Flameshot"
APP_flameshot_DESC="Annotation-heavy screenshot tool."
APP_flameshot_PROFILES=("privacy" "gaming" "dev" "content" "general")
APP_flameshot_DEFAULT_IN=("privacy" "gaming" "dev" "content" "general")
install_flameshot() { install_apt "Flameshot" flameshot; }

APP_stacer_NAME="Stacer"
APP_stacer_DESC="System monitor and cleaner."
APP_stacer_PROFILES=("general")
APP_stacer_DEFAULT_IN=("general")
install_stacer() { install_apt "Stacer" stacer; }

APP_clamtk_NAME="ClamTK"
APP_clamtk_DESC="GUI for the ClamAV antivirus engine."
APP_clamtk_PROFILES=("privacy")
APP_clamtk_DEFAULT_IN=("privacy")
install_clamtk() { install_apt "ClamTK" clamtk; }

APP_rustdesk_NAME="RustDesk"
APP_rustdesk_DESC="Self-hostable remote-desktop tool, open source TeamViewer-alt."
APP_rustdesk_PROFILES=("dev")
APP_rustdesk_DEFAULT_IN=()
install_rustdesk() {
    # `releases/latest/download/<versioned-filename>` 404s the moment a new
    # version ships — resolve the real latest asset via the GitHub API and
    # keep an explicit tag URL as the fallback.
    install_deb_github "RustDesk" \
        "rustdesk/rustdesk" \
        'rustdesk-[0-9][^"]*-x86_64\.deb$' \
        "https://github.com/rustdesk/rustdesk/releases/download/1.4.2/rustdesk-1.4.2-x86_64.deb"
}

APP_vlc_NAME="VLC"
APP_vlc_DESC="Plays anything."
APP_vlc_PROFILES=("general")
APP_vlc_DEFAULT_IN=("general")
install_vlc() { install_apt "VLC" vlc; }

APP_gparted_NAME="GParted"
APP_gparted_DESC="Partition editor — resize, format, manage disks."
APP_gparted_PROFILES=("dev" "general")
APP_gparted_DEFAULT_IN=()
install_gparted() { install_apt "GParted" gparted; }

APP_qbittorrent_NAME="qBittorrent"
APP_qbittorrent_DESC="Open-source BitTorrent client, no ads."
APP_qbittorrent_PROFILES=("general" "privacy")
APP_qbittorrent_DEFAULT_IN=()
install_qbittorrent() { install_apt "qBittorrent" qbittorrent; }
