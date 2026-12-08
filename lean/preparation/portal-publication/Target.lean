import Mathlib.Computability.Partrec

/-!
Ambrož, Kadlec, Masáková and Pelantová, arXiv:1812.00711v2,
§7(i), with the conjugacy of Definition 6.
-/

/-- The images of the generators of the free monoid on `Fin n`. -/
def PalindromicPower.Morphism (n : ℕ) := Fin n → List (Fin n)

/-- Iteration of the morphism on words, extending the letter map by concatenation. -/
def PalindromicPower.iterate {n : ℕ} (φ : PalindromicPower.Morphism n) :
    ℕ → List (Fin n) → List (Fin n)
  | 0, word => word
  | k + 1, word => (PalindromicPower.iterate φ k word).flatMap φ

/-- A common word and a common orientation witness conjugacy for every letter. -/
def PalindromicPower.Conjugate {n : ℕ} (φ ψ : PalindromicPower.Morphism n) : Prop :=
  ∃ w : List (Fin n),
    (∀ a, φ a ++ w = w ++ ψ a) ∨ (∀ a, w ++ φ a = ψ a ++ w)

def PalindromicPower.HasPalindromicPower {n : ℕ} (φ : PalindromicPower.Morphism n) : Prop :=
  ∃ k : ℕ, 0 < k ∧
    ∃ ψ : PalindromicPower.Morphism n,
      (∀ a, (ψ a).reverse = ψ a) ∧
        PalindromicPower.Conjugate (fun a => PalindromicPower.iterate φ k [a]) ψ

/-- The ordered table of letter images, with letters represented by their natural indices. -/
def PalindromicPower.imageTable {n : ℕ} (φ : PalindromicPower.Morphism n) : List (List ℕ) :=
  List.ofFn fun a => (φ a).map Fin.val

/-- An effective characterization by a single computable rule on finite image tables. -/
def wishpool_target_prop : Prop :=
  ∃ classify : List (List ℕ) → Bool,
    Computable classify ∧
      ∀ (n : ℕ) (φ : PalindromicPower.Morphism n),
        classify (PalindromicPower.imageTable φ) = true ↔
          PalindromicPower.HasPalindromicPower φ
