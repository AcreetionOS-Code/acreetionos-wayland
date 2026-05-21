# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

This is the **Wayland edition placeholder** of AcreetionOS Cinnamon — one of three sibling display-server variants in the wider `AcreetionOS-Cinnamon` workspace (the others are `X11/` and `XLibre/`). See [`../CLAUDE.md`](../CLAUDE.md) for the workspace-level overview, including the rationale for the self-managed AcreetionOS repositories and how the three variants relate.

**Nothing is built here yet.** This directory exists to reserve a slot for the future Wayland Cinnamon edition. For working AcreetionOS Cinnamon builds today, see `../X11/` (recommended) or `../XLibre/`.

## What Wayland is

Wayland is the modern display protocol designed to replace the X Window System. Created by Kristian Høgsberg (Red Hat) in 2008, it merges the display server and compositor into a single process, uses direct client-side rendering, and offers stronger isolation and per-frame correctness than X. It is now the default session on most major distros (Fedora, Ubuntu, Debian, RHEL) and on GNOME and KDE Plasma.

## Why no build yet

Cinnamon's Wayland support is still maturing upstream. This edition is pending. Once work begins, it will follow the same `archiso` profile pattern as the X11 and XLibre variants:

- `profiledef.sh` defining ISO metadata + `file_permissions`
- `packages.x86_64` listing the Cinnamon + Wayland stack
- `pacman.conf` pointing at the AcreetionOS self-managed repositories
- `airootfs/` overlay with installer scripts and Cinnamon configuration
- `grub/` / `efiboot/` (likely no `syslinux/` if BIOS support is dropped)

When starting that work, the easiest path is to copy `../X11/` as a baseline and swap the package stack — but be deliberate about which X11-variant extras (web pages, chatbot, etc.) should and shouldn't carry over.

## Notes when editing

- This is one of three parallel variants. The other two are independent git repos / archiso profiles — changes here don't propagate.
- Do **not** add Arch upstream repos to any future `pacman.conf` here: per the X11 variant's `Changes.md`, doing so breaks the AcreetionOS keyring.
