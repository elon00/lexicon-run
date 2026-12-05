import LeanVerify.Invariants
namespace LeanVerify
theorem lexicon_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lexicon_runMint st amt val = none := by
  simp [lexicon_runMint, hLock]

theorem lexicon_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lexicon_runUnitCostWei) : lexicon_runMint st amt val = none := by
  unfold lexicon_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem lexicon_run_zero_owner_rejected (st : ContractState) :
    lexicon_runAcceptOwner st 0 = none := by
  simp [lexicon_runAcceptOwner]
end LeanVerify
