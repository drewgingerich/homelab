---
tags:
  - "systemd"
---

# Configuring exponential backoffs of restarts for systemd services

Set up exponential backoff for service restarts to prevent thundering herd.

```
RestartSec=10
RestartSteps=4
RestartMaxDelaySec=160
```

https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#RestartSteps=

Can also randomize the restart delay to help prevent services from starting at the same time and encountering resource contention.

```
RestartRandomizedDelaySec=20
```

https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#RestartRandomizedDelaySec=

