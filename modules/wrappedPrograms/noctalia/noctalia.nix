{
  self,
  inputs,
  ...
}: {
  perSystem = {
    pkgs,
    self',
    ...
  }: {
    packages.myNoctalia = inputs.wrappers.wrappers.noctalia.wrap {
      inherit pkgs;

      settings = {
        theme = {
          mode = "dark";
          source = "builtin";
          builtin = "Catppuccin";
        };

        bar.main = {
          position = "top";

          margin_ends = 0;
          margin_edge = 0;
          radius = 0;

          start = ["clock"];
          center = ["workspaces"];
          end = ["tray" "notifications" "battery" "volume" "brightness" "control-center"];
        };

        widget.clock = {
          type = "clock";
          format = "{:%-I:%M %p %a, %b %d %Y}";
          vertical_format = "{:%H\n%M\n-\n%d\n%m}";
          tooltip_format = "{:%H:%M}";
        };

        wallpaper.enabled = false;
        dock.enabled = false;
      };
    };
  };
}
