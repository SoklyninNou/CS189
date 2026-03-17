= Entropy and Compression
When trying to compress data, we want to find a way to represent the data using fewer bits. But there is a limit to how much we can compress data, and that limit is given by the concept of entropy. Entropy is a measure of the uncertainty or randomness in a set of data:
$
H(X) = -sum_(x in X) P(x) log_2 P(x)
$
Where $P(x)$ is the probability of a particular value $x$ occurring in the data.

== Cross-Entropy
Cross-entropy is a measure of the difference between two probability distributions. It is defined as:
$
H(P, Q) = -sum_x P(x) log_2 Q(x)
$
Where $P$ is the true distribution of the data and $Q$ is the distribution we are trying to approximate. Cross-entropy is related to KL divergence by the following relationship:

== KL Divergence
The KL divergence is a measure of how one probability distribution diverges from a second, expected probability distribution. It is defined as:
$
D_"KL" (P || Q) = sum_x P(x) log_2 (P(x) / Q(x))
$
Where $P$ is the true distribution of the data and $Q$ is the distribution we are trying to approximate. The KL divergence is always non-negative and is zero if and only if $P$ and $Q$ are the same distribution.

If we rearrange the definition of cross-entropy, we can see that it is related to KL divergence:
$
H(P, Q) = H(P) + D_"KL" (P || Q)
$
Connecting back, we can see that $H(P)$ is the total number of bits needed to compress a random variable with distribution $P$, and $D_"KL" (P || Q)$ is the additional number of bits needed to compress the data because we used distribution $Q$ instead of the true distribution $P$. $H(P, Q)$ is the total number of bits needed to compress the data using distribution $Q$.

*Example:*
Suppose we have a random variable $X$ that can take on the values {0, 1} with probabilities $P(0) = 0.5$ and $P(1) = 0.5$. The entropy of this distribution is:
$
H(X) = - (0.5 log_2 0.5 + 0.5 log_2 0.5) = 1
$
So the entropy of this distribution is 1 bit.
Now suppose we want to approximate this distribution with a different distribution $Q$ where $Q(0) = 1$ and $Q(1) = 0$. The cross-entropy between $P$ and $Q$ is:
$
H(P, Q) = - (0.5 log_2 1 + 0.5 log_2 0) = infinity
$
The KL divergence between $P$ and $Q$ is:
$
D_"KL" (P || Q) = 0.5 log_2 (0.5 / 1) + 0.5 log_2 (0.5 / 0) = infinity
$
This means that using distribution $Q$ to approximate $P$ would require an infinite number of bits to compress the data, which is not practical. This illustrates the importance of choosing a good approximation for the true distribution when trying to compress data.