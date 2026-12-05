import LeanVerify.Invariants
namespace LeanVerify
theorem nanopay_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nanopay_kitMint st amt val = none := by
  simp [nanopay_kitMint, hLock]

theorem nanopay_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nanopay_kitUnitCostWei) : nanopay_kitMint st amt val = none := by
  unfold nanopay_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem nanopay_kit_zero_owner_rejected (st : ContractState) :
    nanopay_kitAcceptOwner st 0 = none := by
  simp [nanopay_kitAcceptOwner]
end LeanVerify
