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

= Bias-Variance Trade-off

== Fundamental Challenges in Learning
In training our model we need to account for:
- *Bias:* The expected deviation between the predicted value and the true value.
- *Variance:* Two sources
  - Noise: The variability of the random noise in the process we are trying to model.
  - Model Variance: The variability in the predicted value across different training datasets.

== Analysis of Squared Error
For an output $f_w (x)$, the *Squared Error* is:
$
EE [(t - f_w (x))^2]
$
where $t$ is the target
We can set:
$
t = h(x) + epsilon
$
where $h(x)$ is the true function and $epsilon$ is the noise\
We can then expand this to:
$
EE [(t - h(x) + h(x) - f_w (x))^2]
$
We can set $a = t - h(x)$ and b = $h(x) - f_w (x)$ to turn this into a square:
$
EE [(a + b)^2] &= EE [a^2 + 2a b + b^2]\
&= EE [(t - h(x))^2 + 2(t - h(x))(h(x) - f_w (x)) + (h(x) - f_w (x))^2]\
&= EE [(t - h(x))^2] + 2EE[(t - h(x))(h(x) - f_w (x))] + EE[(h(x) - f_w (x))^2]
$
Since $t - h(x) = epsilon$ and $EE[epsilon] = 0$:
$
EE [(t - h(x))^2] + EE[(h(x) - f_w (x))^2]
$
We know that $V a r[epsilon] = EE [(t - h(x))^2] = sigma^2$:
$
sigma^2 + EE[(h(x) - f_w (x))^2]
$
Doing this process for $EE[(h(x) - f_w (x))^2]$, but using $EE[f_w (x)]$ instead of $h(x)$, we get:
$
underbrace(EE [(t - h(x))^2], sigma^2) + underbrace((h(x) - EE[f_w (x)])^2, "bias"^2) + underbrace(EE[(EE[f_w (x)] -f_w (x))^2], "Model Variance")
$
