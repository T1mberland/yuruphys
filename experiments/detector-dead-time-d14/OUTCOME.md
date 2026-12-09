# D14 first recorded solution

Self-check by the same assistant that prepared the task, not an independent solver trial. No Lean proof or ledger test is claimed.

After a recorded click the future input gaps \(G_j\) are independent \(\operatorname{Exp}(\lambda)\) by the strong Markov property at the recorded arrival time. The next recorded gap is \(T=\sum_{j=1}^{K}G_j\), where \(K=\min\{j:G_j\ge\tau\}\). The first gap may be too short, even if the first click at time zero was recorded. The detector's decision depends on the next gaps, not on the gaps before zero. Restarting at the next recorded arrival gives independent and identically distributed copies of \(T\).

For \(s\ge0\), a successful gap contributes \(A=\mathbb E[e^{-sG};G\ge\tau]=\lambda e^{-(\lambda+s)\tau}/(\lambda+s)\). A short gap contributes \(B=\lambda(1-e^{-(\lambda+s)\tau})/(\lambda+s)\); \(B<1\). Summing \(A(1+B+B^2+\cdots)\) gives
\[
  \mathbb E e^{-sT}=\frac{r\,e^{-s\tau}}{s+r\,e^{-s\tau}},\qquad
  r=\lambda e^{-\lambda\tau}.
\]
Differentiating at zero gives \(\mathbb E T=1/r\), so the renewal law of large numbers identifies \(r\) as the long-run recorded rate. Uniqueness of the transform and independence of the inter-record gaps prove equality of the entire timestamp law for two rates with the same \(r\). This is not merely an ambiguity in the estimated mean rate.

Starting externally with an initially live detector instead gives a first wait \(W\sim\operatorname{Exp}(\lambda)\). This first wait distinguishes the laws in principle; it does not determine \(\lambda\) exactly from one realization. For instance, take \(\tau=1,\lambda_-= \log2,\lambda_+=2\log2\), with equal prior. After a click any estimator of the two hypotheses has accuracy \(1/2\). After a live start, guessing the lower rate when \(W>1\) and the higher rate otherwise achieves \(5/8\), and is optimal because the two exponential densities cross exactly at 1. The later inter-record gaps add nothing about the branch for this pair; they are independent of \(W\) by restart at the first arrival.

## Numerical corroboration

Run check.mjs. In 150,000 seeded cycles per rate, the observed rates are approximately 0.3455 and 0.3468, the post-click transforms at \(s=0.7\) are 0.1966 and 0.1975, and the live-start fractions with \(W>1\) are 0.4994 and 0.2518. These are numerical diagnostics; equality of laws rests on the derivation.

## Review boundary

The input Poisson process, fixed extendable dead time, exact timestamping, and initialization are distinct hypotheses. This says nothing about recovery from analog traces, non-extendable dead time, or arbitrary stochastic initialization. A useful later Lean audit would demand two theorem targets, one for the full renewal observation and one for the live-start law. An output-rate equality theorem alone must not satisfy the first target. No spontaneous solver failure of that kind was observed in this self-check. The model and renewal connection are discussed by [Pommé et al.](https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=917522); no novelty claim.
