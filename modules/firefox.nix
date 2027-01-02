{ ... }:
{
  flake.homeModules.firefox =
    { ... }:
    {
      programs.firefox = {
        enable = true;
        profiles = {
          default = {
            id = 0;
            name = "default";
            isDefault = true;
            settings = {
              "signon.rememberSignons" = false;
              "widget.use-xdg-desktop-portal.file-picker" = 1;
              "browser.aboutConfig.showWarning" = false;
              "browser.compactmode.show" = true;
            };
            search = {
              force = true;
              default = "udm14";
              engines = {
                "udm14" = {
                  urls = [
                    {
                      template = "https://www.google.com/search?";
                      params = [
                        {
                          name = "udm";
                          value = "14";
                        }
                        {
                          name = "q";
                          value = "{searchTerms}";
                        }
                      ];
                    }
                  ];
                };
              };
            };
          };
        };
      };
    };
}
