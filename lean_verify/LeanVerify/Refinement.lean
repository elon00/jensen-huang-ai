import LeanVerify.Correctness
namespace LeanVerify
def jensen_huang_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (jensen_huang_aiMint jensen_huang_aiInit 2 (2 * jensen_huang_aiUnitCostWei)).isSome = true := by decide
example : jensen_huang_aiMint { jensen_huang_aiInit with locked := 2 } 1 jensen_huang_aiUnitCostWei = none := by decide
example : jensen_huang_aiAcceptOwner jensen_huang_aiInit 0 = none := by decide
end LeanVerify
