import LeanVerify.Correctness
namespace LeanVerify
def bufferx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bufferx_runMint bufferx_runInit 2 (2 * bufferx_runUnitCostWei)).isSome = true := by decide
example : bufferx_runMint { bufferx_runInit with locked := 2 } 1 bufferx_runUnitCostWei = none := by decide
example : bufferx_runAcceptOwner bufferx_runInit 0 = none := by decide
end LeanVerify
