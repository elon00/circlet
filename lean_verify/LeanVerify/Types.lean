-- Grounded in circlet (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def circletUnitCostWei : Nat := 1
def circletMaxCap : Nat := 10000
def circletDecimals : Nat := 9
inductive CircletErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
