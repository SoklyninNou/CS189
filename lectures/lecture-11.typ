== Regularization with Logistic Regression
Sometimes we reach a solution where the best values for $w$ is $plus.minus infinity$. The sigmoid function in this case will become like the following:

#align(center)[
  #image("../images/over-confident-sigmoid.png", width:50%)
]
This is the case of an over-confident, degenerate solution. We don't want our activate to be large because it will result in high loss value due to misclassification. To fix this, we need to regularize the our optimization:
$
w = arg min_w - sum_(i=1)^N [t_n ln(y_n) + (1-t_n) ln(1-y_n)] + lambda/2 sum_(d=1)^D w^2
$
This prevents weights from diverging on linearly separable data. Regularization allows a more smooth transition between classes and control complexity of the model. 

Regularization gives the model nuance in how it places the data points into each class. This is because the transition from 0 to 1 is longer, meaning that there is a larger interval where the data points are given a probability < 1 of being in a class rather than being on the line.

== Logistic Regression Optimization
To mechanically compute the minimization, we would first find the partial derivative:
$
EE(w) &= - ln(p(t bar w, cal(D)))\
&= - sum_(i=1)^N [t_n ln(y_n) + (1-t_n) ln(1-y_n)]\
(delta EE(w))/(delta w) &= - sum_(i=1)^N [t_n/y_n (delta y_n)/(delta w) + (1-t_n)/(1 - y_n) (delta (1-y_n))/(delta w)]\
&= - sum_(i=1)^N [t_n/y_n (delta y_n)/(delta w) - (1-t_n)/(1 - y_n) (delta y_n)/(delta w)]\
&= - sum_(i=1)^N [t_n/y_n - (1-t_n)/(1 - y_n)](delta y_n)/(delta w)
$
Since $y_n = sigma(w^T Phi(x))$ is our prediction in terms of parameters $w$:
$
(delta y_n)/(delta w) &= delta/(delta w)sigma(w^T Phi(x))\
&= sigma(w^T Phi(x))(1 - sigma(w^T Phi(x)))underbrace(Phi(x),"Chain Rule")\
&= y_n (1-y_n)Phi(x)
$
We then get 
$
&- sum_(i=1)^N [t_n/y_n - (1-t_n)/(1 - y_n)]y_n (1-y_n)Phi(x)\
=& - sum_(i=1)^N t_n/cancel(y_n) dot cancel(y_n) (1-y_n)Phi(x) - (1-t_n)/cancel((1 - y_n)) dot y_n cancel((1-y_n))Phi(x)\
=& - sum_(i=1)^N t_n (1-y_n)Phi(x) - (1-t_n)y_n Phi(x)\
=& - sum_(i=1)^N t_n Phi(x) - cancel(t_n y_n Phi(x)) - y_n Phi(x) + cancel(t_n y_n Phi(x))\
=& - sum_(i=1)^N t_n Phi(x) - y_n Phi(x)\
=& - sum_(i=1)^N (t_n - y_n)Phi(x)\
=& sum_(i=1)^N (sigma(w^T Phi(x)) - t_n)Phi(x)\
$
This means that the variation, $t_n - y_n$, and the magnitude, $Phi(x)$, of the data points determines the error.
Because $w$ is inside the $sigma$ for every term and cannot apply logit to inverse $sigma$: $"logit" a + b ≠ "logit" a + "logit" (b)$, there is no closed form solution for this minimization and we need to use gradient decent.

== Making Decisions
*Decisions* can be though of as the posterior added with the loss.\
We separate inference from decision as inference gives posteriors $p(C_k bar x)$ and a loss matrix $L_(k j)$. This allows us to put weights on how damaging a specific misclassification is.\
*Example:* A false negative in a disease diagnosis is more damaging than a false positive.\

The right action is the one with minimum expected loss at this $x$.\
$
EE("loss at x if we choose class j") = sum_(k) L_(k j) p(C_k bar x)
$

How machines make decisions is that for a given input $x$:
1. Outputs $p(C_k bar x)$
2. Decision computes $sum_(k) L_(k j) p(C_k bar x)$ for each j data point.
3. pick j = $arg display(min_j) sum_(k) L_(k j) p(C_k bar x)$

*Example:*
In the example of cancer prediction, let's assume for a data sample we have:\
$
p (C_0 bar x) = 0.7 "and" p (C_1 bar x) = 0.3.
$
Assume also that the Loss matrix is given as:
$
mat(
  0, 1;
  100, 0
)
$
If we predict
$
j = C_1 arrow.long.r sum_(k) L_(k j) p(C_k bar x) &= 100 dot 0.3\ &= 30\
j = C_0 arrow.long.r sum_(k) L_(k j) p(C_k bar x) &= 1 dot 0.7 \ &= 0.7\
$
*The Rejection Option:* Reject decisions when max posterior probability ≤ threshold

== Multi-Class Classification

=== One-versus-the-rest classifier
A model with $K − 1$ classifiers, each of which solves a two-class problem of separating points in a particular class $C_k$ from points not in that class.

=== One-versus-one classifier
Introduce $(K (K−1))/ 2$ binary discriminant functions, one for every possible pair of classes.

=== Multi-class Discriminant Solution
Single K-class discriminant with linear functions:
$
y_k(x) = w_k^T x + w_(k 0)
$
Classify x into class Ck if:
$
y_k x > y_j x ∀j ≠ k
$
The decision boundary between the two classes are always singly connected and convex, defined as:
$
(w_k − w_j)^T x + (w_(k 0) − w_(j 0)) = 0
$

=== Softmax Functions
We want to model the output scores, the activation variable. To do this, we can estimate:
$
forall i,j : ln(p_i/p_j) = a_i - a_j
$
Now we solve to find $p_k' s$, knowing that $sum_(k=1)^K p_k = 1$
$
1 = sum_(i=1)^K p_i = p_j sum_(k=1)^K e^(a_i - a_j) \
arrow.double.long.r p_j  = 1 / (sum_(k=1)^K e^(a_i - a_j))
arrow.double.long.r p_j  = e^(a_j) / (sum_(k=1)^K e^(a_i))
$

== Model Evaluation
*Terminology:*
- “Positive” means a prediction of 1.
- “Negative” means a prediction of 0.
- “True” means correct prediction.
- “False” means incorrect prediction.
A confusion matrix plots *True Positive, True Negative, False Positive, False Negative* for a particular classifier, dataset, and threshold:
#align(center)[#image("../images/conf_mat.png", width: 55%)]
Accuracy is measured by:
$
"accuracy" = "TP + TN"/"TP + TN + FP + FN"
$
While widely used, the accuracy metric is is problematic if there is class imbalance. This is because a false prediction will happen more often if the other class is too small.\
There are other evaluation methods:
- *Precision:* Out of all the data points in a class, how many are correct: $"TP"/"TP + FP"$
- *Recall:* Out of all the data points in the actual class, how many did we correctly identify: $"TP"/"TP + FN"$
There is a tradeoff between precision and recall; they are often inversely
related. False Positives and False Negatives can have different costs based on the Loss matrix. To optimize our expected loss, we must find the best threshold of classifying. To do this, we iterate through all possible percentages $in [0.01, 0.99]$.

One way to balance precision and recall is to maximize the F1 Score:
$
"F1 Score" =2/ (1/ "Precision" + 1/"Recall")
=
(2 times "Precision" times "Recall")/
("Precision" + "Recall")
$<eq.73>
We would graph the F1 Score vs. Threshold and find the maximum F1 Score. This then gives us the point on the precision vs. recall graph by reverse engineering the precision and recall from equation #link(<eq.73>)[#highlight[(73)]].

