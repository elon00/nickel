-- Grounded in nickel (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nickelUnitCostWei : Nat := 1
def nickelMaxCap : Nat := 10000
def nickelDecimals : Nat := 9
inductive NickelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
