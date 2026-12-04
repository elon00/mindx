import LeanVerify.Invariants
namespace LeanVerify
theorem mindx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mindxMint st amt val = none := by
  simp [mindxMint, hLock]

theorem mindx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mindxUnitCostWei) : mindxMint st amt val = none := by
  unfold mindxMint
  simp [Nat.not_le_of_lt hUnder]

theorem mindx_zero_owner_rejected (st : ContractState) :
    mindxAcceptOwner st 0 = none := by
  simp [mindxAcceptOwner]
end LeanVerify
