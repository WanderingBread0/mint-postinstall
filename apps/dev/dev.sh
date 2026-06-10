# apps/dev/dev.sh — development tools

DEV_IDS=(vscode virtualbox docker meld)

APP_vscode_NAME="VS Code"
APP_vscode_DESC="Microsoft's editor (official packages.microsoft.com repo)."
APP_vscode_PROFILES=("dev")
APP_vscode_DEFAULT_IN=("dev")
install_vscode() {
    install_repo "VS Code" \
        "https://packages.microsoft.com/keys/microsoft.asc" \
        "/etc/apt/keyrings/packages.microsoft.gpg" \
        "deb [arch=amd64,arm64,armhf signed-by=/etc/apt/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" \
        "/etc/apt/sources.list.d/vscode.list" \
        "code"
}

APP_virtualbox_NAME="VirtualBox"
APP_virtualbox_DESC="Oracle VirtualBox + DKMS host modules."
APP_virtualbox_PROFILES=("dev")
APP_virtualbox_DEFAULT_IN=()
install_virtualbox() {
    install_apt "VirtualBox" virtualbox virtualbox-dkms virtualbox-guest-additions-iso
}

APP_docker_NAME="Docker Engine"
APP_docker_DESC="Docker CE + compose plugin from Docker's official repo."
APP_docker_PROFILES=("dev")
APP_docker_DEFAULT_IN=()
install_docker() {
    # Docker's apt repo indexes Ubuntu codenames, not Mint ones — using
    # $(lsb_release -cs) here would 404 ("wilma"/"xia" don't exist upstream).
    # /etc/os-release carries the Ubuntu base as UBUNTU_CODENAME.
    local codename
    codename="$(. /etc/os-release && echo "${UBUNTU_CODENAME:-noble}")"
    install_repo "Docker Engine" \
        "https://download.docker.com/linux/ubuntu/gpg" \
        "/etc/apt/keyrings/docker.gpg" \
        "deb [arch=amd64 signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $codename stable" \
        "/etc/apt/sources.list.d/docker.list" \
        docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin \
        || return 1
    if ! $DRY_RUN; then
        # let the user run docker without sudo (takes effect on next login)
        sudo usermod -aG docker "$USER" 2>/dev/null || true
    fi
}

APP_meld_NAME="Meld"
APP_meld_DESC="Visual diff & merge for files, folders, and git."
APP_meld_PROFILES=("dev")
APP_meld_DEFAULT_IN=()
install_meld() { install_apt "Meld" meld; }
