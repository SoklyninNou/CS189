= Gaussian Mixture Model
The Gaussian mixture model defines the probability of sampling a D-dimensional vector x as a weighted combination of Gaussian(s). In other words, the area under the curve of the Gaussian(s) curve corresponds to the sum of the point in a location.\
*In simple terms, Gaussian Mixture Model are K-means with soft assignment*\
The assignment of each point is given by the following equation:\
$
p(x bar pi, mu_1, Sigma_1, ..., mu_K, Sigma_K) = display(sum_(k=i)^K pi_K cal(N) (x bar mu_K, Sigma_K))
$
Where $display(sum_(k=i)^K pi_K) = 1$ is the distribution across all K clusters.\
This equation simply says that given that distribution of each cluster, the point as this probability of belonging in a cluster $i$.

== Latent Variable Model
We introduce a latent (unobserved) assignment variable z for each x. Where we are interested in modeling the distribution over the cluster assignment z (z corresponds with the cluster it supposedly belonged to).
- *Prior:* $p(z) = pi_z$, where $pi_z$ is the belief that the point comes from cluster z
- *Likelihood:* $p(x bar z) = cal(N)(x bar mu_z, Sigma_z)$

== Estimation-Maximum Algorithm
The *Estimation-Maximum Algorithm* is a standard technique for fitting latent variables:\
1. Initialize the model parameters $theta$
2. Iterate until convergence
  - *E-Step:* Compute expected log-likelihood. We assign the probability that a given point belongs to a cluster.
  - *M-Step:* Maximize the expected log-likelihood. Given our probabilities of points for a given cluster, we maximize the parameters the cluster's Gaussian curve.
  
=== Estimation Step
The *Estimation Step* requires computing likelihood of each point being in each cluster. This assignment are "soft assignments", meaning that each point is assigned a probability of being in each cluster rather than a discrete assignment of clusters. We can compute a matrix $gamma$ of probabilities of where the points might belong to. Therefore, $gamma$ is a $N times K$ matrix, where $N$ is the individual points and $K$ is the likelihood of that point being from a cluster.
If we know all the points, what is the distribution a point is from a given cluster.
$
gamma_(n k) &= p(z_n = k bar x_n, pi, {mu_k, Sigma_k}_(k=1)^K)\
&= frac(p(x_n bar z_n) p(z_n), display(sum_(k'=1)^k)p(x_n bar k') p(k'))\
&= frac(cal(N)(x_n bar mu_(z_n), Sigma_(z_n)) p(z_n), display(sum_(k'=1)^k)p(x_n bar k') p(k'))
$
Where $gamma_(n k)$ is the "soft assignment" of each point.\
The general idea for this is that every point $z in [0,n]$, the probability that it belongs to cluster k, given the Gaussians, is the same as the  \
We can then use this to compute the expected log likelihood:

=== Maximization Step
Computes the parameters ($pi_k, mu_k, Sigma_k$) that maximizes $Q$.
$
accent(theta, "^") = arg display(min_theta) cal(N)(x_n; mu, sigma^2)pi_k
$
Where $f(z_n) = x_n$ and Q is given as:
$
Q(theta) = display(sum_(n=1)^N sum_(k=1)^K gamma_(n k) ln p(x_n, z_n = k bar theta))
$
*Breaking this down:*\
- $theta$ is our Gaussian parameters $cal(N)(x_n; mu, sigma^2)pi_k$
- $ln p(x_n, z_n = k bar theta))$ is the log probability that a point $z_n$ is in cluster $k$ and has the value of $x_n$ given our parameter $theta$\
- $gamma_(n k)$ is the probability that point $z_n$ is in cluster $k$ given that we now know its value

We do this by taking the derivative of $Q$ with respect to the corresponding parameters.
Note that we require a Lagrangian when optimizing $pi_k$ since it is constrained by
$
display(sum_(k=1)^K pi_k = 1)\
$
One potential point of confusion is $gamma_(n k) eq.not pi_k$. This is because $pi_k$ is the probability of a point $n$ being in cluster $k$ while $gamma_(n k)$ is the probability of a point $n$ being in cluster $k$ given its value

= Linear Regression
With *Linear Regression*, we want to predict one or more continuous target variables t given the vector $accent(x, arrow.r) in RR^D$ of input variables. We have a predicted output:
$
y(accent(x, arrow.r), accent(w, arrow.r)) = w_0 + w_1 x_1 + ... + w_D x_D
$
This creates a linear model with $w_0$ as the shift.

== Basis Functions
The *Basis Function ($Phi$)* is the function that makes up the model geometry. We can now write the linear model as:
$
y(accent(x, arrow.r), accent(w, arrow.r)) = w_0 + display(sum_(j=1)^(M-1) w_i Phi(x_i))
$
We use *Linear Algebra* to solve this equation.

== Error Function
We use the error function:
$
E(w) = 1/2 display(sum_(n=1)^N (t_n - y(x_n,w))^2)
$
The reason why we are taking the square and not the absolute value is because we want to penalize larger residual exponentially rather than linearly.
