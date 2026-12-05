-- Grounded in lexicon-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lexicon_runUnitCostWei : Nat := 100000
def lexicon_runMaxCap : Nat := 10000
def lexicon_runDecimals : Nat := 18
inductive LexiconRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
