# 01 — Merged app shell

**What to build:** A fourth app that installs alongside the EN/RU/BG apps and runs
identically to the English build — new package identity, electric-purple `#BF00FF`
launcher icon, and its own retained keystore. Scaffold only, no behavior change yet.

**Blocked by:** None — can start immediately.

**Status:** done

- [x] Builds and signs from a fresh English decompile under its own package identity
- [x] Electric-purple `#BF00FF` icon across all densities, distinct from blue/red/green
- [x] Own keystore created and retained for future updates
- [ ] Installs and runs alongside the three existing apps; behaves as the English build
      (on-device smoke test — manual step)
