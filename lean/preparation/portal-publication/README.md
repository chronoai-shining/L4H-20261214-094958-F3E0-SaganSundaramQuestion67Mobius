# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sagan and Sundaram’s Question 6.7 on the Möbius function of remainder-restricted ordered partitions

## Original statement

    What is the Möbius function of this poset? Prove the following exact formula for every interval. Define
    $$
    q=\frac{d}{\gcd(d,r)},\qquad F_q(m)=(-1)^m\frac{\binom{qm}{m}}{(q-1)m+1}.
    $$
    For genuine partitions $\pi\le\omega=(B_1,\ldots,B_\ell)$, let $t_j$ be the number of blocks of $\pi$ contained in $B_j$. Then $t_j\equiv1\pmod q$ and
    $$
    \mu(\pi,\omega)=\prod_{j=1}^{\ell}F_q\!\left(\frac{t_j-1}{q}\right).
    $$
    For every positive $s\equiv r\pmod d$, define
    $$
    T_{d,r}(s)=
    \sum_{\substack{k\ge1,\ a_1+\cdots+a_k=s\\a_i\ge1,\ a_i\equiv r\pmod d}}
    \frac{s!}{a_1!\cdots a_k!}\,
    F_q\!\left(\frac{k-1}{q}\right).
    $$
    where the sum is over ordered lists of sizes and $k\equiv1\pmod q$ for each summand. For a genuine upper endpoint $\omega=(B_1,\ldots,B_\ell)$ we have
    $$
    \mu(\hat0,\omega)=-\prod_{j=1}^{\ell}T_{d,r}(|B_j|).
    $$
    Also $\mu(\hat0,\hat0)=1$. Extend by zero on pairs $x\nleq y$. In particular, when the one-block top exists, $\mu(\hat0,([n]))=-T_{d,r}(n)$.

## Source or original work

    Bruce E. Sagan and Sheila Sundaram, Ordered set partition posets, arXiv:2506.23355v3. Section 6, Question 6.7, first sentence on printed and PDF page 41. The preceding paragraph on page 40 specifies the modulus and adjoined bottom.

## Definitions and assumptions

    Take integers $n\ge 0$ and $1<r<d$. A genuine element is a sequence of nonempty, pairwise disjoint blocks with union $[n]=\{1,\ldots,n\}$ and each block size congruent to $r$ modulo $d$. Refinement means grouping consecutive blocks in order. This is the order induced from all ordered set partitions. Adjoin a fresh bottom $\hat0$ below every genuine element. For $n=0$ the poset consists of $\hat0$ alone. A one-block element exists when $n>0$ and $n\equiv r\pmod d$.

## Source attribution

Authors: Bruce E. Sagan, Sheila Sundaram

Location: Section 6, top of printed and PDF page 41, first sentence of Question 6.7. Read with the paragraph after Question 6.6 on the preceding page.

Sagan and Sundaram posed the question and computed the one-block upper intervals and bottom-to-top values for remainder one in Section 6. The finite product and multinomial sum above give the exact values for the residue range asked about in Question 6.7.

Previous manuscript commit: `853dc94ef067d19811379fc0a35a5241aa21023f`

## 中文题面

求该偏序的 Möbius 函数。证明以下公式给出所有区间上的精确值。记
$$
q=\frac{d}{\gcd(d,r)},\qquad F_q(m)=(-1)^m\frac{\binom{qm}{m}}{(q-1)m+1}.
$$
对真实分拆 $\pi\le\omega=(B_1,\ldots,B_\ell)$，设 $t_j$ 是 $B_j$ 内所含的 $\pi$ 的块数。则 $t_j\equiv1\pmod q$，且
$$
\mu(\pi,\omega)=\prod_{j=1}^{\ell}F_q\!\left(\frac{t_j-1}{q}\right).
$$
对每个满足 $s\equiv r\pmod d$ 的正整数 $s$，记
$$
T_{d,r}(s)=
\sum_{\substack{k\ge1,\ a_1+\cdots+a_k=s\\a_i\ge1,\ a_i\equiv r\pmod d}}
\frac{s!}{a_1!\cdots a_k!}\,
F_q\!\left(\frac{k-1}{q}\right).
$$
其中求和遍历有序的块大小列表，每项均有 $k\equiv1\pmod q$。对真实上端 $\omega=(B_1,\ldots,B_\ell)$，有
$$
\mu(\hat0,\omega)=-\prod_{j=1}^{\ell}T_{d,r}(|B_j|).
$$
另有 $\mu(\hat0,\hat0)=1$，且在 $x\nleq y$ 时约定 $\mu(x,y)=0$。特别地，若存在单块顶，则 $\mu(\hat0,([n]))=-T_{d,r}(n)$。
