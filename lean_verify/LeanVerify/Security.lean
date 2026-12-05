import LeanVerify.Invariants
namespace LeanVerify
theorem elox_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : elox_kitMint st amt val = none := by
  simp [elox_kitMint, hLock]

theorem elox_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * elox_kitUnitCostWei) : elox_kitMint st amt val = none := by
  unfold elox_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem elox_kit_zero_owner_rejected (st : ContractState) :
    elox_kitAcceptOwner st 0 = none := by
  simp [elox_kitAcceptOwner]
end LeanVerify
