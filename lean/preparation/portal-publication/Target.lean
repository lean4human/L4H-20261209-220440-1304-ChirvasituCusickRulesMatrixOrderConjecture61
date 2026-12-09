import Mathlib

open Matrix

/-- The two blocks used in Eq. (6-3). -/
def ChirvasituCusick61.H0 : Matrix (Fin 2) (Fin 2) ℤ := !![1, 1; 1, -1]

def ChirvasituCusick61.H1 : Matrix (Fin 2) (Fin 2) ℤ := !![1, 1; -1, 1]

/-- Append k zero columns after every column. -/
def ChirvasituCusick61.pad {r c : ℕ} (k : ℕ) (M : Matrix (Fin r) (Fin c) ℤ) :
    Matrix (Fin r) (Fin (c * (k + 1))) ℤ :=
  fun a b => if h : b.val % (k + 1) = 0 then M a ⟨b.val / (k + 1), by
    exact Nat.div_lt_of_lt_mul (by simp [Nat.mul_comm])⟩ else 0

/-- Rotate each row k places to the right. -/
def ChirvasituCusick61.rot {r n : ℕ} [NeZero n] (k : ℕ) (M : Matrix (Fin r) (Fin n) ℤ) :
    Matrix (Fin r) (Fin n) ℤ :=
  fun a b => M a ⟨(b.val + n - k % n) % n, Nat.mod_lt _ (Nat.pos_of_neZero n)⟩

/-- Alternate H0 and H1 in groups of 2^(j-1) blocks, starting with H0. -/
def ChirvasituCusick61.blockH (j k : ℕ) : Matrix (Fin 2) (Fin 2) ℤ :=
  if (k / 2 ^ (j - 1)) % 2 = 0 then ChirvasituCusick61.H0 else ChirvasituCusick61.H1

/-- Stack the blocks of Eq. (6-3) in increasing order of the rotation index. -/
def ChirvasituCusick61.R (i j : ℕ) : Matrix (Fin (2 ^ (i - 1) * 2)) (Fin (2 * 2 ^ (i - 1))) ℤ :=
  fun a b =>
    let p := finProdFinEquiv.symm a
    ChirvasituCusick61.rot p.1.val
      (ChirvasituCusick61.pad (2 ^ (i - 1) - 1) (ChirvasituCusick61.blockH j p.1.val)) p.2
      (Fin.cast (by rw [Nat.sub_add_cancel (Nat.one_le_two_pow)]) b)

/-- Interpret the integer rules matrix as a real square matrix. -/
noncomputable def ChirvasituCusick61.Rsq (i j : ℕ) :
    Matrix (Fin (2 * 2 ^ (i - 1))) (Fin (2 * 2 ^ (i - 1))) ℝ :=
  (ChirvasituCusick61.R i j).submatrix (Fin.cast (Nat.mul_comm _ _)) id |>.map (Int.cast : ℤ → ℝ)

/-- Chirvasitu–Cusick Conjecture 6.1, including both the spectrum and order assertions. -/
def wishpool_target_prop : Prop :=
  ∀ i j : ℕ, 1 ≤ j → j < i →
    (∀ μ ∈ spectrum ℂ ((ChirvasituCusick61.Rsq i j).map (Complex.ofReal)),
      ∃ n : ℕ, 0 < n ∧ (μ / (Real.sqrt 2 : ℂ)) ^ n = 1) ∧
    orderOf ((Real.sqrt 2)⁻¹ • ChirvasituCusick61.Rsq i j) = 2 * Nat.lcm 4 (Nat.lcm (i - j) (i + j))
