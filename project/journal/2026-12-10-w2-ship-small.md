# Wave 2 small shards: Stranger (lane w2-ship-small)

- sdk 0.10.8 (format 0.110.0): `wildshard upgrade 0.10.8`, check pass. Committed to main; not uploaded (its first pin is Jake's call).
- Not ported: its encounter `respawn` needs `world/waypoints` posts written first, and a post-only encounter is refused by
  `wildshard check` on engine 0.1.138 (the report world calls `postedEncounters(shard)` with no sections; engine
  `runtimeCreatures.ts:212`). `meat`, `hide`, `lever`, `sword` need no rename: format 0.110 keeps them as stock icons.
