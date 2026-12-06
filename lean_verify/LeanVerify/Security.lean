import LeanVerify.Invariants
namespace LeanVerify
theorem spacetime_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spacetime_kitMint st amt val = none := by
  simp [spacetime_kitMint, hLock]

theorem spacetime_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spacetime_kitUnitCostWei) : spacetime_kitMint st amt val = none := by
  unfold spacetime_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem spacetime_kit_zero_owner_rejected (st : ContractState) :
    spacetime_kitAcceptOwner st 0 = none := by
  simp [spacetime_kitAcceptOwner]
end LeanVerify
