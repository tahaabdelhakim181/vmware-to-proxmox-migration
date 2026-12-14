# Migration reference utilities

These independently reconstructed examples are not original enterprise scripts.

1. Run the [preflight checks](../examples/migration-preflight.sh).
2. Verify a recoverable backup, stop source writes and export the disk with snapshots consolidated.
3. Create a stopped target VM with compatible firmware and hardware.
4. Run [disk import](import-disk.sh). This is an alternative offline import workflow, not a claim that it was used in the original project.
5. Attach the imported disk, configure boot order and network, then start the VM in an isolated test network.
6. Run [post-migration checks](post-migration-check.sh) and validate application services.
7. Retain the source until acceptance. If rollback is needed, stop the target before restarting the source and reconcile any target-side writes.

No live infrastructure testing has been performed.
