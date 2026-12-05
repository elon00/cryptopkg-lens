import LeanVerify.Correctness
namespace LeanVerify
def cryptopkg_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cryptopkg_lensMint cryptopkg_lensInit 2 (2 * cryptopkg_lensUnitCostWei)).isSome = true := by decide
example : cryptopkg_lensMint { cryptopkg_lensInit with locked := 2 } 1 cryptopkg_lensUnitCostWei = none := by decide
example : cryptopkg_lensAcceptOwner cryptopkg_lensInit 0 = none := by decide
end LeanVerify
