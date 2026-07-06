#!/bin/sh
# ---------------------------------------------------------------------
# 1. NATIVE CORE RUNIT SERVICES
# ---------------------------------------------------------------------
sudo ln -sf /etc/sv/dbus /var/service/
sudo ln -sf /etc/sv/NetworkManager /var/service/
sudo ln -sf /etc/sv/polkitd /var/service/

# ---------------------------------------------------------------------
# 2. SHELL SWITCH ENGINE
# ---------------------------------------------------------------------
# Changes your interactive shell to Zsh cleanly
chsh -s /bin/zsh

# ---------------------------------------------------------------------
# 3. AUTOMATED DECLARATIVE FLATPAK BUNDLE
# ---------------------------------------------------------------------
# Register the Flathub runtime repo to the user profile context safely
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

# Clean execution pipeline targeting your specific application list
flatpak install --user -y flathub \
    io.gitlab.librewolf-community \
    com.spotify.Client \
    md.obsidian.Obsidian \
    org.audacityteam.Audacity \
    org.jeffvli.feishin \
    org.kde.kdenlive \
    org.localsend.localsend_app \
    org.vinegarhq.Sober \
    com.discordapp.Discord
