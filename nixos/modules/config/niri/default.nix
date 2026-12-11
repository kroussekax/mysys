{ inputs,... }:
{
	imports = [
		inputs.noctalia.homeModules.default
	];

	programs.noctalia = {
		enable = true;
	};

	xdg.configFile = {
		"noctalia/config.toml".source = ./noctalia.toml;
		"niri/config.kdl".source = ./niri.kdl;
	};

	xdg.dataFile."noctalia/plugins/wvkbd-toggle/plugin.toml".source =
		./plugins/wvkbd-toggle/plugin.toml;

	xdg.dataFile."noctalia/plugins/wvkbd-toggle/shortcut.luau".source =
		./plugins/wvkbd-toggle/shortcut.luau;

	xdg.dataFile."noctalia/plugins/orientation-lock/plugin.toml".source =
		./plugins/orientation-lock/plugin.toml;

	xdg.dataFile."noctalia/plugins/orientation-lock/shortcut.luau".source =
		./plugins/orientation-lock/shortcut.luau;
}
