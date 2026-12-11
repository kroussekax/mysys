{ inputs, pkgs, ... }:

{
	imports = [
		./hardware-configuration.nix
		./modules
	];

	nix.settings.experimental-features = ["nix-command" "flakes"];
	nixpkgs.config.allowUnfree = true;

	nixpkgs.overlays = [
		inputs.nix-cachyos-kernel.overlays.default
	];

	time.timeZone = "Asia/Jakarta";
	i18n.defaultLocale = "en_US.UTF-8";

	xdg.portal.enable = true;

	programs = {
		zsh.enable = true;
	};


	programs.nix-ld = {
		enable = true;

		libraries = with pkgs; [
			qt6.qtwebengine
			stdenv.cc.cc
			zlib
			glibc
			gcc
			openssl
			curl
			libssh2
			nghttp2
			libxml2
			expat
			libGL
			libglvnd
			vulkan-loader
			libdrm
			mesa
			libva
			ocl-icd
			xorg.libX11
			xorg.libXcursor
			xorg.libXi
			xorg.libXrandr
			xorg.libXfixes
			xorg.libXrender
			xorg.libXext
			xorg.libxcb
			xorg.libXinerama
			xorg.libXcomposite
			xorg.libXdamage
			xorg.libXau
			xorg.libXdmcp
			wayland
			libxkbcommon
			libdecor
			qt5.qtbase
			qt6.qtbase
			qt6.qtwayland
			qt6.qtsvg
			qt6.qtdeclarative
			gtk3
			gtk4
			glib
			pango
			cairo
			atk
			gdk-pixbuf
			dbus
			libnotify
			libsecret
			fontconfig
			freetype
			alsa-lib
			libpulseaudio
			pipewire
			SDL2
			SDL2_image
			SDL2_ttf
			libusb1
			brotli
			zstd
			lz4
			bzip2
			xz
			nspr
			nss
			cups
			libuuid
			]
			++ pkgs.lib.optionals (pkgs ? ffmpeg_6) [
			pkgs.ffmpeg_6
			]
			++ pkgs.lib.optionals (pkgs ? boost183) [
			pkgs.boost183
			];
	};


	system.stateVersion = "25.11";

	virtualisation.docker.enable = true;

	programs.gamemode = {
		enable = true;
		settings = {
			general = {
				renice = -20;
			};
		};
	};

}
