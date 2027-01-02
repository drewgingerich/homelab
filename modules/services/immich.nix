{ ... }:
{
  flake.nixosModules.immich =
    { ... }:
    {
      systemd.tmpfiles.rules = [
        "L+ /var/lib/immich/library - - - - /wish/media/pictures"
      ];

      services.immich = {
        enable = true;
        host = "0.0.0.0";
        openFirewall = true;
        database.enable = true;
        redis.enable = true;
        environment = {
          DB_STORAGE_TYPE = "HDD";
        };
        settings = {
          "backup" = {
            "database" = {
              "cronExpression" = "0 02 * * *";
              "enabled" = true;
              "keepLastAmount" = 2;
            };
          };
          "newVersionCheck" = {
            "enabled" = false;
          };
          "reverseGeocoding" = {
            "enabled" = false;
          };
          "storageTemplate" = {
            "enabled" = true;
            "hashVerificationEnabled" = true;
            "template" = "{{y}}-{{MM}}/{{filename}}";
          };
        };
      };

      systemd.services.immich-server.serviceConfig = {
        RestartSteps = "4";
        RestartMaxDelaySec = "160";
      };

      nixpkgs.config.permittedInsecurePackages = [
        "immich-2.7.5"
      ];
    };
}
