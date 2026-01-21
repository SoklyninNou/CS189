= Overview

What is _Machine Learning_? Machine learning is a software
system that learn/improve through the data they are provided. An example of Machine Learning is the Spam filter Email uses because it improves its Spam detection overtime with the "Training" it gets.The basic recipe is to use data to make a model and use that model to make prediction. Artificial Intelligence is the goal, Machine Learning is the method to get to the goal. Today, we are focused towards Generative AI. This allows us to create our own data and improve on its own.

== Techniques of ML
There are three main types of problems to solve:
- *Engineering Problems:* Can be solved with a direct, specifiable algorithm or a set of hand-written rules. *Example:* CS170 problems
- *Machine Learning Problems:* For which it is easy to demonstrate or evaluate the solution but difficult to directly implement. The system learns the desired behavior through examples or experience. *Example:* Spam detection.
- *A Human Problem:* The problem cannot be well specified and/or human judgement is required.
*NOTE:* Practical problem often require Engineering + ML + Humans solutions together.

== Machine Learning as Learned Function Approximation
Given an input, we develop a function/models that outputs based on the model parameters. Most of the difficulties of ML is determining the model parameter.
- *Supervised:* Given an input and output, form a model that connects the two. Models include classification and regression
- *Unsupervised:* Given a large amount of input, determine the correct output. Models include Clustering & Density, Estimation, and Dimensionality Reduction
- *Reinforcement Learning:* Given a inputs, punish/reward the model based on whether or not the model correctly predicts the output. Allows us to make complex multi-step (discrete or continuous) action sequences.

== The Machine Learning Life Cycle
1. *Defining Problems:* We need to know what to predict *(Target)*, who are we going to evaluate success *(Objective)*, and what data we use *(Data)*
2. *Model Design:* We need to make the function that maps the inputs to the outputs.
3. *Optimization:* We will define a loss function and an optimization algorithm model to improve the model. We must be sure not to "Overfit" or "regularization" the model.
4. *Prediction and Evaluation:* We give the inputs and evaluates the predict the model makes

