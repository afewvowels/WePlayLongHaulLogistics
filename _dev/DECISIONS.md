# DECISIONS.md
Owner: the user. Scope calls and design choices, one line each, with a reason.
These override SPEC.md if the two conflict.

- D1 (2026-12-02): The mod exposes a remote interface `wp-long-haul` (see SPEC) so the tests can read pad state and trigger dispatch passes. v1 had none; it's the only intended difference from v1's behaviour.
- D2 (2026-12-02): Graphics, sounds, the thumbnail and `prototypes/graphics.lua` are starter files. The benchmark is about the logistics code, not sprite plumbing. Don't rewrite them.
- D3 (2026-12-02): Player-facing text is written by the frontier reviewer (Claude): all of locale.cfg, info.json "description", and changelog wording. Implementers add the locale keys the code needs with a short placeholder value, and never rewrite existing locale text.
- D4 (2026-12-02): Things a headless test can't do (rotating with R, clicking GUI elements, building as a player past the pad limit, looking at sprites) are covered by code review plus a manual check in the desktop game.
- D5 (2026-12-02): v2 is a fresh start on the `v2` branch: no migrations from v1 saves, no `finish_old_flight`-style compatibility code.
- D6 (2026-12-02): Rotating a pad does NOT re-plan drones already flying to it. They keep the approach they launched with; only drones launched after the rotation use the new runway. That's how v1 behaves, and the user prefers it. This overrides R31's optional suggestion.
- D7 (2026-12-02): R46 (after loading a drone, lower the cached network stock of the other pads on the supplier's network) goes beyond v1, which can let two requesting outposts on one network both ship. Keep it: it's what SPEC M5a says. It has no check (R41 first half): the v1 reference fails such a check, and v1 is the answer key for these tests.
