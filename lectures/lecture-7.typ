== Error Function Optimization
Consider the error function:
$
E(w) = 1/2 display(sum_(n=1)^N (t_n - y(x_n, w))^2)
$
We can optimize it by first taking the derivative and setting it equal to zero:
$
frac(delta E(w), delta w_k) = 0 
frac(delta (1/2 display(sum_(n=1)^N (t_n - w_0 - sum_(d=1)^D w_d x_(n d))^2)), delta w_k) = 0 
$
Based on the *Sum Rule*, $delta sum f = sum delta f$, we get:
$
1/2 display(sum_(n=1)^N (delta (t_n - w_0 - sum_(d=1)^D w_d x_(n d))^2)/(delta w_k))
$
Using the *Chain Rule*, $delta f^2 = 2 f delta f$, we get:
$
display(sum_(n=1)^N  (t_n - w_0 - sum_(d=1)^D w_d x_(n d))) dot (-x_(n k))
$
Rearranging the equation leads to:
$
display(sum_(n=1)^N x_(n k) t_n) = [display(sum_(n=1)^N) x_(n k) (w_0 -  display(sum_(d=1)^D w_d x_(n d)))]\
display(sum_(n=1)^N x_(n k) t_n) = w_0 display(sum_(n=1)^N) x_(n k) + display(sum_(d=1)^D) w_d display(sum_(n=1)^N x_(n k) x_(n d))
$
We can interpret:
$
X^T T = display(sum_(n=1)^N x_(n k) t_n) #h(8em) X^T X w = w_0 display(sum_(n=1)^N) x_(n k) + display(sum_(d=1)^D) w_d display(sum_(d=1)^D x_(n k) x_(n d))
$

== Geometric Interpretation
To get the best estimate of the target vector based on the range of our data matrix, we can use the concept of *Projection* in linear algebra. We project $T$ on the span of our matrix $XX$ to get $T^*$. This means that the vector $(T - T^*) perp s p a n(XX)$, which means that $(T - T^*) in N u l (XX^T)$ based on the *Fundamental Theorem of Linear Algebra* (FToLA). This then implies $XX^T (T - T^*) = 0$. With this, we can get:
$
XX^T (T - T^*) = 0\
XX^T (T - XX w^*) = 0\
w^* = (XX^T XX)^(-1)XX^T T
$
where $w^*$ is the best solution for the prediction.

== Evaluation of Error
#align(center)[#image("../images/eval.png", width: 70%)]
I aint typing allat

= Regularized Least Squares
*Regularization* is the process of adding constraints or penalties to the
learning process to improve generalization. It restricts complexity by limiting the magnitudes of
the model parameters $w$.\

We capture this restriction through the function $R e g [w]$ and
restricting its value to be less than *C*.\

Our Error function becomes a constrained function, so we minimize:
$
"Error"[h_w; cal(D)_("training")] #h(4em) "such that" R e g [w] < C
$

== Lagrangian Duality
The main idea of a *Lagrangian* is to introduce a penalty for breaking the constraint, which turns the hard constraint to a soft constraints.
$
E(w) = "Error"[h_w;cal(D)_("training")] + lambda "Reg"[w]
$
Note that we didn't add $lambda C$, this is because it is a constant and will not impact the optimization.\

$
w^* = display(arg min_w [E_D (w) + lambda E_W (w)])
$

Where:\
#h(3em) *$E_D (w) = 1/2 display(sum_(n=1)^N (t_n - y(x_n, w))^2)$* is the data based error function we have been working with\
#h(3em) *$lambda E_W (w)$* is the regularization function, based on the norm (Usually $L_2$ norm)
