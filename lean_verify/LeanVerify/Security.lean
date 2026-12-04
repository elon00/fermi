import LeanVerify.Invariants
namespace LeanVerify
theorem fermi_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fermiMint st amt val = none := by
  simp [fermiMint, hLock]

theorem fermi_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fermiUnitCostWei) : fermiMint st amt val = none := by
  unfold fermiMint
  simp [Nat.not_le_of_lt hUnder]

theorem fermi_zero_owner_rejected (st : ContractState) :
    fermiAcceptOwner st 0 = none := by
  simp [fermiAcceptOwner]
end LeanVerify
