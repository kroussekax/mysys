{pkgs}:
{
	imports = [
		./niri
		./nvim

		./fastfetch.nix
		./obs.nix
		./zsh.nix
		./git.nix
		./kitty.nix
		./tmux.nix
	];

	programs.zsh = {
		enable = true;
		enableCompletion = true;
		autosuggestions.enable = true;
		syntaxHighlighting.enable = true;
	};

	environment.systemPackages = with pkgs.tmuxPlugins; [
		sensible
		vim-tmux-navigator
		yank
		resurrect
		rose-pine
	];

	environment.pathsToLink = [ "/share/tmux-plugins" ];


	systemd.tmpfiles.rules = [
		"L+ /home/kax/.config/git/config - - - - ${./gitconfig}"

		"L+ /home/kax/.config/fastfetch/config.jsonc - - - - ${./fastfetch.jsonc}"

		"L+ /home/kax/.zshrc - - - - ${./zshconfig}"

		"L+ /home/kax/.config/tmux/tmux.conf - - - - ${./tmux.conf}"

		"L+ /home/kax/.config/kitty/kitty.conf - - - - ${./kitty.conf}"

		"L+ /home/kax/.config/gamemode.ini - - - - ${./gamemode.ini}"

		"d /home/kax/.config/nvim 0755 kax users -"
		"d /home/kax/.config/nvim/lua 0755 kax users -"
		"L+ /home/kax/.config/nvim/init.lua - - - - ${./nvim/init.lua}"
		"L+ /home/kax/.config/nvim/lua/set.lua - - - - ${./nvim/set.lua}"
		"L+ /home/kax/.config/nvim/lua/remap.lua - - - - ${./nvim/remap.lua}"
		"L+ /home/kax/.config/nvim/lua/plugins.lua - - - - ${./nvim/plugins.lua}"
		"L+ /home/kax/.config/nvim/lua/autocmds.lua - - - - ${./nvim/autocmds.lua}"

		"d /home/kax/.config/noctalia 0755 kax users -"
		"d /home/kax/.config/niri 0755 kax users -"
		"d /home/kax/.local/share/noctalia 0755 kax users -"
		"d /home/kax/.local/share/noctalia/plugins 0755 kax users -"
		"d /home/kax/.local/share/noctalia/plugins/wvkbd-toggle 0755 kax users -"
		"d /home/kax/.local/share/noctalia/plugins/orientation-lock 0755 kax users -"

		"L+ /home/kax/.config/noctalia/config.toml - - - - ${./noctalia.toml}"
		"L+ /home/kax/.config/niri/config.kdl - - - - ${./niri.kdl}"

		"L+ /home/kax/.local/share/noctalia/plugins/wvkbd-toggle/plugin.toml - - - - ${./wvkbd-toggle.toml}"
		"L+ /home/kax/.local/share/noctalia/plugins/wvkbd-toggle/shortcut.luau - - - - ${./wvkbd-toggle.luau}"
		"L+ /home/kax/.local/share/noctalia/plugins/orientation-lock/plugin.toml - - - - ${./orientation-lock.toml}"
		"L+ /home/kax/.local/share/noctalia/plugins/orientation-lock/shortcut.luau - - - - ${./orientation-lock.luau}"
		];

}
