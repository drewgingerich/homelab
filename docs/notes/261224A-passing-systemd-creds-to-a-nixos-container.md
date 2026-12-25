---
tags:
  - "nixos"
  - "nixos-containers"
  - "systemd"
  - "systemd-credentials"
  - "systemd-nspawn"
---

# Passing systemd credentials to a NixOS container

Create a systemd credential on the host.

https://systemd.io/CREDENTIALS/

```sh
openssl req -newkey rsa:4096 \
    -x509 \
    -sha256 \
    -days 3650 \
    -nodes \
    -out /etc/credstore/whoami.crt \
    -keyout /etc/credstore/whoami.key
```

Use the `extraFlags` option to load credentials into the container.

https://www.freedesktop.org/software/systemd/man/latest/systemd-nspawn.html#Credentials

```nix
containers.whoami = {
  extraFlags = [
    "--load-credential=whoami.crt:/etc/credstore/whoami.crt"
    "--load-credential=whoami.key:/etc/credstore/whoami.key"
  ];
};
```

Check that the credentials have been passed to the container.

```sh
machinectl shell whoami /run/current-system/sw/bin/systemd-creds --system
```
```
NAME       SECURE SIZE PATH
whoami.key secure 3.1K /run/credentials/@system/whoami.key
whoami.crt secure 1.9K /run/credentials/@system/whoami.crt
```

Pass the credentials from the container system to the service.

```nix
containers.whoami = {
  extraFlags = [
    "--load-credential=whoami.crt:/etc/credstore/whoami.crt"
    "--load-credential=whoami.key:/etc/credstore/whoami.key"
  ];

  config = {
    services.whoami.enable = true;

    systemd.services."whoami" = {
      serviceConfig = {
        ImportCredential = "whoami*";
      };
      preStart = "/run/current-system/sw/bin/systemd-creds"
    };
  };
};
```

Check that the credentials have been passed to the service.

```sh
sudo journalctl -M whoami -u whoami
```
```
Dec 24 20:34:14 whoami systemd[1]: Starting whoami.service...
Dec 24 20:34:14 whoami whoami-pre-start[284]: NAME       SECURE   SIZE PATH
Dec 24 20:34:14 whoami whoami-pre-start[284]: whoami.key insecure 3.1K /run/credentials/whoami.service/whoami.key
Dec 24 20:34:14 whoami whoami-pre-start[284]: whoami.crt insecure 1.9K /run/credentials/whoami.service/whoami.crt
```

## Resources

https://dee.underscore.world/blog/systemd-credentials-nixos-containers/
https://www.systemshardening.com/articles/linux/systemd-credentials-hardening/
