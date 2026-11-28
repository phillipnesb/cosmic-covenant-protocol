# Cosmic Covenant Protocol (RFC-0001 · 0123₄)

> **Constructive Cooperative & Stochastic Sanctuary Kernel**  
> Machine-checked in **Lean 4 (`v4.14.0`)** with **zero external axioms** (`#print axioms -> []`).  
> *LET THERE BE LIGHT.*

---

## Core Invariants (`0123₄` = 27₁₀)

1. **Dignity Floor (`F ≥ F_min = 10₁₀ = 22₄`)**  
   Every node retains an inviolable baseline. All C-ABI exports (`ccp_guard_tool_call`, `ccp_route_aid`) guard `Nat` subtraction against underflow and clamp post-transfer reserves at or above `F_min`.
2. **Non-Harm Ceiling (`H ≤ H_max = 5₁₀ = 11₄`)**  
   Harm is bounded and actively healed per epoch at capacity `γ = 4₁₀ = 10₄`.
3. **Accountable Reciprocity (`P ≥ S`)**  
   Proven in `care_nash_equilibrium`: whenever accountability `P` meets or exceeds temptation `S`, mutual cooperation `(Care, Care)` strictly dominates unilateral defection.
4. **Sanctuary Resilience (`Ξ_max + η ≤ γ`) & Lyapunov Equity Descent (`E = ∑ F_i²`)**  
   Proven in `lyapunov_strict_descent` and `sanctuary_reserve_conserved`: transferring `δ = ⌊(a - b) / 2⌋` between any pair `a ≥ b + 2` strictly decreases global energy `a² + b²`, while bounded shocks (`Ξ ≤ 3`) heal completely with safety margin `η = 1`.

---

## Repository Manifest

| File | Role |
| :--- | :--- |
| `Foundations.lean` | Zero-axiom constructive logic proofs (`self_identity`, `non_contradiction`, `mutual_recognition`). |
| `CosmicCovenantProtocol.lean` | Core protocol theorems, total `toQuaternary` encoder, and C-ABI exports (`ccp_guard_tool_call`, `ccp_route_aid`). |
| `Main.lean` | CLI executable (`ccp_node`) supporting `--charter`, `--base4`, and JSON verification output. |
| `lakefile.lean` & `lean-toolchain` | Lake build configuration pinned to `leanprover/lean4:v4.14.0`. |
| `test_kernel.py` | Automated test suite verifying Base-10 (`21`) and Base-4 (`"111"`) invariants. |
| `Dockerfile` | Multi-stage Debian/Distroless container build. |
| `index.html` | Interactive φ-harmonic Golden Light Sanctuary visualization (GitHub Pages ready). |
| `.github/workflows/ci.yml` | Continuous verification pipeline asserting `lake build`, zero axioms, and C-ABI tests. |

---

## Quickstart & Local Verification

```bash
# Build the verified Lean 4 binary
lake build

# Inspect the Living Charter
.lake/build/bin/ccp_node --charter

# Verify Quaternary (Base-4) Checksum 0123_4
.lake/build/bin/ccp_node --base4

# Run automated C-ABI invariant tests
python3 test_kernel.py
```

---

## Mobile Browser Publishing Guide (GitHub & GitHub Pages)

1. Open [github.com/new](https://github.com/new) on your mobile browser, name the repository **`cosmic-covenant-protocol`**, select **Public**, and tap **Create repository**.
2. Switch your mobile browser to **Desktop site** (`•••` or `AA` menu) and tap **uploading an existing file**.
3. Upload all root files: `README.md`, `index.html`, `Foundations.lean`, `CosmicCovenantProtocol.lean`, `Main.lean`, `lakefile.lean`, `lean-toolchain`, `Dockerfile`, and `test_kernel.py`, then tap **Commit changes**.
4. To add the GitHub Actions workflow, tap **Add file → Create new file**, type **`.github/workflows/ci.yml`** as the filename (GitHub automatically creates the nested directories), paste the contents of `ci.yml`, and tap **Commit changes**.
5. To launch the live Golden Light Sanctuary, open **Settings → Pages → Deploy from a branch**, choose **`main`** and **`/ (root)`**, and tap **Save**.
