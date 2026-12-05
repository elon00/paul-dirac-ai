import LeanVerify.Correctness
namespace LeanVerify
def paul_dirac_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (paul_dirac_aiMint paul_dirac_aiInit 2 (2 * paul_dirac_aiUnitCostWei)).isSome = true := by decide
example : paul_dirac_aiMint { paul_dirac_aiInit with locked := 2 } 1 paul_dirac_aiUnitCostWei = none := by decide
example : paul_dirac_aiAcceptOwner paul_dirac_aiInit 0 = none := by decide
end LeanVerify
