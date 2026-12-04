import LeanVerify.Invariants
namespace LeanVerify
theorem nickel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nickelMint st amt val = none := by
  simp [nickelMint, hLock]

theorem nickel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nickelUnitCostWei) : nickelMint st amt val = none := by
  unfold nickelMint
  simp [Nat.not_le_of_lt hUnder]

theorem nickel_zero_owner_rejected (st : ContractState) :
    nickelAcceptOwner st 0 = none := by
  simp [nickelAcceptOwner]
end LeanVerify
