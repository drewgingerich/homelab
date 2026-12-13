The systemd-tmpfiles service manages the lifecycle of directories and files
based on declarative configuration files.

https://dev.to/lyraalishaikh/stop-hand-crafting-run-and-tmp-trees-practical-systemd-tmpfiles-on-linux-3561
https://www.freedesktop.org/software/systemd/man/latest/tmpfiles.d.html

Because it's declarative, it's a great (and common) way to manage the filesystem in NixOS,
to e.g. make sure a folder exists and set its permissions.

For example, to create `/tank/media` owned by `root:root` and `/tank/media/photos` owned by `root:photos`:

```nix
systemd.tmpfiles.rules = [
  "d /tank 0750 root root - -"
  "d /tank/media 0750 root root - -"
  "d /tank/media/photos 0750 root photos - -"
];
```

The `d` type means create a directory.

NixOS also exposes a structured way to define systemd-tmpfile rules.
I appreciate the clarity of the structure, but don't like how much space it uses.

```nix
systemd.tmpfiles.settings = {
  "system" = {
    "/tank" = {
      d = {
        user = "root";
        group = "root";
        mode = "0750";
      };
    };
    "/tank/media" = {
      d = {
        user = "root";
        group = "root";
        mode = "0750";
      };
    };
    "/tank/media/photos" = {
      d = {
        user = "root";
        group = "photos";
        mode = "0770";
      };
    };
  };
};
```

After rebuilding NixOS, check the config using the `systemd-tmpfiles` command.

```sh
sudo systemd-tmpfiles --cat-config
```

Manually run `systemd-tmpfiles` to catch errors.

```sh
sudo systemd-tmpfiles --create
sudo systemd-tmpfiles --clean
```

One gotcha is that systemd-tmpfile will refuse to create a privileged (system-user-owned) directory or file within an unprivileged (user-owned) directory.
This is a security precaution.

```txt
Detected unsafe path transition /wish/app-data (owned by drew) → /wish/app-data/immich (owned by immich) during canonicalization of wish/app-data/immich.
```

https://github.com/systemd/systemd/issues/13052

For more detailed logs, set systemd's log level to debug.

```sh
sudo SYSTEMD_LOG_LEVEL=debug systemd-tmpfiles --create
```
