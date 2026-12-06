import LeanVerify.Correctness
namespace LeanVerify
def subscrip_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (subscrip_kitMint subscrip_kitInit 2 (2 * subscrip_kitUnitCostWei)).isSome = true := by decide
example : subscrip_kitMint { subscrip_kitInit with locked := 2 } 1 subscrip_kitUnitCostWei = none := by decide
example : subscrip_kitAcceptOwner subscrip_kitInit 0 = none := by decide
end LeanVerify
