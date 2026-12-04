-- Grounded in rayl (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def raylUnitCostWei : Nat := 1
def raylMaxCap : Nat := 10000
def raylDecimals : Nat := 9
inductive RaylErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
