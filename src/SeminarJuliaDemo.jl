module SeminarJuliaDemo

    using LinearAlgebra, Distributions, RecipesBase#, MLJBase, MLJModelInterface 

    include("kernels.jl")
    include("GP.jl")
    include("plotting.jl")
    
    export GP, loglikelihood, RBF, OU, numparams

    include("toydata.jl")
    include("extendkernels.jl")

    export toydata
end
