import LeanVerify.Invariants
namespace LeanVerify
theorem voltx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voltxMint st amt val = none := by
  simp [voltxMint, hLock]

theorem voltx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voltxUnitCostWei) : voltxMint st amt val = none := by
  unfold voltxMint
  simp [Nat.not_le_of_lt hUnder]

theorem voltx_zero_owner_rejected (st : ContractState) :
    voltxAcceptOwner st 0 = none := by
  simp [voltxAcceptOwner]
end LeanVerify
