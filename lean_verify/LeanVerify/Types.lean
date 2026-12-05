-- Grounded in actorx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def actorx_runUnitCostWei : Nat := 100000
def actorx_runMaxCap : Nat := 10000
def actorx_runDecimals : Nat := 18
inductive ActorxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
