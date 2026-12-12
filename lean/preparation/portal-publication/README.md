# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can deterministic online voting retain its √13 metric distortion guarantee beyond three alternatives?

## Original statement

    For every number \(m>3\) of alternatives and every number \(n\ge 1\) of voters, does there exist a deterministic online voting rule whose metric distortion is at most \(\sqrt{13}\)? The rule may depend on \(m\) and \(n\). It must guarantee, for every compatible election and every arrival order, that
    \[
    \mathrm{SC}(w)\le \sqrt{13}\min_{a\in A}\mathrm{SC}(a),
    \]
    where \(A\) is the full set of alternatives, \(V\) is the full set of voters, \(w\) is the final winner and \(\mathrm{SC}(a)=\sum_{v\in V}d(a,v)\) is the social cost of \(a\).

## Source or original work

    MohammadHossein Ghasemi, Masoud Seddighin and Saeed Seddighin, Distortion in Online Voting, arXiv:2611.25709v1 (19 November 2026). Section 6, second question, printed page 24, “whether this guarantee can be extended to elections with more than three alternatives”. The model is described in Section 3, pages 4 to 6. Lemma 7 on page 16 gives the general upper bound. Lemmas 9 and 11 on pages 18 and 21 give the optimal uniform guarantee for three alternatives.

## Definitions and assumptions

    The voters and alternatives are located in a common metric space. Each voter has a fixed strict ranking that puts any strictly closer alternative ahead of a farther one and breaks ties consistently across prefixes. All voters are present from the start. Alternatives arrive one at a time in adversarial order. At each arrival the rule sees each voter’s ranking restricted to all alternatives seen so far, including discarded alternatives, and can remember its earlier actions. The first arrival is the initial winner. At each later arrival the rule keeps its incumbent or permanently replaces it with the newcomer. The displayed inequality also covers zero optimal cost, in accordance with the paper’s distortion convention.

## Source attribution

Authors: MohammadHossein Ghasemi, Masoud Seddighin, Saeed Seddighin

Location: arXiv:2611.25709v1, Section 6, second question, printed page 24, “whether this guarantee can be extended to elections with more than three alternatives”.

Ghasemi, Seddighin and Seddighin establish the sharp uniform guarantee for three alternatives in Lemmas 9 and 11 and pose its extension in Section 6. The TrureTuring contributors refute the uniform extension by showing that with four alternatives and twelve voters, every deterministic rule fails on some compatible election even with a fixed arrival order.

Previous manuscript commit: `c880469eb49fb7c7ff43b583ccf4f830fa4f7468`

## 中文题面

对每个候选项数 \(m>3\) 和每个选民人数 \(n\ge 1\)，是否存在一个度量失真至多为 \(\sqrt{13}\) 的确定性在线投票规则？规则可以依赖 \(m\) 和 \(n\)，且对每个相容的选举实例及每种到达顺序都须保证
\[
\mathrm{SC}(w)\le \sqrt{13}\min_{a\in A}\mathrm{SC}(a).
\]
其中 \(A\) 是全体候选项的集合，\(V\) 是全体选民的集合，\(w\) 是最终胜出者，\(\mathrm{SC}(a)=\sum_{v\in V}d(a,v)\) 是候选项 \(a\) 的社会成本。
