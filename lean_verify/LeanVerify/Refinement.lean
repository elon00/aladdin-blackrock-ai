import LeanVerify.Correctness
namespace LeanVerify
def aladdin_blackrock_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aladdin_blackrock_aiMint aladdin_blackrock_aiInit 2 (2 * aladdin_blackrock_aiUnitCostWei)).isSome = true := by decide
example : aladdin_blackrock_aiMint { aladdin_blackrock_aiInit with locked := 2 } 1 aladdin_blackrock_aiUnitCostWei = none := by decide
example : aladdin_blackrock_aiAcceptOwner aladdin_blackrock_aiInit 0 = none := by decide
end LeanVerify
