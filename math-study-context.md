# Study Session Context: Square Roots Modulo m & the Chinese Remainder Theorem

> Handoff file for a Claude Project. It summarizes a previous tutoring session so a new
> chat can pick up where we left off while preparing for the quiz.

---

## 1. Who I am and how to help me

- I'm a student in a number theory / discrete math class, working through an online
  homework assignment (auto-graded boxes with "Check Work" buttons) and preparing for a quiz.
- The assignment mentions earlier work on "PS3 and Quiz 4" (proving that a prime modulus
  gives exactly two square roots for a nonzero square).
- **How I learn best:**
  - **Guide me step by step. Don't just give answers** unless I explicitly ask
    (for example when I'm short on time to submit).
  - Use small concrete examples and tables.
  - Explain *why* a step is allowed, not just what to do. I ask questions like "why can
    we divide here?" and "how does that turn positive?"
  - Check my handwritten work line by line and point out exactly where it goes wrong.
- The homework system sometimes writes `x ≡ …` where it means `x² ≡ …` (the exponent
  gets dropped in the boxes).

---

## 2. Topics covered so far (all understood)

### 2.1 Definition 1: square modulo m
Let m > 0 and n be integers. **n is a square modulo m** if some integer a satisfies
a² ≡ n (mod m).

Key points I learned:
- n does **not** have to be 2 (that was just the example), and it does **not** have to be a
  perfect square. 2 is not a perfect square, but 3² = 9 ≡ 2 (mod 7).
- Every perfect square is a square mod every m.
- Being a square mod m depends only on n's remainder mod m. So there are infinitely many
  such n, but only finitely many remainder classes, and the pattern repeats every m.
- **Method:** square a = 0, 1, …, m−1 and reduce mod m. The results are the squares;
  remainders that never appear are the non-squares.
- **Mirror trick:** a and m − a always have the same square mod m, so you only need to
  square up to about m/2.

Squares mod 7: {0, 1, 2, 4}; non-squares: {3, 5, 6}
Squares mod 11 (I worked this out correctly myself): {0, 1, 3, 4, 5, 9}; non-squares {2, 6, 7, 8, 10}

### 2.2 Definition 2: square root of n modulo m
If n is a square mod m, then **a is a square root of n mod m** when a² ≡ n (mod m).

- Same table as Definition 1, read **backwards**: find n in the results column and read
  off the values of a.
- "Up to modular congruence": 10 is also a square root of 2 mod 7, but 10 ≡ 3, so it's
  not a new answer.
- Square roots usually come in mirror pairs (a, m − a). For example, the square roots
  of 2 mod 7 are 3 and 4.
- **Composite moduli can have more than 2 roots.** Mod 8, the number 1 has four square
  roots: 1, 3, 5, 7.

### 2.3 Homework question: square roots of 1 mod 10
- Brute force gives **2** roots (1 and 9). Squares mod 10: 0,1,4,9,6,5,6,9,4,1.
- The homework system accepted **4** as correct. We concluded the **answer key is wrong**
  (4 would be right for mod 8, 12, 15 or 20). I kept 4 for the points, but the correct
  math answer is 2. I might mention it to the teacher.
- CRT view: 10 = 2·5, with 1 root mod 2 and 2 roots mod 5, giving 1 × 2 = 2 roots mod 10.

---

## 3. Practice 2: square roots of 25 modulo 667 (= 23 · 29), COMPLETED

Goal: solve x² ≡ 25 (mod 667) with the Chinese Remainder Theorem.

### Step 1: split the modulus and reduce n
x² ≡ 25 (mod 667) ⟺ x² ≡ 25 (mod 23) **and** x² ≡ 25 (mod 29)
(because 667 = 23·29 divides a number exactly when both 23 and 29 divide it)
- 25 mod 23 = **2**, so x² ≡ 2 (mod 23)
- 25 mod 29 = **25**, so x² ≡ 25 (mod 29)

### Step 2: square roots mod each prime
- x² ≡ 2 (mod 23): **5, 18** (5² = 25 ≡ 2; mirror 23 − 5 = 18)
- x² ≡ 25 (mod 29): **5, 24** (mirror 29 − 5 = 24)
- My first attempt entered 25 and 54. That was the mistake of entering the *square* instead
  of the *root*, and of giving only one answer instead of two separated by a comma.
- Verified with tables (squares of 0–11 mod 23 and 0–14 mod 29).

### Step 3: combine with CRT (4 systems)
| System | Answer (mod 667) | How |
|---|---|---|
| x≡5 (23), x≡5 (29) | **5** | same remainder in both, so x = 5 |
| x≡5 (23), x≡24 (29) | **488** | solved for k (see below) |
| x≡18 (23), x≡5 (29) | **179** | solved it myself: k = 7; also 667 − 488 |
| x≡18 (23), x≡24 (29) | **662** | both ≡ −5, so −5 + 667 |

**Square roots of 25 mod 667: 5, 179, 488, 662** (mirror pairs 5 & 662, 179 & 488).

My first attempt multiplied the remainders (25, 120, 90, 432). **CRT does not multiply.**
x must leave the given remainder under *both* divisions.

---

## 4. CRT technique I learned (the main skill for the quiz)

**Solve x ≡ r (mod p), x ≡ s (mod q):**
1. Write x = r + p·k.
2. Substitute: r + p·k ≡ s (mod q), so p·k ≡ s − r (mod q).
3. **Shrink the coefficient:** replace p with p − q if that's smaller (23 ≡ −6 mod 29),
   multiply by −1 to make it positive, and divide out common factors when allowed.
4. Solve a·k ≡ b (mod q) using either:
   - the **"add the modulus until it divides" trick**: list b, b+q, b+2q, … until one is
     divisible by a, then divide (ordinary division), or
   - the **inverse**: find a⁻¹ (with a·a⁻¹ ≡ 1) by listing 1, 1+q, 1+2q, … until one is
     divisible by a, then compute k ≡ b·a⁻¹.
5. x = r + p·k. **Always check** by dividing x by p and by q.

Worked example (system 2):
5 + 23k ≡ 24 → 23k ≡ 19 → −6k ≡ −10 → 6k ≡ 10 → 3k ≡ 5 (mod 29)
3⁻¹ ≡ 10 (since 30 ≡ 1) → k ≡ 50 ≡ 21 → x = 5 + 23·21 = **488**

Worked example (system 3, done by me):
18 + 23k ≡ 5 → 23k ≡ −13 ≡ 16 → … → **k = 7** → x = 18 + 161 = **179**

Small warm-up example: x ≡ 2 (mod 3), x ≡ 3 (mod 5) gives x = 8 (mod 15).

**Rules about operations in congruences:**
- Multiplying both sides by any number (including −1) is always OK.
- **Dividing** both sides by d is OK **only if gcd(d, m) = 1**.
  Counterexample: 2·1 ≡ 2·6 (mod 10), but 1 ≢ 6.
- "63 ÷ 3 = 21" in the trick is ordinary division, so it is always safe.
- An inverse exists exactly when gcd(a, m) = 1. Find the inverse explicitly when the same
  coefficient is reused (both mixed systems here use 23⁻¹ ≡ 24 mod 29) or the numbers are
  large. The general tool is the **Extended Euclidean Algorithm** (not covered yet).

**Shortcuts:**
- Same remainder in both congruences (and smaller than both moduli): x = that remainder.
- Both remainders ≡ −r: x = m − r.
- Once you have one mixed solution, the other mixed one is m minus it.
- Number of square roots mod p·q = (roots mod p) × (roots mod q), usually 2 × 2 = 4.

---

## 5. My recurring mistakes (watch for these)
1. Entering the **square** (n) instead of the **root** (x).
2. Giving one answer when the question expects a comma-separated pair.
3. **Multiplying** remainders instead of solving the CRT system.
4. Making two lists of candidates but missing the number that appears in both.
5. Leaving old wrong answers in the boxes after fixing the work.
6. Being unsure when dividing in a congruence is allowed. Check gcd with the modulus.

---

## 6. Where we are / next steps for the quiz
- ✅ Squares mod m, square roots mod m, brute-force tables, mirror trick
- ✅ Splitting a composite modulus with CRT
- ✅ Solving 2-congruence CRT systems by substitution, coefficient shrinking, the
  "add the modulus" trick and modular inverses
- ✅ Practice 2 (square roots of 25 mod 667) finished
- ⏭️ **Suggested next:**
  - Extended Euclidean Algorithm for finding inverses with large numbers
  - Practice on a new full problem *on my own*, e.g. square roots of n mod p·q where n is
    **not** a perfect square, so the Step 2 shortcut doesn't work
  - Why a prime modulus gives exactly 2 roots (the PS3/Quiz 4 result) and why composites
    can give 4 or more
  - Timed quiz-style practice: guide me with hints first, and check my work
