-- Grounded in mindx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mindxUnitCostWei : Nat := 1
def mindxMaxCap : Nat := 10000
def mindxDecimals : Nat := 9
inductive MindxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
