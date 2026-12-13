import Target

private def parkingRel (u v : Fin 8) : Prop :=
  (u.val, v.val) ∈
    ({(0, 1), (1, 2), (0, 2), (1, 3), (3, 7), (1, 7),
      (1, 6), (6, 4), (4, 5), (5, 1)} : Finset (ℕ × ℕ))

private instance : DecidableRel parkingRel :=
  fun u v => inferInstanceAs (Decidable ((u.val, v.val) ∈
    ({(0, 1), (1, 2), (0, 2), (1, 3), (3, 7), (1, 7),
      (1, 6), (6, 4), (4, 5), (5, 1)} : Finset (ℕ × ℕ))))

private def parkingGraph : SimpleGraph (Fin 8) := SimpleGraph.fromRel parkingRel

private instance : DecidableRel parkingGraph.Adj := fun u v =>
  inferInstanceAs (Decidable (u ≠ v ∧ (parkingRel u v ∨ parkingRel v u)))

private def parkingAfter (available : Finset (Fin 8)) (chosen : Fin 8) :
    Finset (Fin 8) :=
  available.filter (fun vertex => ¬ (chosen = vertex ∨ parkingGraph.Adj chosen vertex))

private def parkingSeq : Nat → Finset (Fin 8) → ℚ :=
  Nat.rec (motive := fun _ => Finset (Fin 8) → ℚ)
    (fun available => if available = ∅ then 1 else 0)
    (fun _ previous available =>
      if available = ∅ then 1
      else (available.sum fun chosen => previous (parkingAfter available chosen)) /
        (available.card : ℚ))

private def parkingJammedPred (occupied : Finset (Fin 8)) : Prop :=
  (∀ u ∈ occupied, ∀ v ∈ occupied, ¬ parkingGraph.Adj u v) ∧
    (∀ w : Fin 8, ∃ v ∈ occupied, v = w ∨ parkingGraph.Adj v w)

private instance : DecidablePred parkingJammedPred := fun _ => inferInstanceAs (Decidable (_ ∧ _))

-- Adapted from TrureTuring ParkingConjecture52.jammed_iff at revision
-- 7447abd4ba80f308e5e2a094f46a3fb312da21ce (Apache-2.0).
private theorem parkingJammed_iff (occupied : Finset (Fin 8)) :
    Maximal parkingGraph.IsIndepSet (occupied : Set (Fin 8)) ↔
      parkingJammedPred occupied := by
  rw [Set.maximal_iff_forall_insert (fun {a b} h hb => h.mono hb)]
  constructor
  · rintro ⟨hi, extend⟩
    refine ⟨fun u hu v hv ha => hi hu hv ha.ne ha, fun w => ?_⟩
    by_cases hw : w ∈ occupied
    · exact ⟨w, hw, Or.inl rfl⟩
    · by_contra! hmiss
      apply extend w hw
      rw [← SimpleGraph.isClique_compl, SimpleGraph.isClique_insert_of_notMem hw]
      refine ⟨(SimpleGraph.isClique_compl parkingGraph).2 hi, fun u hu => ?_⟩
      exact ⟨fun eq => hw (eq.symm ▸ hu), fun ha => (hmiss u hu).2 ha.symm⟩
  · rintro ⟨hi, hd⟩
    refine ⟨fun {_} hu {_} hv _ => hi _ hu _ hv, fun w hw ht => ?_⟩
    obtain ⟨u, hu, he | ha⟩ := hd w
    · exact hw (he ▸ hu)
    · exact ht (Set.mem_insert_of_mem _ hu) (Set.mem_insert _ _) ha.ne ha

private def parkingJammed : Finset (Finset (Fin 8)) :=
  (Finset.univ : Finset (Fin 8)).powerset.filter parkingJammedPred

private noncomputable def parkingJammedTarget : Finset (Finset (Fin 8)) := by
  classical
  exact (Finset.univ : Finset (Fin 8)).powerset.filter
    (fun occupied => Maximal parkingGraph.IsIndepSet (occupied : Set (Fin 8)))

private theorem parkingJammed_eq : parkingJammed = parkingJammedTarget := by
  classical
  ext occupied
  simp only [parkingJammed, parkingJammedTarget, Finset.mem_filter, Finset.mem_powerset]
  exact and_congr_right fun _ => (parkingJammed_iff occupied).symm

private def parkingStatic (k : Nat) : ℚ :=
  ((parkingJammed.filter fun occupied => occupied.card ≤ k).card : ℚ) /
    (parkingJammed.card : ℚ)

private noncomputable def parkingStaticTarget (k : Nat) : ℚ :=
  ((parkingJammedTarget.filter fun occupied => occupied.card ≤ k).card : ℚ) /
    (parkingJammedTarget.card : ℚ)

private theorem parkingStaticTarget_eq (k : Nat) :
    parkingStaticTarget k = parkingStatic k := by
  simp only [parkingStaticTarget, parkingStatic, ← parkingJammed_eq]

private theorem parkingSeqTwo : parkingSeq 2 Finset.univ = 3 / 20 := by
  decide +kernel

private theorem parkingSeqThree : parkingSeq 3 Finset.univ = 5 / 12 := by
  decide +kernel

private theorem parkingStaticTwo : parkingStatic 2 = 1 / 9 := by
  decide +kernel

private theorem parkingStaticThree : parkingStatic 3 = 5 / 9 := by
  decide +kernel

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hG := h (V := Fin 8) parkingGraph
  change (∀ k : Nat, parkingSeq k Finset.univ ≤ parkingStaticTarget k) ∨
    (∀ k : Nat, parkingStaticTarget k ≤ parkingSeq k Finset.univ) at hG
  simp only [parkingStaticTarget_eq] at hG
  rcases hG with hG | hG
  · have hk := hG 2
    rw [parkingSeqTwo, parkingStaticTwo] at hk
    norm_num at hk
  · have hk := hG 3
    rw [parkingSeqThree, parkingStaticThree] at hk
    norm_num at hk
