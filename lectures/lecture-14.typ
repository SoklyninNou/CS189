= MLE vs MAP
In the context of machine learning, MLE (Maximum Likelihood Estimation) and MAP (Maximum A Posteriori) are two different approaches to estimating the parameters of a model based on observed data.\

- *MLE* focuses on finding the parameters that maximize the likelihood of the observed data, without considering any prior beliefs about the parameters. It is purely data-driven.
- *MAP* incorporates prior beliefs about the parameters in addition to the observed data. It updates the probability of heads $theta$ based on observed data and a prior distribution.
The general recipe for finding *MAP* estimate is extremely similar to the *MLE* recipe:
1. Formulate the likelihood times the prior, p(D | θ) p(θ)
2. Set objective J(θ) equal to the negative log of the likelihood times the prior:
$
J(theta) = − log (p(D | theta) p(theta))
$
3. Compute derivative of objective, $(partial J)/(partial theta)$
4. Find $hat(theta)$, the minimizer of $J(theta)$.

In summary, MLE is a special case of MAP where the prior is uniform (i.e., all parameter values are equally likely), while MAP allows for the incorporation of prior knowledge through the use of a non-uniform prior distribution.

= Bias-Variance Trade-off

== Fundamental Challenges in Learning
In training our model we need to account for:
- *Bias:* The expected deviation between the predicted value and the true value (Underfitting).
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
underbrace(EE [(t - h(x))^2], sigma^2 = "Inherent Noise") + underbrace((h(x) - EE[f_w (x)])^2, "bias"^2) + underbrace(EE[(EE[f_w (x)] -f_w (x))^2], "Model Variance")
$

When regularization is added to the model, we can adjust the hyper parameter. As $lambda -> 0$, the model becomes less regularized, the training error will decrease since it becomes more powerful. As $lambda -> infinity$, the model becomes more regularized, the training error will increase becuase of the added term. The validation error will decrease at first as the model becomes more regularized, but after a certain point, the validation error will increase because the model is underfitting.
