== Choosing Different Noise Models
We can interpret the *Error Function* as a noise models. This allows us to pick a noise model that centers around our data. For example, Laplacian noise has a higher peak than Gaussian noise but a lower standard deviation. This means that taking the gradient of these two models will give us different outputs.

= Priors and Beliefs
Lets say we are flipping a coin twice. Recall that:\
*Frequentist:* We only use our empirical data (MLE). The worst case of this is flipping a coin and getting two heads. This could lead a Frequentist to conclude that the coin lands head 100% of the time, over-fitting.\
*Bayesian:* Combines data with belief. We need the prior beliefs of the coin, that it lands heads and tails with equal probability. Lets say we got 2 heads, to calculate the supposed probability, we use:
$
(5 + 2)/(10 + 2), #h(1em) "where the prior" = 5/10
$

== Belief About Parameters
Just like coins, we can encode prior beliefs about the weights $cal(w)$. A common prior is:
$
w_j ~ cal(N)(0, sigma_w^2)
$
where:
- Centered at 0 → no strong effect unless data supports it.
- Variance $sigma_w^2$ controls how strongly we expect small weights.

== Maximum A Posteriori
Using Bayes Rule, we can get
$
p(w bar t) prop "stuff"
$
So, the *Maximum A Posteriori (MAP)* is given as:
$
hat(w)_("MAP") = "things"
$
Since this is an optimization problem with products, we can take the natural log to simplify the problem:
$
hat(w)_("MAP") &= arg min_w [-ln(p(t bar w)) - ln(p(w))]
&= arg min_w []
$
This shows that *MAP* is related to *Ridge Regression* as 
