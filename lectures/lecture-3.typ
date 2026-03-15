= Machine Learning Life Cycle
As mentioned in the overview section, development of a machine learning model has 4 stage. Each one of these stage require distinct procedures to follow:

== Learning Problem
The *Learning Problem* stage of the life cycle can be though of as preparation before designing the model. We will need to be answering three main questions to outline the model:
- *Target:* We must outline want type of phenomenon we are trying to predict in detail and what role the model plays in the prediction.
- *Objective:* After know what we are trying to predict, we now need a way to evaluate the accuracy of the model to be able to tweak and the model accordingly.
- *Data:* We must also assess the type and amount of data we can work with as well as how we are going to represent that data. We previously covered that data can be represented as a vector.

== Understanding  the Data
Even though we know we can represent data as a vector, the specifics of what the vector contains is tackled on a case by case basis. We must consist how much data we have and how many features we can decipher *(Section 2.2)*. An option part of the matrix is the labels, which describes additional details such as the types of data, distribution, and outliers to name a few.

== Taxonomy of Machine Learning
We think of machine learning as three general problems: supervised learning, unsupervised learning, and reinforcement learning
#align(center)[
  #image("../images/taxonomy.png", height: 20%)
*Figure 4.1:* Taxonomy of Machine Learning
]
=== Supervised Learning
In supervised learning, the training data consists of examples of a functional relationship. It is the most common, fastest, and easiest learning model to implement but could be expensive.
=== Classification Problems
In classification, the labels are discrete classes. These describe labels are often "encoded" as numbers. There are two main types of classification: *Binary Classification* and *Multi-class Classification*:

=== Evaluate Models
The problem with machine learning is that the model could "learn" the task at hand but is unable to tackle more generalized inputs. This is analogous to the model memorizing the input-output pair. Generalization in machine learning is the ability of a model to perform well on new, unseen data sampled from the same distribution as its training data.

=== Train-Test Split
The train-test split is the standard technique we use to evaluate generalization in machine learning. We do this by shuffling the data, then splitting it into data we train the model on($approx 80%$) and what we test it on ($approx 20%$)\

*Note:*
- You should only use the test dataset once after developing and training the model.
- Why? If you use the test data to tune the model, the test data no longer measures generalization.

== Model Design
When designing the model, we want to create a function that makes our input to the desired output. This means that we need including the right features can help improve
model performance, whether synthetic or natural, and encode categorical features into appropriate numerical data. This is called *Features Engineering*, or the process of selecting and encoding input features from the raw features.

=== Encoding
One way of *Encoding Categorical Feature*, we could use a *One-Hot Encoding*, which takes a categorical feature and generates multiple binary features (one for each possible value) and assigns 1 to the feature column with the original value.

When working with text data, we use a *Bag-of-Words Encoding*. This encoder stores each word in the vocabulary as a separate column and the occurrence or count of that word is stored in each column:

When working with text data, we can think of it as 3 dimensional tensors, which produces a high dimensional vector representation of the image.
- *Flatten the Image Tensor:* Probably the most naïve representation but can be effective for smaller monochromatic images. (homework 1)
- *Transformations:* Color space and pixel normalization
- *Hand Craft Features:* Edge detectors, texture descriptors
- *Deep Learning Representations:* Use neural networks to learn embeddings

=== Machine Learning as a Function Approximation
As stated previously, mapping the input to the output can to conducted in two steps: *Featurization* and *Learned Function*.



