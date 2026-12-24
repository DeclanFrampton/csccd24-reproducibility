import Std

/-!
# Explicit tight circular single-change covering design CSCCD(24,5,69)

All verification is performed by Lean's kernel through ordinary `decide`.
The mathematical statement uses lists of blocks and permutations of pair events.
-/
namespace CSCCD24

abbrev Block := List Nat
abbrev Pair := Nat × Nat

def witness : List Block := [
  [6, 7, 8, 9, 18],
  [6, 8, 9, 16, 18],
  [6, 8, 16, 18, 21],
  [4, 6, 8, 18, 21],
  [6, 8, 17, 18, 21],
  [5, 6, 8, 18, 21],
  [6, 8, 18, 20, 21],
  [6, 8, 11, 18, 21],
  [6, 8, 14, 18, 21],
  [6, 8, 18, 21, 23],
  [2, 6, 8, 18, 21],
  [2, 3, 6, 8, 21],
  [3, 6, 8, 15, 21],
  [1, 3, 6, 15, 21],
  [1, 3, 6, 12, 15],
  [1, 3, 12, 15, 18],
  [1, 3, 12, 15, 20],
  [1, 3, 7, 15, 20],
  [1, 3, 15, 19, 20],
  [1, 3, 15, 17, 20],
  [3, 5, 15, 17, 20],
  [3, 15, 16, 17, 20],
  [3, 14, 15, 16, 17],
  [2, 14, 15, 16, 17],
  [0, 2, 14, 16, 17],
  [0, 2, 5, 14, 16],
  [2, 5, 12, 14, 16],
  [1, 2, 5, 14, 16],
  [2, 5, 13, 14, 16],
  [2, 4, 5, 14, 16],
  [2, 5, 14, 16, 19],
  [2, 5, 14, 16, 22],
  [2, 5, 7, 14, 16],
  [2, 5, 10, 14, 16],
  [5, 10, 11, 14, 16],
  [5, 11, 14, 16, 23],
  [5, 9, 11, 14, 23],
  [9, 11, 14, 20, 23],
  [2, 9, 11, 20, 23],
  [4, 9, 11, 20, 23],
  [4, 9, 11, 15, 23],
  [3, 4, 9, 11, 23],
  [1, 4, 9, 11, 23],
  [1, 4, 11, 13, 23],
  [0, 1, 4, 11, 23],
  [0, 1, 11, 22, 23],
  [0, 1, 10, 22, 23],
  [0, 1, 8, 10, 22],
  [0, 8, 10, 13, 22],
  [0, 10, 13, 20, 22],
  [0, 9, 10, 13, 22],
  [0, 10, 13, 21, 22],
  [0, 10, 12, 13, 22],
  [0, 3, 10, 13, 22],
  [0, 6, 10, 13, 22],
  [0, 10, 13, 15, 22],
  [0, 10, 13, 18, 22],
  [0, 13, 18, 19, 22],
  [0, 7, 13, 19, 22],
  [7, 13, 17, 19, 22],
  [4, 7, 17, 19, 22],
  [4, 7, 10, 17, 19],
  [4, 7, 12, 17, 19],
  [7, 12, 17, 19, 23],
  [7, 11, 12, 17, 19],
  [7, 9, 12, 17, 19],
  [7, 9, 12, 19, 21],
  [7, 8, 9, 12, 19],
  [6, 7, 8, 9, 19]
]

def transitions (bs : List Block) : List (Block × Block) :=
  bs.zip (bs.drop 1 ++ bs.take 1)

def retained (a b : Block) : Block := b.filter (fun x => a.contains x)
def entrants (a b : Block) : Block := b.filter (fun x => !a.contains x)

def pairEvents (bs : List Block) : List Pair :=
  (transitions bs).flatMap fun (a,b) =>
    (entrants a b).flatMap fun x =>
      (retained a b).map fun y => (min x y, max x y)

def allPairs : List Pair :=
  (List.range 24).flatMap fun x =>
    ((List.range 24).filter fun y => x < y).map fun y => (x,y)

def eventsLiteral : List Pair := [
  (6,16), (8,16), (9,16), (16,18), (6,21), (8,21), (16,21), (18,21),
  (4,6), (4,8), (4,18), (4,21), (6,17), (8,17), (17,18), (17,21),
  (5,6), (5,8), (5,18), (5,21), (6,20), (8,20), (18,20), (20,21),
  (6,11), (8,11), (11,18), (11,21), (6,14), (8,14), (14,18), (14,21),
  (6,23), (8,23), (18,23), (21,23), (2,6), (2,8), (2,18), (2,21),
  (2,3), (3,6), (3,8), (3,21), (3,15), (6,15), (8,15), (15,21),
  (1,3), (1,6), (1,15), (1,21), (1,12), (3,12), (6,12), (12,15),
  (1,18), (3,18), (12,18), (15,18), (1,20), (3,20), (12,20), (15,20),
  (1,7), (3,7), (7,15), (7,20), (1,19), (3,19), (15,19), (19,20),
  (1,17), (3,17), (15,17), (17,20), (3,5), (5,15), (5,17), (5,20),
  (3,16), (15,16), (16,17), (16,20), (3,14), (14,15), (14,16), (14,17),
  (2,14), (2,15), (2,16), (2,17), (0,2), (0,14), (0,16), (0,17),
  (0,5), (2,5), (5,14), (5,16), (2,12), (5,12), (12,14), (12,16),
  (1,2), (1,5), (1,14), (1,16), (2,13), (5,13), (13,14), (13,16),
  (2,4), (4,5), (4,14), (4,16), (2,19), (5,19), (14,19), (16,19),
  (2,22), (5,22), (14,22), (16,22), (2,7), (5,7), (7,14), (7,16),
  (2,10), (5,10), (10,14), (10,16), (5,11), (10,11), (11,14), (11,16),
  (5,23), (11,23), (14,23), (16,23), (5,9), (9,11), (9,14), (9,23),
  (9,20), (11,20), (14,20), (20,23), (2,9), (2,11), (2,20), (2,23),
  (4,9), (4,11), (4,20), (4,23), (4,15), (9,15), (11,15), (15,23),
  (3,4), (3,9), (3,11), (3,23), (1,4), (1,9), (1,11), (1,23),
  (1,13), (4,13), (11,13), (13,23), (0,1), (0,4), (0,11), (0,23),
  (0,22), (1,22), (11,22), (22,23), (0,10), (1,10), (10,22), (10,23),
  (0,8), (1,8), (8,10), (8,22), (0,13), (8,13), (10,13), (13,22),
  (0,20), (10,20), (13,20), (20,22), (0,9), (9,10), (9,13), (9,22),
  (0,21), (10,21), (13,21), (21,22), (0,12), (10,12), (12,13), (12,22),
  (0,3), (3,10), (3,13), (3,22), (0,6), (6,10), (6,13), (6,22),
  (0,15), (10,15), (13,15), (15,22), (0,18), (10,18), (13,18), (18,22),
  (0,19), (13,19), (18,19), (19,22), (0,7), (7,13), (7,19), (7,22),
  (7,17), (13,17), (17,19), (17,22), (4,7), (4,17), (4,19), (4,22),
  (4,10), (7,10), (10,17), (10,19), (4,12), (7,12), (12,17), (12,19),
  (7,23), (12,23), (17,23), (19,23), (7,11), (11,12), (11,17), (11,19),
  (7,9), (9,12), (9,17), (9,19), (7,21), (9,21), (12,21), (19,21),
  (7,8), (8,9), (8,12), (8,19), (6,7), (6,8), (6,9), (6,19),
  (6,18), (7,18), (8,18), (9,18)
]
def pairsLiteral : List Pair := [
  (0,1), (0,2), (0,3), (0,4), (0,5), (0,6), (0,7), (0,8),
  (0,9), (0,10), (0,11), (0,12), (0,13), (0,14), (0,15), (0,16),
  (0,17), (0,18), (0,19), (0,20), (0,21), (0,22), (0,23), (1,2),
  (1,3), (1,4), (1,5), (1,6), (1,7), (1,8), (1,9), (1,10),
  (1,11), (1,12), (1,13), (1,14), (1,15), (1,16), (1,17), (1,18),
  (1,19), (1,20), (1,21), (1,22), (1,23), (2,3), (2,4), (2,5),
  (2,6), (2,7), (2,8), (2,9), (2,10), (2,11), (2,12), (2,13),
  (2,14), (2,15), (2,16), (2,17), (2,18), (2,19), (2,20), (2,21),
  (2,22), (2,23), (3,4), (3,5), (3,6), (3,7), (3,8), (3,9),
  (3,10), (3,11), (3,12), (3,13), (3,14), (3,15), (3,16), (3,17),
  (3,18), (3,19), (3,20), (3,21), (3,22), (3,23), (4,5), (4,6),
  (4,7), (4,8), (4,9), (4,10), (4,11), (4,12), (4,13), (4,14),
  (4,15), (4,16), (4,17), (4,18), (4,19), (4,20), (4,21), (4,22),
  (4,23), (5,6), (5,7), (5,8), (5,9), (5,10), (5,11), (5,12),
  (5,13), (5,14), (5,15), (5,16), (5,17), (5,18), (5,19), (5,20),
  (5,21), (5,22), (5,23), (6,7), (6,8), (6,9), (6,10), (6,11),
  (6,12), (6,13), (6,14), (6,15), (6,16), (6,17), (6,18), (6,19),
  (6,20), (6,21), (6,22), (6,23), (7,8), (7,9), (7,10), (7,11),
  (7,12), (7,13), (7,14), (7,15), (7,16), (7,17), (7,18), (7,19),
  (7,20), (7,21), (7,22), (7,23), (8,9), (8,10), (8,11), (8,12),
  (8,13), (8,14), (8,15), (8,16), (8,17), (8,18), (8,19), (8,20),
  (8,21), (8,22), (8,23), (9,10), (9,11), (9,12), (9,13), (9,14),
  (9,15), (9,16), (9,17), (9,18), (9,19), (9,20), (9,21), (9,22),
  (9,23), (10,11), (10,12), (10,13), (10,14), (10,15), (10,16), (10,17),
  (10,18), (10,19), (10,20), (10,21), (10,22), (10,23), (11,12), (11,13),
  (11,14), (11,15), (11,16), (11,17), (11,18), (11,19), (11,20), (11,21),
  (11,22), (11,23), (12,13), (12,14), (12,15), (12,16), (12,17), (12,18),
  (12,19), (12,20), (12,21), (12,22), (12,23), (13,14), (13,15), (13,16),
  (13,17), (13,18), (13,19), (13,20), (13,21), (13,22), (13,23), (14,15),
  (14,16), (14,17), (14,18), (14,19), (14,20), (14,21), (14,22), (14,23),
  (15,16), (15,17), (15,18), (15,19), (15,20), (15,21), (15,22), (15,23),
  (16,17), (16,18), (16,19), (16,20), (16,21), (16,22), (16,23), (17,18),
  (17,19), (17,20), (17,21), (17,22), (17,23), (18,19), (18,20), (18,21),
  (18,22), (18,23), (19,20), (19,21), (19,22), (19,23), (20,21), (20,22),
  (20,23), (21,22), (21,23), (22,23)
]


/-- A list of 69 legal 5-element blocks, with exactly one change per
cyclic transition and exactly one introduction event for each unordered pair. -/
def IsTightCircular (bs : List Block) : Prop :=
  bs.length = 69 ∧
  (∀ b ∈ bs, b.length = 5 ∧ b.Nodup ∧ ∀ x ∈ b, x < 24) ∧
  (∀ t ∈ transitions bs,
    (retained t.1 t.2).length = 4 ∧ (entrants t.1 t.2).length = 1) ∧
  (pairEvents bs).Perm allPairs

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem blocks_length : witness.length = 69 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem blocks_valid : ∀ b ∈ witness, b.length = 5 ∧ b.Nodup ∧ ∀ x ∈ b, x < 24 := by
  have h : witness.all (fun b => decide (b.length = 5) &&
      decide b.Nodup && b.all (fun x => x < 24)) = true := by decide
  intro b hb
  have h' := List.all_eq_true.mp h b hb
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h'
  exact ⟨h'.1.1, h'.1.2, fun x hx => of_decide_eq_true (List.all_eq_true.mp h'.2 x hx)⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem transitions_valid : ∀ t ∈ transitions witness,
    (retained t.1 t.2).length = 4 ∧ (entrants t.1 t.2).length = 1 := by
  have h : (transitions witness).all (fun t =>
    decide ((retained t.1 t.2).length = 4) &&
    decide ((entrants t.1 t.2).length = 1)) = true := by decide
  intro t ht
  have h' := List.all_eq_true.mp h t ht
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h'
  exact h'

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem events_eq_literal : pairEvents witness = eventsLiteral := by rfl

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pairs_eq_literal : allPairs = pairsLiteral := by rfl

def pairKey (p : Pair) : Nat := p.1 * 24 + p.2

def radix : Nat → Nat → List Pair → List Pair
  | 0, _, xs => xs
  | n+1, lo, xs =>
    let cut := lo + 2^n
    let left := xs.filter (fun p => pairKey p < cut)
    let right := xs.filter (fun p => !(pairKey p < cut))
    radix n lo left ++ radix n cut right

theorem radix_perm (n lo : Nat) (xs : List Pair) : (radix n lo xs).Perm xs := by
  induction n generalizing lo xs with
  | zero => exact List.Perm.refl _
  | succ n ih =>
    simp only [radix]
    exact (List.Perm.append (ih _ _) (ih _ _)).trans (List.filter_append_perm _ _)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sorted_literal : radix 10 0 eventsLiteral = pairsLiteral := by rfl

theorem events_permutation_check : (pairEvents witness).Perm allPairs := by
  rw [events_eq_literal, pairs_eq_literal, ← sorted_literal]
  exact (radix_perm _ _ _).symm

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allPairs_nodup : allPairs.Nodup := by
  rw [pairs_eq_literal]
  decide

theorem allPairs_spec (x y : Nat) : (x,y) ∈ allPairs ↔ x < y ∧ y < 24 := by
  simp [allPairs, List.mem_flatMap, List.mem_map, List.mem_filter, List.mem_range]
  omega

theorem pairEvents_perm : (pairEvents witness).Perm allPairs := by
  exact events_permutation_check

theorem events_nodup : (pairEvents witness).Nodup :=
  pairEvents_perm.symm.nodup allPairs_nodup

theorem every_pair (x y : Nat) :
    (x,y) ∈ pairEvents witness ↔ x < y ∧ y < 24 :=
  pairEvents_perm.mem_iff.trans (allPairs_spec x y)

theorem witness_is_tight : IsTightCircular witness :=
  ⟨blocks_length, blocks_valid, transitions_valid, pairEvents_perm⟩

/-- The specified open existence case has a witness. -/
theorem csccd_24_5_69_exists : ∃ bs : List Block, IsTightCircular bs :=
  ⟨witness, witness_is_tight⟩

/-- Direct exact-coverage formulation: all and only the 276 unordered
pairs occur as introduction events, with no duplicate pair. -/
theorem csccd_24_5_69_exact_exists :
    ∃ bs : List Block, IsTightCircular bs ∧
      (pairEvents bs).Nodup ∧
      (∀ x y : Nat, (x,y) ∈ pairEvents bs ↔ x < y ∧ y < 24) :=
  ⟨witness, witness_is_tight, events_nodup, every_pair⟩

#print axioms blocks_valid
#print axioms transitions_valid
#print axioms events_permutation_check
#print axioms allPairs_spec
#print axioms csccd_24_5_69_exists
#print axioms csccd_24_5_69_exact_exists

end CSCCD24
