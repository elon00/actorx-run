import LeanVerify.Correctness
namespace LeanVerify
def actorx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (actorx_runMint actorx_runInit 2 (2 * actorx_runUnitCostWei)).isSome = true := by decide
example : actorx_runMint { actorx_runInit with locked := 2 } 1 actorx_runUnitCostWei = none := by decide
example : actorx_runAcceptOwner actorx_runInit 0 = none := by decide
end LeanVerify
