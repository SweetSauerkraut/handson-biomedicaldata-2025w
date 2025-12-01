#' <details>
#' <summary style="font-size: 1.25em; margin-bottom: 30px;">
#' **The Basics**
#' </summary>

#'<div style="margin-left: 50px; margin-bottom: 30px;"> 
#'<details>
#' <summary style="font-size: 1.25em;">
#' **Installing/Loading packages**
#' </summary>
require(tidyverse)
require(pheatmap)
#' </details>

#' <details>
#' <summary style="font-size: 1.25em;">
#' **Variables**
#' </summary>
#' We now assign values to variables **a** and **b**
a <- 1
b <- 3

#' And ask R which kind of key data our new variables are, i.e. a **character** (=words), a **boolean** (= true or false), or a **double** (= a number):
typeof(a)
typeof(b)

#' We can also ask for the data structure or just ask R to give the values correspondent to each variable
str(a)
str(b)
a # = <code>print(a)</code>
b # = <code>print(b)</code>
#' </details>
#' 
#' <details>
#' <summary style="font-size: 1.25em;">
#' **Functions**
#' </summary>
#' We can apply a **sum** function to our variables in different ways:
sum(a,b)
a + b
sum(5,6)
#' Results from functions can be stored in new variables:
c <- sum(a,b)
(c <- sum(a,b))
#' We can then check the value for the new variable or use it for more functions
str(c)
sum(a,c)
#' Importantly, the sum function cannot be applied to characters.
#+ error=TRUE
a <- "abc"
b <- "hello"
sum(a,b)
typeof(a)
typeof(b)
str(a)
str(b)
#' We can transform them into **booleans**:
a <- TRUE
b <- FALSE
sum(a,b)
sum(a,a)
typeof(a)
typeof(b)
str(a)
str(b)
#' </details>

#' <details>
#' <summary style="font-size: 1.25em;">
#' **Vectors**
#' </summary>
#' We create a vector by creating a collection of individual values of only one type:
vec <- c(1,2,3,4,1,2,3)
#' For instance, we can say that the values 1, 2, 3, and 4 correspond to the first 4 letters of the alphabet by **assigning names**:
names(vec) <- LETTERS[1:4]
str(vec)
#' Even if we assigned characters to our values, R can still read them as numbers:
sum(vec)
mean(vec)
vec[2]
vec[3]
vec["A"]
vec[c("A", "D")]
#' The <code>**unique**</code> function returns the non-duplicate values in our vector
unique(vec)
#' With **X:Z** we can ask for values ranging from value "X" to value "Z"
1:10
-5:5
vec <- 10:1
vec[2:3]
#' Finally, we can create a vector of the letters **B,C,D**. The stopifnot() statement will test if this worked correctly.
your.vector <- LETTERS[2:4]
stopifnot(your.vector == c("B", "C", "D"))
str(your.vector)
#' </details>

#' <details>
#' <summary style="font-size: 1.25em;">
#' **Lists**
#' </summary>
#' We create a list by creating a collection of individual values of only one type:
list_x <- list("a", 1, "b", "xyz", TRUE)
str(list_x)
list_x[[1]]
str(list_x[[1]])
str(list_x[1])
list_x[[2]]
list_x[2:4]
str(list_x[2:4])

vec_x <- c("a", 1, "b", "xyz", TRUE)
#' Now R has converted all non-characters to characters:
str(vec_x) 
#' </details>

#' <details>
#' <summary style="font-size: 1.25em;">
#' **Loops and Conditions**
#' </summary>
for(x in 1:6){
  print(paste("x =", x))
  if(x > 3){
    print("...x is greater than three")  
  }
  if(x == 2){
    print("...x equals two")
  }
  if(x != 4){
    print("...x is not four")
  }
  if(x %% 2 == 0){
    print("...x is even")
  } else {
    print("...x is uneven")
  }
  if(x %in% c(3,5)){
    print("...x is three or five")
  }
  print("-------")
}
#' </details>
#' </div></details>

#' <details>
#' <summary style="font-size: 2.5em; font-weight: bold;">
#' **Matrices**
#' </summary>
#'<div style="margin-left: 50px; margin-bottom: 30px;"> 

#' <details>
#' <summary style="font-size: 1em; margin-bottom: 15px;">
#' **<code>Downloading data.RDF</code>**
#' </summary>
setwd("G:/My Drive/. PLUS/. MASTER Medical Biology/ALL COURSES/UE Hands-on Biomedical Data – Resources and Analysis Tools (4.5 ECTS)/Teil Fortelny")
m <- readRDS("data.RDS")
#'</details>

#'<div style="margin-left: 30px; margin-bottom: 15px;">
#' <details>
#' <summary style="font-size: 1.25em; font-weight: bold;">
#' **1.1) Subset the matrix to the first 30 rows and the first 10 columns. The stopifnot() statement will test if this worked correctly.**
#' </summary>
matrix.check <- m[1:30,1:10] # = m[rows X until Z, columns X until Z]
dim(matrix.check)
stopifnot(all(dim(matrix.check) == c(30,10)))
#' </details>
#'</div>

#' <details>
#' <summary style="font-size: 1em; margin-bottom: 15px;">
#' **<code>Subsetting to Liver_Fibroblasts only</code>**
#' </summary>
#'Now we get all columns that match the string <code>**"Liver_Fibroblasts"**</code>
grepl("Liver_Fibroblasts", colnames(m)) # searches for the pattern "Liver_Fibroblasts" in all column names of the matrix "m")
dim(m) # this yields 22055 rows and 230 columns
dim(m[, grepl("Liver_Fibroblasts", colnames(m))]) # when filtering by "Liver_Fibroblasts", we have only 20 columns

#' We can now subset the matrix by getting only the first 20 rows of <code>**"Liver_Fibroblasts"**</code> string
matrix2plot <- m[1:20, grepl("Liver_Fibroblasts", colnames(m))]

#' And rename the columns and rows of this new subset
colnames(matrix2plot) <- gsub("^Liver_Fibroblasts_(.+)_RNA_(\\d)$", "\\1_\\2", colnames(matrix2plot)) #deletes "Liver_Fibroblasts" and "RNA" from all column names of the new subset
row.names(matrix2plot) <- paste0("g", 1:nrow(matrix2plot)) #replaces the gene name by "g" + number of the row in this new subset
str(matrix2plot)
matrix2plot

#' Now we switch rows and columns using the <code>**t**</code> function:
t(matrix2plot)

dim(matrix2plot) # before transposing
dim(t(matrix2plot)) # after transposing
#' </details>

#'<div style="margin-left: 30px; margin-bottom: 15px;">
#' <details>
#' <summary style="font-size: 1.25em; font-weight: bold;">
#' **Calculate Spearman correlation**
#' </summary>
#'<div style="width: 48%; float: left;">
cMT_before <- cor(matrix2plot, method="spearman")
head(cMT_before)
pheatmap(cMT_before)
#'</div>
#'<div style="width: 48%; float: right;">
cMT_after <- cor(matrix2plot, method="spearman")
diag(cMT_after) <- NA  # removes the diagonal "1"s from the heatmap - they are uninformative
pheatmap(cMT_after)
#'</div>
#'<div style="clear: both;"></div>
#' </details>
#'</div>

#'</div>
#' </details>

#' <details>
#' <summary style="font-size: 2.5em; font-weight: bold;">
#' **Data Frames and dplyr**
#' </summary>
#'<div style="margin-left: 50px; margin-bottom: 30px;">
#'
#' <details>
#' <summary style="font-size: 1em;">
#' **<code>Loading the starwars subset</code>**
#' </summary>
starwars
str(starwars$name)
stopifnot(length(unique(starwars$name))==nrow(starwars))

#' We only keep columns that are not of the type <code>**list**</code> and convert the table to a **data frame**:
sw <- starwars |>
  select(where(function(x) !is.list(x))) |>
  as.data.frame()

#' To count the number of rows corresponding to each variable "homeworld"
sw |> count(homeworld)

#' To extract the first name from the first column and add it to a new column called "first name"
sw <- sw |> 
  mutate(firstname = str_remove(name, " .+$"))  
#'</details>

#' <details>
#' <summary style="font-size: 1.25em; font-weight: bold; margin-bottom: 15px;">
#' **1.2) Assess the gender balance of this table, using count() and gender. Report the code and result in your protocol. **
#' </summary>
sw |> count(sex)
#' </details>

#' <details>
#' <summary style="font-size: 1.25em; font-weight: bold; margin-bottom: 15px;">
#' **1.3) Count the number of characters by their skin_color and then run a given code What is the difference between the two approaches to count by skin color?**
#' </summary>
#'<div style="width: 48%; float: left;">
#' **Counting characters by <code>skin_color</code> using <code>count()</code>**
#' This counts characters by skin color combination - characters with only blue + white skin will be counted separately than those with blue skin or white skin only.
sw |> count(skin_color)
#'</div>

#'<div style="width: 48%; float: right;">
#' **Running the provided code with more functions**
#' This will disregard color combinations and count the amount of characters with each skin color
sw |>
  pull("skin_color") |> # gets "skin_color" variables
  str_split(", ") |> # splits variables separated by a comma
  unlist() |> # flattens all variables into a vector
  table() |> # combines it again into a table
  sort() # sort the elements from the vector alphabetically and gives the amount of characters (rows) per variable
#'</div>
#'<div style="clear: both;"></div>
#' </details>

#' <details>
#' <summary style="font-size: 1.25em; font-weight: bold; margin-bottom: 15px;">
#' **1.4) Who is taller than 2m?**
#' </summary>
sw |>
  filter(height > 200) |>
  pull(name)
#' </details>

#' <details>
#' <summary style="font-size: 1.25em; font-weight: bold; margin-bottom: 15px;">
#' **1.5) Now let's take a detailed look at filters and conditions. What is the difference between these 3 approaches?**
#' </summary>
#' + **Approaches 1 and 2** yield the same filter, returning only rows where both conditions (**male** characters with **blond** hair) are <code>**TRUE**</code>. 
#' + **Approach 3**, on the other hand, keeps rows where **only one of the conditions are true**.
#'
#' <div style="display: flex; justify-content: space-between;">
#'
#' <div style="width: 32%;">
#' **Approach 1:**
 starwars |>
   filter(hair_color == "blond") |>
   filter(sex == "male")
#' </div>
#'
#' <div style="width: 32%;">
#' **Approach 2:**
 starwars |>
   filter(hair_color == "blond" & sex == "male")
#' </div>
#'
#' <div style="width: 32%;">
#' **Approach 3:**
 starwars |>
   filter(hair_color == "blond" | sex == "male")
#' </div>
#'
#' </div>
#' </details>


#' <details>
#' <summary style="font-size: 1.25em; font-weight: bold; margin-bottom: 15px;">
#' **Calculating BMI (<code>mass/(height/100)^2</code>) for all characters:**
#' </summary>
sw <- sw %>%
  mutate(bmi = mass / (height/100)^2)

#' **Visualizing distribution of BMI:**
quantile(sw$bmi, na.rm = TRUE) # Using the $ operator

quantile(sw[["bmi"]], na.rm = TRUE) # Using double brackets [[ ]]

quantile(pull(sw, "bmi"), na.rm = TRUE) # Using pull() from dplyr
#' </details>
#' </div></details>

#' <details>
#' <summary style="font-size: 2.5em; font-weight: bold;">
#' **Plotting**
#' </summary>
#'<div style="margin-left: 50px; margin-bottom: 30px;">
#' Insert the following plot with the following modifications:
px <- ggplot(sw, aes(x=mass, y=height))
px + geom_hex()

#' <details>
#' <summary style="font-size: 1.25em; font-weight: bold; margin-bottom: 15px;">
#' **1.6) Add text labels to the points:**
#' </summary>
#'<div style="width: 48%; float: left;">
#' + Add <code>**geom_text()**</code> to the plot in addition to geom_point().
#' + Modify geom_text() to **only plot label characters with a mass greater than 1000**. 
#' + Modify the **color** and **shape** of geom_point
plot1.6 <- ggplot(sw, aes(x=mass, y=height))+ 
  geom_point(color = '#537C8E', shape = 18) +
  geom_text(
    data = subset(sw, mass > 1000),
    aes(label = firstname), 
    vjust = -0.5, hjust = 0.5) +
  theme_bw()
#'</div>
#'<div style="width: 48%; float: right;">
plot1.6
#'</div>
#'<div style="clear:both;"></div>
#' </details>

#' <details>
#' <summary style="font-size: 1.25em; font-weight: bold; margin-bottom: 15px;">
#' **1.7) Plot the distribution of height:**
#' </summary>

#'<div style="display: flex; justify-content: space-between;">
#'
#'<div style="width: 32%;">
#'First use <code>**geom_histogram()**</code> to plot a histogram of the **height**
plot1.7_hist <- ggplot(sw, aes(x=height))+ 
  geom_histogram()
plot1.7_hist
#' </div>

#'<div style="width: 32%;">
#'Second use <code>**geom_density()**</code>
plot1.7_dens <- ggplot(sw, aes(x=height))+ 
  geom_density()
plot1.7_dens
#' </div>

#'<div style="width: 32%;">
#'Third use the empirical cumulative distribution function <code>**stat_ecdf()**</code>.
plot1.7_ecdf <- ggplot(sw, aes(x = height)) + 
  stat_ecdf()
plot1.7_ecdf
#'</div>
#'</div>
#'  
#' Histogram and density plots can be displayed together since they share the same Y-scale...: 
ggplot(sw, aes(x = height)) +
  geom_histogram(aes(y = ..density..), binwidth = 10, fill = "lightblue", color = "black") +
  geom_density(color = "red")

#' .. but ECDF is better displayed in a separate plot
#' </details>

#' <details>
#' <summary style="font-size: 1.25em; font-weight: bold; margin-bottom: 15px;">
#' **1.8) Modify the plot to add facets on the columns based on gender using the function <code>facet_grid()</code>. Remove the extra white space by change the space and scales parameters.**
#' </summary>

sw |> 
  group_by(gender) |>
  slice_max(bmi, n = 3) |>
  ggplot(aes(x=fct_reorder(firstname, bmi), y=bmi, fill=gender)) + 
  geom_bar(stat="identity") + 
  facet_grid(. ~ gender, scales = "free_x", space = "free") +
  labs(x = "Firstname", y = "BMI") +
  theme_minimal()
#' </details>
#' </details>

#'<details>
#'<summary style="font-size: 2.5em; font-weight: bold;">
#' **Factors**
#'</summary>
#'<div style="margin-left: 50px; margin-bottom: 30px;">

#'Factors are **vectors with an order**.
#'<details>
#' <summary style="font-size: 1.25em; font-weight: bold; margin-bottom: 15px;">
#' **1.9) Correct the code to show the violin plot with the males in the first violin and the females in the second one.**
#' </summary>

#'<div style="width: 48%; float: left;">
#'If I want the violin plot with **males** first:
sw |>
  filter(sex %in% c("male", "female")) |>
  mutate(sex = factor(sex, levels = c("male", "female"))) |> # convert vectors to factors and change the order of the levels to male first
  ggplot(aes(x = sex, y = height)) +
  geom_violin()
#'</div>

#'<div style="width: 48%; float: right;">
#'If I want the violin plot with **females** first:
sw |>
  filter(sex %in% c("male", "female")) |>
  mutate(sex = factor(sex, levels = c("female", "male"))) |> # convert vectors to factors and change the order of the levels to male first
  ggplot(aes(x = sex, y = height)) +
  geom_violin()
#'</div>
#'<div style="clear: both;"></div>
#'</div>
#'</details>

#' <details>
#' <summary style="font-size: 2.5em; font-weight: bold;">
#' **Downloading data and metadata with GSE148118**
#' </summary>
#'<div style="margin-left: 50px; margin-bottom: 30px;">

#' <details>
#' <summary style="font-size: 1em; font-weight: bold;">
#' **<code>Loading packages:</code>**
#' </summary>
require(gemma.R)
require(tidyverse)
#' </details>

#' <details>
#' <summary style="font-size: 1.25em; font-weight: bold; margin-bottom: 15px;">
#' **1.10) Run the code above for this dataset and then report the identified dataset (number of samples and conditions) you find.**
#' </summary>
gse <- "GSE148118"
metadata <- get_dataset_samples(gse) |>
  make_design('text') |> 
  select(-factorValues)

#' Download the expression data:
e <- get_dataset_processed_expression(gse)
colnames(e)
e <- as.data.frame(e)

#' From the obtained metadata we make a matrix with sample names as columns and gene symbols as rows:
dataMT <- as.matrix(e[,row.names(metadata)])
row.names(dataMT) <- e$GeneSymbol
boxplot(dataMT, las=2)

#'> There are 6 samples in 2 conditions: **Homozygous negative  TP53 [human] tumor protein p53** and **wild type genotype**
view(metadata)
#' </details>
#'</div>
#' </details>