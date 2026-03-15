= Introduction to Logistic Regression
== Classification Task
Classification is used when working with categorical data points rather than numerical.\
There are many types of classification:
- *Binary Classification:* Puts data in two classes (0 or 1).
- *Multi-Class classification:* Puts data in many distinct classes.
- *Structured prediction tasks:* Predicting a structured object instead of a discrete on
Goal:
Map an input vector$ x in RR^D$ to one of the K discrete classes
$C_k$ where k = 1, 2, ... ,K.

== Defining a New Model for Classification


== Linear Discriminant Functions
A *Linear Discriminant Function* is a classification function of the given form:
$
cases(
  C_1 #h(1em) "if" y(x) > 0.5,
  C_2 #h(1em) "otherwise"
)
$

== Discriminative Probabilistic Models
Logistic regression is the most widely used discriminative probabilistic model for classification.
$
"Odds Ratio" &= (p(C_1 bar x))/(p(C_2 bar x))
&= (p(C_1 bar x))/(1 - p(C_1 bar x))
$
If we take the log of this, we will get a linear function:
$
"Log Odds" &= ln((p(C_1 bar x))/(p(C_2 bar x)))\
&= ln((p(C_1 bar x))/(1 - p(C_1 bar x)))\
&= w^T x
$
We can then solve for $p(C_1 bar x)$
$
(p(C_1 bar x))/(1 - p(C_1 bar x)) = e^(w^T x)\
$$
p(C_1 bar x) &= (1 - p(C_1 bar x)) e^(w^T x)\
p(C_1 bar x) &= e^(w^T x) - p(C_1 bar x)e^(w^T x)\
p(C_1 bar x) &+ p(C_1 bar x)e^(w^T x) = e^(w^T x)\
p(C_1 bar x) &= e^(w^T x) / (1 + e^(w^T x))\
&= 1 / (1 + e^(-w^T x))
$
The resulting output is in the form of a sigmoid function $(sigma = 1/(1+e^(-a)))$. The sigmoid function is S-shaped curve used to model the probability of classification.

== Sigmoid for Classification
Given data points $x$, we can model the classification by finding the probability it is in a class given its features $Phi(x)$. This means:
$
p(C_1 bar Phi(x)) &= sigma(w^T Phi(x))\ 
&= 1 / (1 + e^(-w^T Phi(x)))
$
We find the feature $Phi(x)$ onto the vector $w$ to get an output $cal(l)$, then map $cal(l)$ on the sigmoid function to get the probability of the class.

The inverse of the sigmoid function $sigma^(-1)(p)$ is 
$
sigma^(-1)(p) = log(p/(1-p))
$

== Logistic Regression Objective
With $w$ as our matrix of parameters, our objective function for logistic regression is:
$
p(t bar w, cal(D)) = product_(i=1)^N y_n^t_n (1-y_n)^(1-t_n)
$
Notice that this is the equation for #link(<MLE>)[*Maximum Likelihood Estimation*] with Bernoulli distribution, where:
- $t_n$ is the actual class of the data point. On the Cartesian plane, it is the y coordinate of the point
- $y_n$ is the probability of being in a class.
We now can take the negative natural log to make computations easier.
$
- ln(p(t bar w, cal(D))) = - sum_(i=1)^N [t_n ln(y_n) + (1-t_n) ln(1-y_n)]
$
We then could find the best parameters for the given data set by finding the parameter matrix which minimizes MLE.
$
w = arg min_w - sum_(i=1)^N [t_n ln(y_n) + (1-t_n) ln(1-y_n)]
$

