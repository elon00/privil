-- Grounded in privil (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def privilUnitCostWei : Nat := 1
def privilMaxCap : Nat := 10000
def privilDecimals : Nat := 9
inductive PrivilErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
