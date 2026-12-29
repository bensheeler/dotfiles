# tmux popup implementation plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans. Track steps with checkboxes.

**Goal:** Open a shell in the current pane's directory with Ctrl+b then Shift+p.

**Architecture:** Add one native binding beside the splits in `tmux/.tmux.conf`. The home config links here.

**Tech Stack:** tmux 3.8

**Spec:** [Popup design](../specs/2026-12-29-tmux-popup-design.md)

## Global Constraints

Centered, 90% in both dimensions, close on shell exit.

## Review Focus

Check uppercase P, lowercase p preservation, paths with spaces, sizing and shell exit.

### Task 1: Add and verify the binding

- [x] Check `tmux list-keys -T prefix P` reports an unbound key.
- [x] Add `bind P display-popup -E -w 90% -h 90% -d "#{pane_current_path}"` after the splits.
- [x] Load the config in an isolated tmux server. Check both key mappings, open from a directory containing spaces, verify `pwd` and popup dimensions, then exit back to the pane.
- [x] Check `git diff --check` and commit only the intended files.
