# Stranger off format 0.1, onto sdk 0.9.13

> Written by: Claude (opus-dev-tools helper, meta dev-tools DT3d), 2026-12-03.

The hand-written shard file still said format `0.1`, which Jake dropped on
2026-11-24 (J508); sdk 0.9.13's format refuses it and its chain can't start
below the floor. Our own pin, format 0.79.3 (sdk 0.7.0), is the last release
whose chain still reads `0.1` (FP24 landed in format 0.80.0).

So: built the source at 0.7.0, ran 0.79.3's `migrateShardfile` on the built
folder (15 data-only steps, none marked as touching the render, 0.1 ->
0.1.0.6), and carried each changed key back onto `src/` by hand-script, keeping
the source's own key order. The source built on 0.7.0 then matched the chain's
copy byte for byte. `wildshard upgrade 0.9.13` ran clean (its codemod adds
`shardVersion`), and the lint config is now the sdk's extend.

Look: the hero is fixtures/hero.py's curated title cards; no blob moved. Sky,
grade, atmosphere and level audio moved from the level manifest into
`look.level` and `audio.level` with equal values; the dropped minimap image
was a leftover "Brasscap Mesa" placeholder the engine already drops on load.
No headless capture: `wildshard dev` refuses a hand-written shard file.

`fixtures.mjs compose` still seeds from sharddev's seed; a recompose should be
checked against this shape.
