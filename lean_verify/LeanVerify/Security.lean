import LeanVerify.Invariants
namespace LeanVerify
theorem fhegate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fhegate_kitMint st amt val = none := by
  simp [fhegate_kitMint, hLock]

theorem fhegate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fhegate_kitUnitCostWei) : fhegate_kitMint st amt val = none := by
  unfold fhegate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem fhegate_kit_zero_owner_rejected (st : ContractState) :
    fhegate_kitAcceptOwner st 0 = none := by
  simp [fhegate_kitAcceptOwner]
end LeanVerify
