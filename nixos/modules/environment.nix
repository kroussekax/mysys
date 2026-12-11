{...}:
{
	environment = {
		variables = {
			XCURSOR_THEME = "Bibata-Modern-Ice";
			XCURSOR_SIZE = "24";

		};

		sessionVariables = {
			QT_QPA_PLATFORM = "wayland";

			GTK_THEME = "Dracula";

			QT_QPA_PLATFORMTHEME = "gtk3";

			XCURSOR_THEME = "Bibata-Modern-Ice";
			XCURSOR_SIZE = "24";

			NIXOS_OZONE_WL = "1";

			EDITOR = "nvim";
			VISUAL = "nvim";
		};

		extraInit = ''
			export PATH="$HOME/.local/bin:$PATH"
			'';
	};
}
