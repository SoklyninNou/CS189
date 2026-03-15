== Normal Equation Edge Cases
*Ill-conditioning* describes problems or matrices where small changes in input data or parameters lead to large, unpredictable changes in the output or solution, making the problem sensitive to noise and difficult to solve accurately.

== Fixes to Normal Equation Edge Cases
=== Ridge Regression
We could add a regularizing variable, which adds $lambda$ to each Eigenvalue:
$
sigma_i^2 arrow.long.r sigma_i^2 + lambda
$

=== Laplacian
We have the Laplacian distribution:
$
X ~ "Laplace"(mu, b) arrow.long.double.r P(x) = 1/(2b) e^(-abs(x-mu)/b)
$

#align(center)[#text(size: 24pt)[Continue this....lazy]]'