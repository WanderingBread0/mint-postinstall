# apps/proton/proton.sh — Proton suite & friends
# Note: Proton Drive has no official Linux client as of writing — excluded.

PROTON_IDS=(protonvpn protonmail protonbridge protonpass protonauth electronmail)

# Fallbacks only — both ProtonVPN and Bridge resolve the current version at
# run time and fall back to these pinned URLs if discovery fails.
PROTON_BRIDGE_VERSION="${PROTON_BRIDGE_VERSION:-3.13.0-1}"
PROTONVPN_RELEASE_FALLBACK="protonvpn-stable-release_1.0.3-3_all.deb"

APP_protonvpn_NAME="ProtonVPN"
APP_protonvpn_DESC="Proton's official Linux VPN GUI."
APP_protonvpn_PROFILES=("privacy")
APP_protonvpn_DEFAULT_IN=("privacy")
install_protonvpn() {
    # Proton replaces (not keeps) old release .debs, so a pinned URL 404s
    # whenever they bump it. Scrape the repo index for the current filename
    # first; fall back to the pinned name if the index is unreachable.
    local base="https://repo.protonvpn.com/debian/dists/stable/main/binary-all"
    local release_deb="$PROTONVPN_RELEASE_FALLBACK"
    if ! $DRY_RUN; then
        local latest
        latest="$(curl -fsSL --retry 2 -m 20 "$base/" 2>/dev/null \
            | grep -o 'protonvpn-stable-release_[^"<]*_all\.deb' | sort -uV | tail -n1)"
        [[ -n "$latest" ]] && release_deb="$latest"
    fi

    # Two-step install: the release .deb just drops repo + key files;
    # apt's cache doesn't know about the new proton repo yet, so we have
    # to apt-update before pulling the actual package.
    install_deb_url "ProtonVPN release package" "$base/$release_deb" \
        || return 1
    if ! $DRY_RUN; then
        _spin "apt update for ProtonVPN" "$APT_GET update -qq" \
            || { _record_fail "ProtonVPN"; return 1; }
    fi
    install_apt "ProtonVPN" proton-vpn-gnome-desktop
}

APP_protonmail_NAME="Proton Mail Desktop"
APP_protonmail_DESC="Native Proton Mail desktop app for Linux."
APP_protonmail_PROFILES=("privacy")
APP_protonmail_DEFAULT_IN=("privacy")
install_protonmail() {
    # Proton publishes a stable, unversioned alias for the current .deb —
    # use that instead of a versioned URL that 404s within weeks. If the
    # alias ever moves, fall back to pointing the user at the download page.
    if install_deb_url "Proton Mail Desktop" \
        "https://proton.me/download/mail/linux/ProtonMail-desktop-beta.deb"; then
        return 0
    fi
    manual_install "Proton Mail Desktop" \
        "https://proton.me/mail/download" \
        "Automatic download failed — Proton may have moved the .deb.
Grab it from the download page, then:
  sudo apt install ./ProtonMail-desktop-*.deb"
}

APP_protonbridge_NAME="Proton Mail Bridge"
APP_protonbridge_DESC="Bridges Proton Mail to IMAP/SMTP clients. Requires paid plan."
APP_protonbridge_PROFILES=("privacy")
APP_protonbridge_DEFAULT_IN=()
install_protonbridge() {
    # Bridge is open source — resolve the newest .deb from GitHub releases,
    # falling back to the pinned proton.me URL.
    install_deb_github "Proton Mail Bridge" \
        "ProtonMail/proton-bridge" \
        'protonmail-bridge_[0-9][^"]*_amd64\.deb$' \
        "https://proton.me/download/bridge/protonmail-bridge_${PROTON_BRIDGE_VERSION}_amd64.deb"
}

APP_protonpass_NAME="Proton Pass"
APP_protonpass_DESC="Proton's password manager (flatpak)."
APP_protonpass_PROFILES=("privacy")
APP_protonpass_DEFAULT_IN=()
install_protonpass() {
    ensure_flathub
    install_flatpak "Proton Pass" "me.proton.Pass"
}

APP_protonauth_NAME="Proton Authenticator"
APP_protonauth_DESC="Proton's 2FA/TOTP app, syncs across devices (flatpak)."
APP_protonauth_PROFILES=("privacy")
APP_protonauth_DEFAULT_IN=()
install_protonauth() {
    ensure_flathub
    install_flatpak "Proton Authenticator" "me.proton.Authenticator"
}

APP_electronmail_NAME="ElectronMail"
APP_electronmail_DESC="Unofficial Proton Mail desktop client, no Bridge needed (flatpak)."
APP_electronmail_PROFILES=("privacy")
APP_electronmail_DEFAULT_IN=()
install_electronmail() {
    ensure_flathub
    install_flatpak "ElectronMail" "com.github.vladimiry.ElectronMail"
}
