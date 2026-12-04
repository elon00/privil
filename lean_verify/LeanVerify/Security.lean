import LeanVerify.Invariants
namespace LeanVerify
theorem privil_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : privilMint st amt val = none := by
  simp [privilMint, hLock]

theorem privil_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * privilUnitCostWei) : privilMint st amt val = none := by
  unfold privilMint
  simp [Nat.not_le_of_lt hUnder]

theorem privil_zero_owner_rejected (st : ContractState) :
    privilAcceptOwner st 0 = none := by
  simp [privilAcceptOwner]
end LeanVerify
