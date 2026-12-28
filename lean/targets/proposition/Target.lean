import Mathlib.Analysis.Matrix.Order
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fin.VecNotation

open scoped ComplexOrder

def lalWeight : Fin 6 → ℤ := ![1, 1, 2, 2, 2, 2]

def lalBasis0 : Fin 6 → Fin 6 → ℤ :=
  ![![0,0,0,0,0,1],
    ![0,0,0,0,1,0],
    ![0,0,0,1,0,0],
    ![0,0,1,0,0,0],
    ![1,-1,0,0,0,0],
    ![1,1,0,0,0,0]]

def lalBasis1 : Fin 6 → Fin 6 → ℤ :=
  ![![1,-1,0,0,0,0],
    ![1,1,0,0,0,0],
    ![0,0,1,-1,-1,1],
    ![0,0,1,-1,1,-1],
    ![0,0,1,1,-1,-1],
    ![0,0,1,1,1,1]]

def lalBasis2 : Fin 6 → Fin 6 → ℤ :=
  ![![0,0,1,-1,-1,-1],
    ![0,0,1,-1,1,1],
    ![1,-1,0,0,-1,1],
    ![1,-1,0,0,1,-1],
    ![1,1,-1,-1,0,0],
    ![1,1,1,1,0,0]]

def lalBasis3 : Fin 6 → Fin 6 → ℤ :=
  ![![0,0,1,1,-1,1],
    ![0,0,1,1,1,-1],
    ![1,-1,-1,1,0,0],
    ![1,-1,1,-1,0,0],
    ![1,1,0,0,-1,-1],
    ![1,1,0,0,1,1]]

def lalBasis4 : Fin 6 → Fin 6 → ℤ :=
  ![![0,0,0,0,1,-1],
    ![0,0,0,0,1,1],
    ![0,0,1,-1,0,0],
    ![0,0,1,1,0,0],
    ![1,-1,0,0,0,0],
    ![1,1,0,0,0,0]]

def lalBasis5 : Fin 6 → Fin 6 → ℤ :=
  ![![0,0,0,1,-1,0],
    ![0,0,0,1,1,0],
    ![1,-1,-1,0,0,1],
    ![1,-1,1,0,0,-1],
    ![1,1,-1,0,0,-1],
    ![1,1,1,0,0,1]]

def lalBasis6 : Fin 6 → Fin 6 → ℤ :=
  ![![0,0,0,1,0,1],
    ![0,0,1,0,1,0],
    ![1,-1,-1,0,1,0],
    ![1,-1,1,0,-1,0],
    ![1,1,0,-1,0,1],
    ![1,1,0,1,0,-1]]

def lalAlice : Fin 4 → Fin 6 → Fin 6 → ℤ :=
  ![lalBasis0, lalBasis1, lalBasis2, lalBasis3]

def lalBob : Fin 3 → Fin 6 → Fin 6 → ℤ :=
  ![lalBasis4, lalBasis5, lalBasis6]

def lalLoses (x : Fin 4) (y : Fin 3) (a b : Fin 6) : Prop :=
  (∑ i : Fin 6, lalAlice x a i * lalWeight i * lalBob y b i) = 0

def lalUnit {m n : ℕ} (ψ : Fin m → Fin n → ℂ) : Prop :=
  (∑ i, ∑ j, Complex.normSq (ψ i j)) = 1

def lalPOVM {m : ℕ} (E : Fin 6 → Matrix (Fin m) (Fin m) ℂ) : Prop :=
  (∀ a, (E a).PosSemidef) ∧ (∑ a, E a) = 1

def lalPerfect {m n : ℕ} (ψ : Fin m → Fin n → ℂ) : Prop :=
  ∃ (A : Fin 4 → Fin 6 → Matrix (Fin m) (Fin m) ℂ)
    (B : Fin 3 → Fin 6 → Matrix (Fin n) (Fin n) ℂ),
    (∀ x, lalPOVM (A x)) ∧ (∀ y, lalPOVM (B y)) ∧
    ∀ x y a b, lalLoses x y a b →
      (∑ i, ∑ j, ∑ k, ∑ l,
        star (ψ i j) * A x a i k * B y b j l * ψ k l) = 0

def lalExtract {m n : ℕ} (ψ : Fin m → Fin n → ℂ) : Prop :=
  ∃ (r s : ℕ) (η : Fin r → Fin s → ℂ)
    (U : Matrix (Fin 6 × Fin r) (Fin m) ℂ)
    (V : Matrix (Fin 6 × Fin s) (Fin n) ℂ),
    0 < r ∧ 0 < s ∧ lalUnit η ∧
    U.conjTranspose * U = 1 ∧ V.conjTranspose * V = 1 ∧
    ∀ (a b : Fin 6) (p : Fin r) (q : Fin s),
      (∑ i, ∑ j, U (a,p) i * V (b,q) j * ψ i j) =
        (if a = b then (lalWeight a : ℂ) / (Real.sqrt 18 : ℂ) else 0) * η p q

def wishpool_target_prop : Prop :=
  ∀ (m n : ℕ), 0 < m → 0 < n →
    ∀ ψ : Fin m → Fin n → ℂ, lalUnit ψ →
    (¬ ∃ (u : Fin m → ℂ) (v : Fin n → ℂ), ∀ i j, ψ i j = u i * v j) →
    lalPerfect ψ → lalExtract ψ
