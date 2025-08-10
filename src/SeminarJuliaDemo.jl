module SeminarJuliaDemo

    using LinearAlgebra, Distributions, Distances, RecipesBase 

    include("kernels.jl")
    
    include("GP.jl")
    
    include("plotting.jl")
    # include("sample.jl")
    
    export GP, evaluatekernel, loglikelihood, RBF, OU, numparams

    include("toydata.jl")
    # include("extendkernels.jl")

    export toydata
end
