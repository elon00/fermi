-- Grounded in fermi (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fermiUnitCostWei : Nat := 1
def fermiMaxCap : Nat := 10000
def fermiDecimals : Nat := 9
inductive FermiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
