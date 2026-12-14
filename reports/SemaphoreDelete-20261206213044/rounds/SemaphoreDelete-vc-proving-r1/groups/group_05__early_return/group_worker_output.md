# Early return proof

All three assigned top-level VCs and the one active split goal are complete. The split establishes the value of the null constant. The two invalid-ID paths reduce the `IF` guard to the unit return while retaining the prior outside-critical resource. They do not need an observation of the lock or any assertion about queue references because both returns occur before lock acquisition.

Exact group-check exited zero and reported passed in 121.850 seconds on the first attempt. No case library changes were needed.
