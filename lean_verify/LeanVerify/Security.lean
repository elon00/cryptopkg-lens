import LeanVerify.Invariants
namespace LeanVerify
theorem cryptopkg_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cryptopkg_lensMint st amt val = none := by
  simp [cryptopkg_lensMint, hLock]

theorem cryptopkg_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cryptopkg_lensUnitCostWei) : cryptopkg_lensMint st amt val = none := by
  unfold cryptopkg_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem cryptopkg_lens_zero_owner_rejected (st : ContractState) :
    cryptopkg_lensAcceptOwner st 0 = none := by
  simp [cryptopkg_lensAcceptOwner]
end LeanVerify
