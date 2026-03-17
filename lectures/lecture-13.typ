== Mini-Batch Gradient Descent
In *Mini-Batch Gradient Descent*, we compute the gradient using a small random subset of the training data, called a mini-batch. This allows us to make progress towards the optimal solution while still being computationally efficient.\
$
  "Loss" = sum_(B=1)^(\#B) sum_(i in B) (f(x_i) - y_i)^2
$
- *Intuition:* We can make progress towards the optimal solution without having to compute the gradient using the entire training set, which can be computationally expensive.
- *Trade-off:* The mini-batch size is a hyper-parameter that can be tuned to balance the trade-off between computational efficiency and convergence. A smaller mini-batch size can lead to faster convergence but may be more noisy, while a larger mini-batch size can lead to slower convergence but may be more stable.
*Common mini-batch sizes:* 32, 64, 128, 256, etc.\

== Stochastic Gradient Descent
In *Stochastic Gradient Descent*, we compute the gradient using a single random training example at a time. This allows us to make progress towards the optimal solution while being computationally efficient, but it can be more noisy than mini-batch gradient descent.\
$ 
"Loss" = sum_(i=1)^N (f(x_i) - y_i)^2
$
- *Intuition:* We can make progress towards the optimal solution without having to compute the gradient using the entire training set, which can be computationally expensive.
- *Trade-off:* Stochastic gradient descent can be more noisy than mini-batch gradient descent, but it can also lead to faster convergence in some cases. It is often used when the training set is very large and it is not feasible to compute the gradient using the entire training set.

== Learning Rate Schedules
A larger initial learning rate can accelerate convergence but to ensure
convergence we often reduce the learning rate across iterations.\
*Linear Schedule:* interpolates between $eta_"start"$ and $eta_"end"$ over T iterations.
$
eta_T = (1-tau/T) eta_"start" + (tau/T)eta_"end"
$
*Power-law Schedule:* (most common) with $eta_"start"$, $s$, and $c$ hyper-parameters