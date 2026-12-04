import LeanVerify.State
namespace LeanVerify
def blockchain_for_financial_transectionsMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * blockchain_for_financial_transectionsUnitCostWei then none
  else if st.totalSupply + amount > blockchain_for_financial_transectionsMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def blockchain_for_financial_transectionsAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
