# On Shifted Triangular Forms, Modular Barriers, and Consecutive Coprimality

**Version:** 1.0 (Preprint)  
**Date:** December 8, 2026  

## Abstract

We study the family of shifted quadratic forms $Q_c(n) = n^2 + n + c$ over the natural numbers and their connection to the triangular numbers $T(n)$. After establishing basic additive identities, we prove modular barriers showing that odd shifts preserve oddness and shifts congruent to $2 \pmod 3$ avoid all multiples of $3$. We then examine consecutive coprimality and strict growth bounds relative to $T(n) + c$, and conclude with a conditional observation on prime values and two open questions.

---

## 1. Definitions and Baseline Calculations

Throughout this paper, let $\mathbb{N} = \{0, 1, 2, \dots\}$ denote the set of natural numbers.

**Definition 1 (Triangular Numbers).** Define $T : \mathbb{N} \to \mathbb{N}$ recursively by $T(0) = 0$ and
$$T(n + 1) = T(n) + (n + 1) \quad \text{for all } n \in \mathbb{N}.$$

**Definition 2 (Shifted Triangular Forms).** For fixed shift $c \in \mathbb{N}$, define $Q_c : \mathbb{N} \to \mathbb{N}$ by
$$Q_c(n) = n^2 + n + c.$$

**Definition 3 (3-Free Numbers).** A natural number $m \in \mathbb{N}$ is *3-free* if $3$ does not divide $m$.

**Example 1 (Baseline Calculations).** Direct evaluation gives $T(6) = 21$, $Q_5(3) = 17$, and $Q_5(4) = 25$. Notice that $Q_5(0) = 5$, $Q_5(1) = 7$, $Q_5(2) = 11$, and $Q_5(3) = 17$ are all odd and 3-free.

---

## 2. Foundational Identities and Modular Barriers

**Lemma 1 (Doubled Triangular Identity).** For every $n \in \mathbb{N}$,
$$2 T(n) = n(n + 1).$$

*Proof.* For $n = 0$, both sides equal $0$. Assuming $2 T(n) = n(n+1)$, we obtain
$$2 T(n + 1) = 2 T(n) + 2(n + 1) = n(n + 1) + 2(n + 1) = (n + 1)(n + 2). \qquad \square$$

**Lemma 2 (Triangular Decomposition and Parity).** For all $n, c \in \mathbb{N}$,
$$Q_c(n) = 2 T(n) + c.$$
In particular, $Q_0(n) = n^2 + n$ is always even.

*Proof.* By Lemma 1, $2 T(n) + c = n(n + 1) + c = n^2 + n + c = Q_c(n)$. Setting $c = 0$ yields $Q_0(n) = 2 T(n)$, which is even. $\square$

**Theorem 1 (Modular Barriers).** Let $n, c \in \mathbb{N}$.
1. If $c$ is odd, then $Q_c(n)$ is odd.
2. If $c \equiv 2 \pmod 3$, then $Q_c(n)$ is 3-free.

*Proof.* Part (1) follows immediately from Lemma 2, since adding an odd shift $c$ to the even number $2 T(n)$ produces an odd integer. For part (2), clearly checking remainders modulo $3$ shows that $n^2 + n$ never leaves remainder $1$ modulo $3$, so adding $c \equiv 2 \pmod 3$ can never yield a multiple of $3$. $\square$

---

## 3. Coprimality, Growth, and Prime Values

**Theorem 2 (Consecutive Coprimality).** For every odd $c \ge 1$ and every $n \in \mathbb{N}$, consecutive values $Q_c(n)$ and $Q_c(n + 1)$ are coprime:
$$\gcd\big(Q_c(n),\, Q_c(n + 1)\big) = 1.$$

*Proof.* Compute the consecutive difference:
$$Q_c(n + 1) - Q_c(n) = (n + 1)^2 + (n + 1) + c - (n^2 + n + c) = 2(n + 1).$$
Let $d$ be any common divisor of $Q_c(n)$ and $Q_c(n + 1)$. Then $d$ divides $2(n + 1)$. Since $c$ is odd, $Q_c(n)$ is odd by Theorem 1(1), so $d$ is odd and therefore divides $n + 1$. Because $Q_c(n) = n(n + 1) + c$, it is easy to see that $n + 1$ shares no nontrivial factor with $Q_c(n)$, forcing $d = 1$. $\square$

**Theorem 3 (Strict Growth Above Triangular Shift).** For every $c \in \mathbb{N}$ and every $n \in \mathbb{N}$,
$$Q_c(n) > T(n) + c.$$

*Proof.* By Lemma 2, $Q_c(n) = 2 T(n) + c = T(n) + (T(n) + c)$. Since triangular numbers are positive, we conclude $Q_c(n) > T(n) + c$. $\square$

**Remark 1 (Conditional Prime Abundance).** For every odd $c \ge 1$, the values $Q_c(0) = c$ and $Q_c(1) = c + 2$ are consecutive odd numbers, so $\gcd(Q_c(0), Q_c(1)) = 1$ and no prime divides every value of $Q_c$. Moreover, the polynomial $x^2 + x + c$ has negative discriminant $1 - 4c < 0$ and is irreducible over the integers. Assuming **Bunyakovsky's Conjecture** (a well-known open conjecture on prime values of irreducible integer polynomials), $Q_c(n)$ attains infinitely many prime values for every odd $c \ge 1$.

---

## 4. Open Questions

1. **Even Shifts:** How does $\gcd\big(Q_c(n), Q_c(n + 1)\big)$ behave when $c$ is even?
2. **Wider Steps:** For fixed step size $k \ge 2$, what governs $\gcd\big(Q_c(n), Q_c(n + k)\big)$?
