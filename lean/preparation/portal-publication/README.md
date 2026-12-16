# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 724 on a Square-Root Lower Bound for Mutually Orthogonal Latin Squares

## Original statement

    Let \(f(n)\) denote the largest size of a set of pairwise orthogonal Latin squares of order \(n\). Do there exist a real constant \(c>0\) and a positive integer \(N\) such that for every integer \(n\ge N\),
    \[
    f(n)>c\sqrt n \,?
    \]

## Source or original work

    Paul Erdős, On the combinatorial problems which I would most like to see solved, Combinatorica 1 (1981), 25–42, DOI 10.1007/BF02579174. Section VI, p. 11 of the Rényi Institute PDF, paragraph beginning “Another challenging and interesting problem”.

## Definitions and assumptions

    A Latin square of order \(n\) is an \(n\times n\) array on \(n\) symbols in which each symbol occurs exactly once in each row and each column. Two squares of the same order are orthogonal if superimposing them gives each ordered pair of symbols exactly once. Every pair of distinct squares in the set must be orthogonal. The same \(c\) must work for all integer orders from \(N\) onward.

## Source attribution

Authors: Paul Erdős

Location: Section VI, p. 11 in the Rényi Institute PDF. The paragraph beginning “Another challenging and interesting problem”, final sentence.

Erdős records a power lower bound by Sarvadaman Chowla, Paul Erdős and Ernst G. Straus, and a stronger one by Richard M. Wilson. Thomas Beth later raised the exponent to the reciprocal of fourteen point eight. The frozen proposition expresses the square-root conjecture.

Previous manuscript commit: `d5d44786fb7b4c9cbd3e8c400f91caf32b0c6926`

## 中文题名

Erdős 第 724 题的两两正交拉丁方平方根下界猜想

## 中文题面

设 \(f(n)\) 为一族 \(n\) 阶两两正交拉丁方最多能包含的方阵数。是否存在实常数 \(c>0\) 和正整数 \(N\)，使得对每个整数 \(n\ge N\)，都有
\[
f(n)>c\sqrt n \,?
\]

## 中文假设

\(n\) 阶拉丁方是用 \(n\) 个符号填成的 \(n\times n\) 方阵，每个符号在每行、每列恰出现一次。两个同阶拉丁方正交，是指将它们叠加时每个有序符号对恰出现一次。集合内任意两个不同的拉丁方都须正交。从 \(N\) 起的每个整数阶数都须使用同一个 \(c\)。

## 中文来源说明

Paul Erdős，《On the combinatorial problems which I would most like to see solved》，Combinatorica 1（1981），25–42，DOI 10.1007/BF02579174。第 VI 节，Rényi 研究所 PDF 第 11 页，以“Another challenging and interesting problem”开头的一段。
