import LeanVerify.Correctness
namespace LeanVerify
def lexicon_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lexicon_runMint lexicon_runInit 2 (2 * lexicon_runUnitCostWei)).isSome = true := by decide
example : lexicon_runMint { lexicon_runInit with locked := 2 } 1 lexicon_runUnitCostWei = none := by decide
example : lexicon_runAcceptOwner lexicon_runInit 0 = none := by decide
end LeanVerify
