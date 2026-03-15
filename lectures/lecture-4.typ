= Clustering with K-Mean
Remember that a type of Learning Problem is unsupervised. One method of tackling this problem is clustering, and the most common clustering is *K-Means Clustering*.

*K-Means Clustering* group related points and take the mean of each group as a point.

== Lloyd's Algorithm
*Input:* A collection of data point $DD = {x_1, ..., x_N}, "where" x_n in RR^D$\
*Output:* K cluster centers $mu_k in RR^D$ and an assignment $z_n in {1, ..., K}$ of each data point to one of the cluster center.

This means:
- $mu_k$ are model parameters of the model that fit the data.
- *K* is a hyper-parameter which we need to select
*Objective:* Each data point should be close to its assignment center.
$
display(arg min_(mu, z)sum_(n=0)^N norm(x_n - mu_z_n))_2^2
$
Assigns each point in a cluster to the nearest assignment center:
$
z = display(arg min_(mu)sum_(n=0)^N norm(x_n - mu_z_n))_2^2
$
Finds the best assignment center given the data points:
$
mu = display(arg min_(z)sum_(n=0)^N norm(x_n - mu_z_n))_2^2
$

This algorithm will always converge but it will not always be the global minimum, as it could be a local minima. To know when it converges, we check when the clusters assignments stop changing.

== Implementation of Lloyd's Algorithm
1. Make a function that initialize the assignments by choosing *K* points at random to be the initial cluster center $mu$.\
  `def compute_assignments(x, centers):
    distances = np.linalg.norm(x[:, np.newaxis] - centers, axis=2)
    return np.argmin(distances, axis=1)
    `
2. Make a function that assign each data point to the nearest cluster center.\
  `def update_centers(x, assignments, k):
    return np.array([x[assignments == i].mean(axis=0) for i in range(k)])`
3. We then update the cluster centers by computing the mean of all points assigned to each center.\
  `def update_centers(x, assignments, k):
    """Update centers based on the current assignments."""
    return np.array([x[assignments == i].mean(axis=0) for i in range(k)])`
#linebreak()

Putting this together, we get:\
`def k_means_clustering(x, k, max_iters=100):
    centers = initialize_centers(x, k)
    assignments_old = -np.ones(x.shape[0])
    soln_path = [centers]
    for _ in range(max_iters):
        assignments = compute_assignments(x, centers)
        centers = update_centers(x, assignments, k)
        soln_path.append(centers)
        if np.array_equal(assignments, assignments_old):
            break
        assignments_old = assignments
    return centers, assignments, soln_path
    `

== Initialization
The number of clusters we initially assignment is arbitrary. We want a *K* large enough to get more detail but small enough so we can extract data form it. There clusters can be though of as groups you what to manage.

We use the *Elbow Method* to get the right amount of cluster center. In other words, pick a point *K* where increasing it give diminishing return.

== Uncertainty
Machine Learning uses inference to make predictions. This is creates inherent uncertainty in our prediction as the machine do not truly understand the data. There are two types of uncertainty:\
- *Epistemic Uncertainty (Reducible)* – the systematic uncertainty that arises from a finite training dataset and our modeling process.
- *Aleatoric Uncertainty (Irreducible)* – the uncertainty that arises from observational noise in our training data.
To quantify this uncertainty, we need a probabilistic framework.

== Probability Review
*Joint Probability:* $P (X = x_i, Y = y_j)$ is the probability of the event $X = x_i "and" Y = y_j$.\
*Conditional Probability:* $P (Y = y_i bar X = x_j)$ We define the conditional probability as the chance of observing $Y = y_j$ given we observed $X = x_i$.\
- *Bayes Rule:* $P (X = x_i bar Y = y_j) = P (Y = y_i bar X = x_j) dot P (X = x_j)$
*Empirical Probability Distributions:* The probability the event by taking the number of appearance over the total number of trials.\
*Independent Random Variables:* Event $X "and" Y$ are independent $arrow.r.l.long$ $P (X, Y) = P (X) p(Y)$

*Independent and Identical Distributed:* $P(X_1, Y_1,..., X_N, Y_N) = display(product_(n=1)^N P(X_N, Y_N))$