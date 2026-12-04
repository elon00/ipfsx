-- Grounded in ipfsx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ipfsxUnitCostWei : Nat := 100000
def ipfsxMaxCap : Nat := 10000
def ipfsxDecimals : Nat := 18
inductive IpfsxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
