import LeanVerify.Invariants
namespace LeanVerify
theorem blockchain_for_financial_transections_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blockchain_for_financial_transectionsMint st amt val = none := by
  simp [blockchain_for_financial_transectionsMint, hLock]

theorem blockchain_for_financial_transections_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blockchain_for_financial_transectionsUnitCostWei) : blockchain_for_financial_transectionsMint st amt val = none := by
  unfold blockchain_for_financial_transectionsMint
  simp [Nat.not_le_of_lt hUnder]

theorem blockchain_for_financial_transections_zero_owner_rejected (st : ContractState) :
    blockchain_for_financial_transectionsAcceptOwner st 0 = none := by
  simp [blockchain_for_financial_transectionsAcceptOwner]
end LeanVerify
