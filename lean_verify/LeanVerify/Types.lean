-- Grounded in subscrip-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def subscrip_kitUnitCostWei : Nat := 100000
def subscrip_kitMaxCap : Nat := 10000
def subscrip_kitDecimals : Nat := 18
inductive SubscripKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
