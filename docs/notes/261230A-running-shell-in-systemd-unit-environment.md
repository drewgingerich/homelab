---
tags:
  - "systemd"
---

# Running a shell in the environment of a systemd unit

To get a shell:

```sh
systemd-analyze unit-shell <unit-name>
```

To run a command directly:

```sh
systemd-analyze unit-shell <unit-name> <command>
```

https://www.freedesktop.org/software/systemd/man/258/systemd-analyze.html#systemd-analyze%20unit-shell%20SERVICE%20%5Bcommand...%5D
