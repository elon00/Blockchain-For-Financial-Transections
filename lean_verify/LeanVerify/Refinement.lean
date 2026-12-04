import LeanVerify.Correctness
namespace LeanVerify
def blockchain_for_financial_transectionsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blockchain_for_financial_transectionsMint blockchain_for_financial_transectionsInit 2 (2 * blockchain_for_financial_transectionsUnitCostWei)).isSome = true := by decide
example : blockchain_for_financial_transectionsMint { blockchain_for_financial_transectionsInit with locked := 2 } 1 blockchain_for_financial_transectionsUnitCostWei = none := by decide
example : blockchain_for_financial_transectionsAcceptOwner blockchain_for_financial_transectionsInit 0 = none := by decide
end LeanVerify
