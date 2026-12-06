-- Grounded in spacetime-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spacetime_kitUnitCostWei : Nat := 100000
def spacetime_kitMaxCap : Nat := 10000
def spacetime_kitDecimals : Nat := 18
inductive SpacetimeKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
