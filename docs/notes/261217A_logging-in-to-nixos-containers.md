---
tags:
  - 'nixos'
  - 'nixos-containers'
---

https://stackoverflow.com/questions/64985883/nixos-container-with-custom-user-systemd-unit

I can run the `root-login` subcommand to get a root shell in the container.

```sh
sudo nixos-container root-login immich
```

When I try to get a user shell using the `login` subcommand, though, I get an error.

```sh
sudo nixos-container login immich
```

```
Failed to get login PTY: Unit container-getty@1.service not found.
```

https://discourse.nixos.org/t/nixos-container-login-failed/65985
https://lists.freedesktop.org/archives/systemd-devel/2015-March/029586.html
https://github.com/systemd/systemd/issues/685
https://github.com/systemd/systemd/issues/1298

As of Dec 14th, 2026, `nixos-container login <container_name>` actually just runs `machinectl login -- <container_name>`.

It looks like `machinectl shell <container_name>` works just fine.

What's the difference between the `login` and `shell` subcommands?
The manpage provides some description of each,
but I haven't spent enough time to understand it well.

https://man7.org/linux/man-pages/man1/machinectl.1.html#shell

