= Why Data?
Data is the foundation of machine learning. Every model begins and ends with data and it’s the raw material for training and evaluation. Therefore, the quality of our data determines the accuracy of our model.

== Pandas Review
_Pandas_ is a tool used to arrange and manipulate data in a tabular format. There 3 data types in _pandas_:
- *Index:* the label of each row specifying the row.
- *Series:* An one-dimensional array of a label and its elements. It's components are:
  - Values: The data stored
  - Index: the label associated with each data point
- *Data Frames:* In pandas, tables are referred to as Data Frames, it's a collection of _Series_ objects.
*Ways to Create a Data Frame:*
- *Reading a CSV file:* You could use  to read from a comma separated value file and pass it into a data frame.
  - `pd.read_csv(path, index_col)`
- *Using a List and Column Name(s):* This is a manual way where you insert each individual rows and columns of the data frame.
  - `pd.DataFrame(row_lst, columns = col_string)`
- *From a Dictionary:* Uses key-value pairs where the key is the column and the value is the row
  - `pd.DataFrame({key:value}, {key:value}, ...)`
- *From a Series:* Similar to key-value pair, we set a key to be the column and a series to be the correspond row
  - `pd.DataFrame({key:s_a, key:s_b, ...})`

== Exploring Data Frames
Understanding the structure and content of Data Frame is an
essential first step in data analysis. 

=== Data Frame Overview
Here are some methods to get a quick overview of Data Frame:
- `head(n)`: Displays first n rows
- `tail(n)`: Displays last n rows
- `shape()`: Returns the number of rows and columns of the data frame
- `size()`: Returns the total number of elements, $r times c$, of the data frame.
- `info()`: 
- `describe()`: 
- `sample(n, replace=bool)`: Randomly choose n rows, with or without replacement
- `value_counts()`:  Counts the number of occurrences of each unique value in a Series.
- `unique()`: Returns an array of every unique value in a Series.

=== Extraction From a Data Frame
- Integer-based Extraction: Returns a data frame which satisfies the index specifications. Arguments can be a list, slice, or, a single value
- Label-based Extraction: Returns a data frame based on the labels/columns given. Arguments can be a list, slice, or, a single value or boolean array, which returns all entries that satisfies the condition
- Context-Dependent Selection: In content dependent selection, the context "[]" is considered. The argument must be:
  - A slice of row numbers
  - A list of column labels
  - A single column label
  - A boolean array

== Data Frame Modification
- *Adding a new column:* `df[label] = lst` or `df[l1] = df[l2] * 0.1`
- *Dropping columns:*
  - `df.drop(columns=[label], inplace=bool)` or  `df = df.drop(columns=[label])`
- *Sorting:*
  - Single column: `df.sort_values(by='Column', ascending=True)`
  - Multiple columns: `df.sort_values(by=['Col1', 'Col2'], ascending=[True, False])`

== Handling Missing Values
Missing values are common in practical use. Therefore, we need to be able to traverse the data without interference from the null values.

`df_missing.isnull()`: Detects if the data is a null value\
`df_missing.dropna()`: Removes null values\
`df_missing.fillna()`: Fills null values with zeros\

== Aggregating Data in _pandas_
We can perform mathematical aggregation on the data by applying the aggregation function onto the columns. This can also be done in groups, which can be done with `.groupby(label)`. \
*Example:*\

#image("../images/groupby.png")
#align(center)[*Figure 1.1:* Data grouping]\

As Shown in fig 1, the data frame is first split into the the corresponding groups. The aggregation function is then applied onto each group individually. Finally, it returns a data frame where the groups are the new indices and the resulting aggregate value as the data.

== Pivot Tables
If we group multiple columns at once, we could create a pivot table which would match the groupings with the corresponding aggregation data. This summarizes large amounts of data by grouping, counting, or other aggregation methods.

*Example:* `augmented_df.groupby(['Type', 'Campus'])[['Height']].agg('max')`
- `.groupby(['Type', 'Campus'])`: Groups the data frame by the 'Type' and 'Campus' columns. Each unique combination of 'Type' and 'Campus' will form a group.
- `[['Height']]`: Selects only the 'Height' column, the double brackets to keep it as a data frame, not a Series.
- `.agg('max')`: Applies the aggregation function 'max' to each group, finding the maximum Height in each group.
This results in the below pivot table:
#align(center)[
  #image("../images/pivot-table.png", height: 20%)
  *Figure 1.2:* Pivot table
]

== Joining Tables
Lets assume we have two tables which describes different phenomenons. We might want to see a correlation between two data points. We can do this by joining the two table on a certain label. There are two types of table joining:
- *Inner Join:* Joins the table where the two data points match, dropping any rows which doesn't have a matching data point on the other table.
- *Outer Join:* Joins the table where the two data points match, replace any rows which doesn't have a matching data point on the other table with a null value.