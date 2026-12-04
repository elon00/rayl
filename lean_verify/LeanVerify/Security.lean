import LeanVerify.Invariants
namespace LeanVerify
theorem rayl_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : raylMint st amt val = none := by
  simp [raylMint, hLock]

theorem rayl_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * raylUnitCostWei) : raylMint st amt val = none := by
  unfold raylMint
  simp [Nat.not_le_of_lt hUnder]

theorem rayl_zero_owner_rejected (st : ContractState) :
    raylAcceptOwner st 0 = none := by
  simp [raylAcceptOwner]
end LeanVerify
