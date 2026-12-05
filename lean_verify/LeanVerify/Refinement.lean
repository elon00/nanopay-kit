import LeanVerify.Correctness
namespace LeanVerify
def nanopay_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nanopay_kitMint nanopay_kitInit 2 (2 * nanopay_kitUnitCostWei)).isSome = true := by decide
example : nanopay_kitMint { nanopay_kitInit with locked := 2 } 1 nanopay_kitUnitCostWei = none := by decide
example : nanopay_kitAcceptOwner nanopay_kitInit 0 = none := by decide
end LeanVerify
