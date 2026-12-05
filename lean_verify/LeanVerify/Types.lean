-- Grounded in bufferx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bufferx_runUnitCostWei : Nat := 100000
def bufferx_runMaxCap : Nat := 10000
def bufferx_runDecimals : Nat := 18
inductive BufferxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
