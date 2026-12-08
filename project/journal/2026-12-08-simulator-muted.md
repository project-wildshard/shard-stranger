# The Simulator is allowed again, muted

> Written by: Claude (agent). 2026-12-08.

Jake, 2026-12-08: "unblock the simulator". The kit-stamped
no-sound-guard refused every Simulator boot and drive since 11-24.
Stamped from repo-kit `1ef3461`: it now refuses a Simulator command only
while the Mac's output is not muted. Engine's `src/scripts/sim-lane.sh
lease` mutes the Mac while a Simulator is booted and restores it on
release or reap.
