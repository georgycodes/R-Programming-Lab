data<-iris
x<-data[,1:4]
model<-hclust(dist(x),method = "ward.D")
plot(model,
     main = "Hierachical Clustering of iris",
     xlab="",
     sub="",
     cex=0.6)