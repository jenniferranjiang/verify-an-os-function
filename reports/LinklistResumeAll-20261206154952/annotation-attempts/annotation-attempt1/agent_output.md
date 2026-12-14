# LinklistResumeAll annotation

The nonnull published-waiters and derived mutex specifications both execute the function body in QCP. Their entry assertions bind the common queue selector to the caller queue or to `ResumeMutex(p)`, respectively. The loop retains the exact waiting order and the implication from completing that suffix to the approved batch effect. The empty path comes from comparing the borrowed next pointer with the sentinel. The null specification returns before lock acquisition.

Each iteration borrows and restores the sentinel next slot, updates the head task exstatus, and reads the task ID before returning the slot and calling the existing registered-suspended wakeup specification. The main owner supplied the equivalent ID argument read in a local variable so the frame can be restored before the call. The original `for (;;)` body shape and frozen declarations are preserved. The queue ownership and selected-class address uniqueness facts are retained before the call, so the preservation VC can infer the precise queue-tail transition.

The main proof work includes the per-class suffix-to-batch implication from the initial invariant and preservation across generic wakeup. Existing semaphore trace material and mutex/event trace obligations are useful references; this annotation handoff has not proved those manual VCs.

The final controller generation emitted 32 manual parent obligations, 14 manual split declarations, and 55 automatic proof declarations under the original case name. No failed prior VC comparisons apply. The case library adds definitions only. Annotation and checks at this stage are excluded from pure proof time.
