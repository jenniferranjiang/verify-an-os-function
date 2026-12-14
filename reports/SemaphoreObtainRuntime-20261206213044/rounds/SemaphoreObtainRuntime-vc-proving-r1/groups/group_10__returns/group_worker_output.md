# Return paths

Exact QCP group check passed in 39.294 seconds for all six assigned top-level witnesses.

The successful decrement, lookup miss, and rollback exits reuse their checked return continuation and the unlock post-state. The three early exits choose the current proposition-based invalid-input guard, retain the initial outside-critical resource, and return the specified error.
