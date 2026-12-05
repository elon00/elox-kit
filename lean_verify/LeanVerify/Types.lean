-- Grounded in elox-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def elox_kitUnitCostWei : Nat := 100000
def elox_kitMaxCap : Nat := 10000
def elox_kitDecimals : Nat := 18
inductive EloxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
