@recipe function f(gp::GP, params, xtest)

    predictive = gp(xtest, params)

    linecolor   --> :blue
    seriestype  :=  :path
    ribbon      --> sqrt.(diag(cov(predictive)))
    
    mean(predictive)
end