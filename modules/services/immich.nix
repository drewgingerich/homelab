{ ... }:
{
  flake.nixosModules.immich =
    { ... }:
    {
      systemd.tmpfiles.rules = [
        "L /var/lib/immich/library - - - - /wish/media/photos"
      ];

      services.immich = {
        enable = true;
        database.enable = true;
        redis.enable = true;
        environment = {
          DB_STORAGE_TYPE = "HDD";
        };
      };

      nixpkgs.config.permittedInsecurePackages = [
        "immich-2.7.5"
      ];
    };
}
