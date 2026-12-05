-- Grounded in assetvault-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def assetvault_gateUnitCostWei : Nat := 100000
def assetvault_gateMaxCap : Nat := 10000
def assetvault_gateDecimals : Nat := 18
inductive AssetvaultGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
