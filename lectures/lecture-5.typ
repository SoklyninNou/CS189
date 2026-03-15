= Probability
== Expectation
The *Expectation* of a random variable X is the the weighted average with respect to a probability distribution $P[x]$.\
$
EE[X] = display(sum_x x P[X])
$
Expectation is an operator from a random variable to a value.\

The conditional expectation of a random variable is a weighted average with respect to the conditional distribution:
$
EE[X|Y] = display(sum_x x P[X|Y])
$

== Variance

== Covariance

== Density

=== Estimating the Parameters of a Distribution (MLE and MAP)
Given a collection of data $D = {x_1, ... , x_N}$ there are several ways to
estimate the “best” parameters for a given distribution.
- *Maximum Likelihood Estimation (MLE):*<MLE> Choose the parameters that maximize the likelihood of the data. (Frequentist)
- *Maximum A Posteriori (MAP) Estimation:*<MAP> Choose the parameters that maximize the posterior given the data and the prior. (Bayesian)

=== Likelihood Function
The likelihood function describes the probability of the observed data $D = {x_1, ... , x_N}$ under a particular distribution. 
If we assume each observation $X ~ P[x|w]$ is an IID sample from the parametric distribution P[x|w] parameterized by w, then the likelihood is:
$
P[DD|w] = display(product_(n=1)^N) P[x_n|w] 
$
Since taking a product is computationally difficult, we usually take the log of the likelihood function:
$
ln(P[DD|w]) = display(product_(n=1)^N) ln(P[x_n|w]) 
$
This makes the data easier to manipulate and more numerical stable. The reason why this still works is because log is monotonically increasing function of its arguments.

== Modelling Distributions
=== Bernoulli Distribution
The distribution of binary random variable X ∈ {0,1} defined by:
$
X ~ b e r n(x|mu) arrow.double.r.long P[x|mu] = mu^x (1-mu)^(1-x)
$
The expectation and variance is:
$
&EE[X] = 0(1-mu) + mu= mu\
&V a r [X] = EE[X^2] - EE[X]^2 = mu - mu^2 = mu(1-mu)
$
=== The MLE for IID Bernoulli Samples
We observe N samples $DD = {x_1, ... , x_N}$ from a Bernoulli Distribution.

*Model:*\
$
ln(P[DD|mu]) = display(sum_(n=1)^N) ln(mu^x_n (1-mu)^(1-x)_n) = x_n ln(mu) + (1-x_n)ln(mu)
$
This can be rewritten as:
$
ln(P[DD|mu]) = n_0 ln(mu) + n_1ln(mu)
$
where $n_0 "and" n_1$ is the number of observed 0s and 1s, respectively.\

*Optimization:*\
We find the critical point of $ln(P[DD|mu])$ and verify that it is the maxima.

== Gaussian Distribution
If a single real-valued variable $X$ is normally distributed, then:
$
X~NN(x|mu,sigma^2) arrow.double.r.long P[(x|mu,sigma^2)] = frac(1,sqrt(2 pi sigma^2))exp(-frac(1,2sigma^2)(x-sigma^2))
$
This distribution takes expected value and variance as the parameters. ($EE(x) = mu, V a r[x] = sigma^2$)\
*Modelling:*\
$
ln(P[(DD|mu,sigma^2)]) &= display(sum_(n=1)^N)ln(frac(1,sqrt(2 pi sigma^2))exp(-frac(1,2sigma^2)(x-sigma^2)))\
&=-N/2ln(2pi) - N/2ln(sigma^2) - 1/(2 sigma^2) display(sum_(n=1)^N)(x_n-mu)^2
$
*Optimization:*\
$
arg display(max_(mu,sigma^2)) N/2ln(sigma^2) - 1/(2 sigma^2) display(sum_(n=1)^N)(x_n-mu)^2
$

*Maximum Likelihood Estimation for IID Gaussian Samples:*\
We can use *MLE* to estimate the mean and variance of a Gaussian from the data as such:
$
mu_(M L) = 1/N display(sum_(n=1)^N) x_n\
sigma_(M L)^2 = 1/N display(sum_(n=1)^N)x_n^2 - mu_(M L)^2
$
Where $display(sum_(n=1)^N)x_n^2$ is the sufficient statistic

== Bias of Estimations
The Bias represents how close the true (unknown) parameter value to our estimate in expectation. This can be then though of as the difference between:
$
theta_(M L) = EE(theta_(M L)) - theta
$
Relative to the true $theta$
=== Bias of the MLE for the Gaussian Distribution
As mentioned before, we receive the mean ($mu_(M L)$) and the variance ($sigma_(M L)^2$)

== Multivariate Gaussian Distribution
In practical use, there will be more variables to describe distinct\
\
\
\