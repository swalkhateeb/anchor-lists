# Anchor lists

A small file the Anchor app downloads about once a day, so blocking can be repaired without a new version of the app.

- `shorts`: names of the app views that only full-screen short videos have.
- `clearedHosts`: sites that were blocked by mistake.

`lists-v1.json` is the list. `lists-v1.txt` is what the app reads: the signature on the first line, then the same list. The app ignores a file without a valid signature, or with a `version` that isn't higher than the one it has.

To publish a change: raise `version` in `lists-v1.json`, run `sh sign.sh <private key>`, and commit both files. The private key is never kept here.
