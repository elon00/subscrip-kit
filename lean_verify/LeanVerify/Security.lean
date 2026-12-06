import LeanVerify.Invariants
namespace LeanVerify
theorem subscrip_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : subscrip_kitMint st amt val = none := by
  simp [subscrip_kitMint, hLock]

theorem subscrip_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * subscrip_kitUnitCostWei) : subscrip_kitMint st amt val = none := by
  unfold subscrip_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem subscrip_kit_zero_owner_rejected (st : ContractState) :
    subscrip_kitAcceptOwner st 0 = none := by
  simp [subscrip_kitAcceptOwner]
end LeanVerify
