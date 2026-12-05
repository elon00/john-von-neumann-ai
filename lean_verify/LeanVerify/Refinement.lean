import LeanVerify.Correctness
namespace LeanVerify
def john_von_neumann_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (john_von_neumann_aiMint john_von_neumann_aiInit 2 (2 * john_von_neumann_aiUnitCostWei)).isSome = true := by decide
example : john_von_neumann_aiMint { john_von_neumann_aiInit with locked := 2 } 1 john_von_neumann_aiUnitCostWei = none := by decide
example : john_von_neumann_aiAcceptOwner john_von_neumann_aiInit 0 = none := by decide
end LeanVerify
