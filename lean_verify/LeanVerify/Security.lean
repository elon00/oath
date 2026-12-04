import LeanVerify.Invariants
namespace LeanVerify
theorem oath_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : oathMint st amt val = none := by
  simp [oathMint, hLock]

theorem oath_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * oathUnitCostWei) : oathMint st amt val = none := by
  unfold oathMint
  simp [Nat.not_le_of_lt hUnder]

theorem oath_zero_owner_rejected (st : ContractState) :
    oathAcceptOwner st 0 = none := by
  simp [oathAcceptOwner]
end LeanVerify
