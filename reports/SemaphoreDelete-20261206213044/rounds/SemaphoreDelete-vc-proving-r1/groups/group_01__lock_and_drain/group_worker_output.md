# Lock and drain proof

Three assigned top-level VCs closed with `Qed`. The lock witness applies the checked deletion entry at the actual running-task observation under `os_inv`. The nonempty path derives the checked condition after `semaphore_resume_all_effect`, and the empty path restores the borrowed pending DLL and keeps the lock snapshot. The unused pure split retains its generated abort.

The exact group-check exited zero and reported passed in 69.177 seconds. Earlier iterations exposed proof-script issues with list-lemma application, custom field notation and a redundant tactic. No canonical source or group library changes were needed.
