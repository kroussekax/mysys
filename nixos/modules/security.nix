{ pkgs, ... }:
{
	security = {
		pam = {
			u2f.enable = true;
			services = {
				login.enableGnomeKeyring = true;
				gdm.enableGnomeKeyring = true;
				sudo.fprintAuth = true;
				login.fprintAuth = true;
			};

		};
		rtkit.enable = true;

		polkit.enable = true;
		polkit.extraConfig = ''
			polkit.addRule(function(action, subject) {
					if (action.id == "org.freedesktop.systemd1.soft-reboot" &&
							subject.isInGroup("wheel")) {
					return polkit.Result.YES;
					}
					});
		'';
	};

	systemd.user.services.polkit-gnome-authentication-agent-1 = {
		description = "Polkit GNOME Authentication Agent";
		after = [ "graphical-session.target" ];
		wantedBy = [ "graphical-session.target" ];
		serviceConfig = {
			ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
			Restart = "on-failure";
		};
	};
}
