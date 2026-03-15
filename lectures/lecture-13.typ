== Momentum
*Momentum* can be used improve convergence in these settings by accumulating common update directions:
$
Delta w_(tau - 1) = -eta nabla E(w_(tau - 1)) + mu w_(tau - 2)\
w_(tau) = w_(tau - 1) + Delta w_(tau - 1)\
$
Where $0 < mu < 1 "is the momentum hyperparameter"$\
We now need to maintain the previous $w_(tau - 2)$ update direction.\
*Intuition:* The solution “picks up speed” along the direction of
repeated updates.\
\
The momentum hyper-parameter adjusts the learning rate of the change function based on the oscillation caused by the learning rate.\
*Case 1:* In directions that are relatively flat, very little change (Constant $nabla E$)
$
Delta w_(infinity) &= - eta nabla E(- eta nabla E(dots))\
&= - eta nabla E(1 + mu + mu^2 + mu^3 + dots)\
&= -(eta/(1-mu))nabla E
$
The momentum parameter $mu$ increases the effective learning rate since $eta <= (eta/(1-mu))$\

*Case 2:* In directions that are steep, large changes (alternating signs)
$
Delta w_(infinity) &= - eta nabla E + mu (- eta (- nabla E) + mu(eta nabla E + mu(dots))\
&= - eta nabla E(1 - mu + mu^2 - mu^3 + dots)\
&= -(eta/(1+mu))nabla E
$
The momentum parameter $mu$ decrease the effective learning rate since $eta >= (eta/(1+mu))$\

== Learning Rate Schedules
A larger initial learning rate can accelerate convergence but to ensure
convergence we often reduce the learning rate across iterations.\
*Linear Schedule:* interpolates between $eta_"start"$ and $eta_"end"$ over T iterations.
$
eta_T = (1-tau/T) eta_"start" + (tau/T)eta_"end"
$
*Power-law Schedule:* (most common) with $eta_"start"$, $s$, and $c$ hyper-parameters