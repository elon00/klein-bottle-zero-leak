import LeanVerify.State
namespace LeanVerify
def klein_bottle_zero_leakMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * klein_bottle_zero_leakUnitCostWei then none
  else if st.totalSupply + amount > klein_bottle_zero_leakMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def klein_bottle_zero_leakAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
