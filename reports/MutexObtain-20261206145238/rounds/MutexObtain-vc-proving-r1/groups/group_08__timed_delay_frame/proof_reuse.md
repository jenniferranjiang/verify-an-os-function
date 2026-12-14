# Proof reuse

The historical semaphore obtain timed-delay proof supplies the structure of the delay slot decomposition and reassembly. The mutex case uses its successful enqueue relation for non-self-ownership, its current task/assign/world definitions, and the current `os_inv_delay_window` projection. The legacy proof is not imported. The adapted argument is a group-local helper and the four original-name witnesses use that helper or their own restoration premise.
