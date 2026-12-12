{ pkgs, inputs, ...}:
{
	imports = [
		./config
	];

	programs.appimage = {
		enable = true;
		binfmt = true;
	};

	environment.systemPackages = with pkgs; [
		efibootmgr

		bibata-cursors

		polkit_gnome
		vulkan-tools

		os-prober
		xdg-desktop-portal-gtk
		inotify-tools
		app2unit
		trash-cli
		btop
		papirus-icon-theme
		kdePackages.qt5compat
		nerd-fonts.jetbrains-mono

		spotify
		# imported from hm config

		# Communication
		vesktop
		qbittorrent
		filezilla
		telegram-desktop
		nextcloud-client
		zoom-us

		# Games
		osu-lazer-bin

		# launchers
		pegasus-frontend
		heroic
		prismlauncher

		# Emulators
		azahar # 3ds
		ryubing
		eden

		protonup-qt
		mangohud
		ryzenadj
		inputs.helium.packages.${system}.default

		# Creatives
		wvkbd
		proton-vpn
		obsidian
		kitty
		aseprite
		vial
		mpv
		(gimp-with-plugins.override {
		 plugins = with gimpPlugins; [
		 resynthesizer
		 ];})
		pavucontrol

		# File Managers
		thunar
		unrar

		# CLI
		gnutar
		imagemagick
		postgresql
		wayvnc
		ntfs3g
		exfat
		fetch
		libinput
		typescript-language-server
		android-tools
		davfs2
		tmux
		ani-cli
		git
		gh
		ripgrep
		unzip
		wget
		fzf
		scrcpy
		ffmpeg
		nodejs
		playerctl
		notify-desktop
		cava
		brightnessctl
		wl-clipboard
		cliphist
		v4l-utils
		geoclue2

		# Coding
		nixd
		tree-sitter
		gcc
		gnumake
		pkg-config
		vscode-langservers-extracted
		clang-tools
		zsh
		lua
		lua54Packages.luarocks
		lua-language-server
		python313Packages.pip
		jdk25
		go
		zig
		python3

		# Fonts and Icons
		dejavu_fonts
		font-awesome_4
		nerd-fonts.jetbrains-mono
		bibata-cursors
		papirus-icon-theme
		dconf-editor
		inter
		dracula-theme
		kdePackages.qtstyleplugin-kvantum
		kdePackages.dolphin
		dracula-icon-theme

		iio-niri

		xwayland-satellite
		wine

		gnucash
		godot
		blender

		fastfetch
		obs-studio
		gamescope
		gamemode

		audacity

		inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
	];
}
