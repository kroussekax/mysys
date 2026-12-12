{ pkgs, ... }:
{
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

programs.neovim = {
  enable = true;
  configure.customRC = ''
	  lua dofile(vim.fn.expand("~/.config/nvim/init.lua"))
	  '';

  configure.packages.plugins.start = with pkgs.vimPlugins; [
    cord-nvim
    plenary-nvim
    cloak-nvim
    vim-fugitive
    harpoon
    codesnap-nvim

    # lsp dependencies
    nvim-lspconfig
    cmp-nvim-lsp
    cmp-buffer
    cmp-path
    cmp-cmdline
    nvim-cmp
    cmp_luasnip
    fidget-nvim
    friendly-snippets
    luasnip
    lsp_signature-nvim
    telescope-nvim
    vim-tmux-navigator
    transparent-nvim
    undotree
    trouble-nvim
    nvim-ufo

    (nvim-treesitter.withPlugins (p: [
      p.nix
      p.rust
      p.cpp
      p.lua
      p.html
      p.css
    ]))

    # colorschemes
    rose-pine
    kanagawa-nvim
    gruvbox-nvim
    tokyonight-nvim
  ];
};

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

		"L+ /home/kax/.config/noctalia/config.toml - - - - ${./niri/noctalia.toml}"
		"L+ /home/kax/.config/niri/config.kdl - - - - ${./niri/niri.kdl}"

		"L+ /home/kax/.local/share/noctalia/plugins/wvkbd-toggle/plugin.toml - - - - ${./niri/wvkbd-toggle.toml}"
		"L+ /home/kax/.local/share/noctalia/plugins/wvkbd-toggle/shortcut.luau - - - - ${./niri/wvkbd-toggle.luau}"
		"L+ /home/kax/.local/share/noctalia/plugins/orientation-lock/plugin.toml - - - - ${./niri/orientation-lock.toml}"
		"L+ /home/kax/.local/share/noctalia/plugins/orientation-lock/shortcut.luau - - - - ${./niri/orientation-lock.luau}"
		];

}
