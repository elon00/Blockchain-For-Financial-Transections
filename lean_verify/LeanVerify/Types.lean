-- Grounded in Blockchain-For-Financial-Transections (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def blockchain_for_financial_transectionsUnitCostWei : Nat := 100000
def blockchain_for_financial_transectionsMaxCap : Nat := 10000
def blockchain_for_financial_transectionsDecimals : Nat := 18
inductive BlockchainForFinancialTransectionsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
