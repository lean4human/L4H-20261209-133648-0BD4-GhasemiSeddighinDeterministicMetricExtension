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
    where \(A\) is the full set of alternatives, \(w\) is the final winner and \(\mathrm{SC}(a)=\sum_{v\in V}d(a,v)\) is the social cost of \(a\).

## Source or original work

    MohammadHossein Ghasemi, Masoud Seddighin and Saeed Seddighin, Distortion in Online Voting, arXiv:2611.25709v1 (19 November 2026). §6, second question, printed p. 24, “whether this guarantee can be extended to elections with more than three alternatives”. See §3 (pp. 4–6) for the model, Lemma 7 (p. 16) for the general upper bound, and Lemmas 9 and 11 (pp. 18 and 21) for the optimal uniform three-alternative guarantee.

## Definitions and assumptions

    The voters and alternatives are located in a common metric space. Each voter has a fixed strict ranking that puts any strictly closer alternative ahead of a farther one and breaks ties consistently across prefixes. All voters are present from the start. Alternatives arrive one at a time in adversarial order. At each arrival the rule sees each voter’s ranking restricted to all alternatives seen so far, including discarded alternatives, and can remember its earlier actions. The first arrival is the initial winner. At each later arrival the rule keeps its incumbent or permanently replaces it with the newcomer. The displayed inequality also covers zero optimal cost, in accordance with the paper’s distortion convention.
