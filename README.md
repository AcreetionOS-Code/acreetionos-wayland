# AcreetionOS Cinnamon — Wayland Edition

## Cancelled — Archived

**This edition was cancelled before it shipped. This repository is archived and read-only; the Wayland direction for AcreetionOS has been dropped entirely.**

For working AcreetionOS Cinnamon builds, see the sibling editions:

- **X11** — Standard X.Org Server edition (recommended).
- **XLibre** — XLibre (xorg-server fork) edition.

## Why we cancelled it

This edition started as a placeholder because Cinnamon's Wayland support was still maturing upstream. While we waited, the other Wayland editions of AcreetionOS gave us a long, hard look at what Wayland actually means for our users — and the answer was: not our mission.

AcreetionOS exists so that ordinary people get an Arch-based desktop that simply works, every single login. The Wayland editions never got close:

- **Never stable enough.** Across every Wayland compositor we tried, sessions failed to start on common hardware, crashes took down the whole desktop instead of one window, and each upstream release reshuffled what broke next.
- **Ease of access went backwards.** Screen readers, on-screen keyboards, remote assistance, and multi-monitor setups all regressed under Wayland on exactly the machines our community runs.
- **Never easy enough for normal people.** When a Wayland session breaks, fixing it means environment variables, compositor flags, and log archaeology — developer work we refuse to push onto non-technical users.

It simply will never be stable enough for ease of access, or easy enough for normal people, within any timeframe we consider acceptable. So rather than build another placeholder toward a goal we no longer believe in, we are cancelling this edition outright and putting everything into the proven X11/XLibre desktops where AcreetionOS delivers on its promise.

The rest of this README is kept as historical record.

---

## About AcreetionOS

AcreetionOS Linux is a community-driven, lightweight, and versatile distribution. It is currently **based on Arch Linux**, with the long-term goal of becoming a parallel\* distribution with its own base. AcreetionOS ships **self-managed repositories** hosted at `iso.acreetionos.org:8448` rather than consuming upstream Arch — a deliberate stability mechanism for end users.

## Project Information

- **Status:** Cancelled — never implemented
- **License:** GPL-3.0 (project-wide)
- **Maintainers:** Darren Clift (@cobra3282000), Natalie Spiva (@spivanatalie64)

---

\* *Parallel distribution: a distribution similar to, but with a different goal set than, its upstream.*
