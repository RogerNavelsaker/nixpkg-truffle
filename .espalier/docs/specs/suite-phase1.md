# Truffle Phase 1 package verification contract

Track the Truffle source-to-package handoff for global Phase 1. Package verification records the eventual verified source revision, exact merged Rhizome pin, package revision, source and Cargo hashes, lockfile changes, reproducible per-package Nix build result, and channel propagation. The shipped CLI check covers relevant context, index, migration, read-only, and stats/output behavior. Turso 0555 testing is a source acceptance gate and does not imply a blanket read-only package claim.
