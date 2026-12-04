import LeanVerify.Invariants
namespace LeanVerify
theorem business_handbook_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : business_handbookMint st amt val = none := by
  simp [business_handbookMint, hLock]

theorem business_handbook_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * business_handbookUnitCostWei) : business_handbookMint st amt val = none := by
  unfold business_handbookMint
  simp [Nat.not_le_of_lt hUnder]

theorem business_handbook_zero_owner_rejected (st : ContractState) :
    business_handbookAcceptOwner st 0 = none := by
  simp [business_handbookAcceptOwner]
end LeanVerify
