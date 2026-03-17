= The General Optimization Problem
Most general optimization problem can be broken down into:
$
w = arg min_(w in theta) f(w)
$
where $w$ is the solution, $theta$ are the constraints and $f(w)$ is the objective function. In Machine Learning, we usually have unconstrained optimizations and the objective function is some sort of error or loss function defined.

When optimizing, we often run into the case where we have a local and global minimums, two global minimums, or only one minimum. The last case is when we have a convex function.

A *Convex Function* is a function where for every line intersecting two points of the function, there is a point under that line, or more formally:
$
forall x_1, x_2 in theta, f(t x_1 + (1-t)x_2) <= t f(x_1) + (1-t)f(x_2)
$
where $theta$ is the domain of $f$

Using a similar concept, a *Convex Set* is a set for every pair of points in the set, there exist a line in the set that connects them. More formally, for a set $cal(S)$ is convex if:
$
forall x_1,x_2 in cal(S), exists t < 1 in RR^+: t x_1 + (1-t)x_2 in cal(S)
$

== Minimizing the Error & Optimizing in Weight-Space
Remember how the solution to our optimization is a set of parameters that minimizes error. This implies that compiling all possible parameters within a constrain will create an *Error Surface*, where the optimal solution is the lowest point on said surface.

== Calculus and Optimization: The Gradient
The gradient of a scalar-valued function $f: RR^d → RR$ is the column
vector-valued function $nabla f: RR^d → RR^d$ of partial derivatives of $f$, this means:
$
nabla f(x) =
mat(
  (delta f)/(delta x_1);
  dots;
  (delta f)/(delta x_d))
$
Important Properties of gradient
- The gradient $nabla f(x)$ points in the direction of steepest ascent.
- The gradient $nabla f(x) = 0$ at local minima, maxima, and saddle points.
- The gradient is in the domain of the function, *NOT* on the surface of the function itself
- The gradient is the same dimension as the input parameters.
*Example:*\
Consider the function:
$
E(w) = (w_0 − 1)^2 + (w_1 − 2)^2 + 1\
$
We find the gradient by:
$
delta/(delta w_0) E(w) = 2(w_0 − 1)\
delta/(delta w_1) E(w) = 2(w_0 − 2)\
nabla E(w) = mat(2(w_0 − 1); 2(w_0 − 2))
$
This creates a vector field, which points to the greatest change in $w$ at each point.

= Iterative Optimization: Gradient Descent
Iterative optimization algorithms start with an initial estimate
$w_0$ and then iteratively refine that estimate:
$
underbrace(w_tau, "New estimate") = underbrace(w_(tau - 1), "Old estimate") + underbrace(Delta w_(tau - 1),"Update based on the gradient")
$
until stopping criterion is achieved. This means The choice of initial estimate $w_0$, how the update $Delta w_(tau - 1)$ is computed, and the stopping criterion define the iterative optimization algorithm.\

Intuitively, this means that the steps of gradient descent are as follows:
1. Start with an initial guess to set as current optimal
2. Pick lowest error neighboring point, usually opposite way of the gradient, as current optimal
3. repeat until all the neighbor's error are larger than the current optimal or very little change

$Delta w_(tau - 1)$ is usually defined as $eta Delta E(w_(tau - 1))$, where $eta in [0, 1]$ is the learning rate of the model. The *Learning Rate* can be though of as the distance we move in the optimal direction. Picking a learning rate is key because a rate too large will over shoot the solution while a rate too small will take too many iterations. Usaully, the learning rate is chosen to be on the smaller side. a very large learning rate can actually oscillate and diverge

The family of functions where gradient always finds the global minimum is a convex function _[Refer back to Convex Functions in EECS127 notes if needed]_.

== Training Error vs. Validation Error
When training our model using gradient decent, the more iterations we go through, the lower our training error. But at a certain point, our validation error will increase. This is because our model is over-fitted, so it is unable to generalize to the test set.

#align(center)[#image("../images/loss_valid_error.png", width: 70%)]\

Therefore, the best model should be based on the *Validation Error* rather than the *Training Error*.

== Convergence Assuming Quadratic Approximation
A *Quadratic Approximation* a method to estimate a function's value near a specific point using a second-degree polynomial. This is the $2^"nd"$ degree Taylor Series of the function, which is given as:
$
tilde(f)(x) = f(hat(x)) + (delta/(delta x_1)f(x) bar_(x=tilde(x)))(x - hat(x)) + 1/2(delta^2/(delta x^2)f(x) bar_(x=tilde(x)))(x - hat(x))^2
$
Taking this concept to the error surface, we can approximate it as such:
$
tilde(E)(x) = E(hat(w)) + (w - hat(w)) b + 1/2(w - hat(w))^T H (w - hat(w))
$
- $b = nabla E(hat(w))$ is the *Gradient* of E evaluated at $hat(w)$
- $H = nabla nabla E(hat(w))$ is the *Hessian* of E evaluated at $hat(w)$

To analyze the minima, we analyze the function when the gradient $b$ is zero:
$
tilde(E)(x) = E(hat(w)) + 1/2 (w - hat(w))^T H (w - hat(w))
$
We can construct the Eigen decomposition of the Hessian
$
H u_i = lambda u_i
$
- $u_i$ are the complete set of orthonormal eigenvectors: $∀i,j: u_i^T u_i = delta_(i j)$
- $lambda_i$ are the real-valued eigenvalues

Let $alpha_i = (w - w^*)^T u_i$
$
(w - w^*) = sum_i alpha_i u_i
$
This means:
$
(w - hat(w))^T H (w - hat(w))
&= (sum_i alpha_i u_i)^T H (sum_i alpha_i u_i)\
&= (sum_i alpha_i u_i)^T (sum_i H alpha_i u_i)\
&= (sum_j alpha_j u_j^T) (sum_i lambda alpha_i u_i)\
&= sum_(i j) alpha_j alpha_i lambda_i u_j^T u_i\
&= sum_(i j) alpha_j alpha_i lambda_i delta_(i j)\
&= sum_i alpha_i^2 lambda_i
$
Therefore, the error surface at a stationary point is:
$
tilde(E)(x) = E(hat(w)) + 1/2sum_i alpha_i^2 lambda_i
$


