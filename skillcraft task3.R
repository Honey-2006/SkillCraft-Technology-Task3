
> file.remove("bank.csv")
[1] TRUE
> list.files()
[1] "desktop.ini"
> df <- data.frame(
+   age = c(30, 40, 50, 28, 35),
+   job = c("admin", "services", "technician", "management", "admin"),
+   balance = c(1000, 1500, 300, 2000, 500),
+   housing = c("yes", "no", "yes", "yes", "no"),
+   y = c("no", "yes", "no", "yes", "no")
+ )
> 
> write.csv(df, "bank.csv", row.names = FALSE)
> df<-read.csv("bank.csv")
> colnames(df)
[1] "age"     "job"     "balance" "housing" "y"      
> df$f<-as.factor(df$y)
> set.seed(123)
> n <- nrow(df)
> 
> train_index <- sample(1:n, size = 0.8 * n)
> 
> train <- df[train_index, ]
> test  <- df[-train_index, ]
> library(rpart)
> library(rpart.plot)
> 
> model <- rpart(y ~ ., data = train, method = "class")
> rpart.plot(model)
> pred <- predict(model, test, type = "class")
> 
> accuracy <- mean(pred == test$y)
> print(accuracy)
[1] 1
> 
