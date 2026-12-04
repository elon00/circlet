import LeanVerify.Invariants
namespace LeanVerify
theorem circlet_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : circletMint st amt val = none := by
  simp [circletMint, hLock]

theorem circlet_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * circletUnitCostWei) : circletMint st amt val = none := by
  unfold circletMint
  simp [Nat.not_le_of_lt hUnder]

theorem circlet_zero_owner_rejected (st : ContractState) :
    circletAcceptOwner st 0 = none := by
  simp [circletAcceptOwner]
end LeanVerify
