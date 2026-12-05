-- Grounded in cryptopkg-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cryptopkg_lensUnitCostWei : Nat := 100000
def cryptopkg_lensMaxCap : Nat := 10000
def cryptopkg_lensDecimals : Nat := 18
inductive CryptopkgLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
