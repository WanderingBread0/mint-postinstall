# apps/notes/notes.sh — notes & knowledge tools

NOTES_IDS=(standardnotes obsidian joplin logseq)

APP_standardnotes_NAME="Standard Notes"
APP_standardnotes_DESC="End-to-end encrypted notes. Sync requires account."
APP_standardnotes_PROFILES=("privacy")
APP_standardnotes_DEFAULT_IN=("privacy")
install_standardnotes() {
    ensure_flathub
    install_flatpak "Standard Notes" "org.standardnotes.standardnotes"
}

APP_obsidian_NAME="Obsidian"
APP_obsidian_DESC="Local-first Markdown notes / knowledge base."
APP_obsidian_PROFILES=("dev")
APP_obsidian_DEFAULT_IN=("dev")
install_obsidian() {
    ensure_flathub
    install_flatpak "Obsidian" "md.obsidian.Obsidian"
}

APP_joplin_NAME="Joplin"
APP_joplin_DESC="Open-source Markdown notes with E2E-encrypted sync (flatpak)."
APP_joplin_PROFILES=("privacy" "dev")
APP_joplin_DEFAULT_IN=()
install_joplin() {
    ensure_flathub
    install_flatpak "Joplin" "net.cozic.joplin_desktop"
}

APP_logseq_NAME="Logseq"
APP_logseq_DESC="Local-first outliner / knowledge graph, Obsidian-alt (flatpak)."
APP_logseq_PROFILES=("dev")
APP_logseq_DEFAULT_IN=()
install_logseq() {
    ensure_flathub
    install_flatpak "Logseq" "com.logseq.Logseq"
}
