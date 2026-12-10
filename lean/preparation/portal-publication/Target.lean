import Mathlib

/-- A placed rectangle, with real coordinates and natural-number side lengths. -/
structure RectanglePartitionError.Placement where
  x : ℝ
  y : ℝ
  width : ℕ
  height : ℕ

/-- Half-open rectangles allow a boundary shared by adjacent pieces. -/
def RectanglePartitionError.rectangle (x y : ℝ) (width height : ℕ) :
    Set (ℝ × ℝ) :=
  {z | x ≤ z.1 ∧ z.1 < x + (width : ℝ) ∧
       y ≤ z.2 ∧ z.2 < y + (height : ℝ)}

def RectanglePartitionError.region (tile : RectanglePartitionError.Placement) :
    Set (ℝ × ℝ) :=
  RectanglePartitionError.rectangle tile.x tile.y tile.width tile.height

/-- Sorting the two side lengths identifies the two orientations. -/
def RectanglePartitionError.pieceType (tile : RectanglePartitionError.Placement) :
    ℕ × ℕ :=
  (min tile.width tile.height, max tile.width tile.height)

/-- The relaxed model counts sorted types by total area and bounds only the shorter side. -/
def RectanglePartitionError.isRelaxed (m area : ℕ) (pieces : Multiset (ℕ × ℕ)) :
    Prop :=
  (∀ piece ∈ pieces, 1 ≤ piece.1 ∧ piece.1 ≤ m ∧ piece.1 ≤ piece.2) ∧
    (pieces.map (fun piece => piece.1 * piece.2)).sum = area

/-- Tileability is a property of the multiset. The placements are only witnesses. -/
def RectanglePartitionError.tiles (m n : ℕ) (pieces : Multiset (ℕ × ℕ)) :
    Prop :=
  ∃ placed : List RectanglePartitionError.Placement,
    (∀ tile ∈ placed, 0 < tile.width ∧ 0 < tile.height) ∧
    (↑(placed.map RectanglePartitionError.pieceType) : Multiset (ℕ × ℕ)) = pieces ∧
    placed.Pairwise (fun tile other =>
      Disjoint (RectanglePartitionError.region tile) (RectanglePartitionError.region other)) ∧
    ∀ z : ℝ × ℝ,
      z ∈ RectanglePartitionError.rectangle 0 0 m n ↔
        ∃ tile ∈ placed, z ∈ RectanglePartitionError.region tile

noncomputable def RectanglePartitionError.relaxedCount (m area : ℕ) : ℕ :=
  Nat.card {pieces : Multiset (ℕ × ℕ) // RectanglePartitionError.isRelaxed m area pieces}

noncomputable def RectanglePartitionError.tilingCount (m n : ℕ) : ℕ :=
  Nat.card {pieces : Multiset (ℕ × ℕ) //
    RectanglePartitionError.isRelaxed m (m * n) pieces ∧
      RectanglePartitionError.tiles m n pieces}

/-- The registered fixed-width rate bound for the packing ratio. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 1 ≤ m →
    ∃ (C : ℝ) (N : ℕ), 0 < C ∧ m ≤ N ∧
      ∀ n : ℕ, N ≤ n →
        let defect : ℝ := 1 - (RectanglePartitionError.tilingCount m n : ℝ) /
          (RectanglePartitionError.relaxedCount m (m * n) : ℝ)
        0 ≤ defect ∧ defect ≤ C * Real.log (2 * (n : ℝ)) / Real.sqrt (n : ℝ)
