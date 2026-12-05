-- Grounded in diffpriv-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def diffpriv_gateUnitCostWei : Nat := 100000
def diffpriv_gateMaxCap : Nat := 10000
def diffpriv_gateDecimals : Nat := 18
inductive DiffprivGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
