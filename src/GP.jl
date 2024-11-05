struct GP{T1, T2<:AbstractKernel}

    x::T1
    y::T1
    kernel::T2

end

function GP(;x = x, y = y, kernel = kernel)

    GP(x, y, kernel)

end

function loglikelihood(gp::GP, params)

    θ, σ = params[1:2], params[3]

    K = calculatecovariance(gp.kernel, gp.x, θ) + σ^2*I + 1e-8*I# add jitter

    N = length(gp.x)

    logpdf(MvNormal(zeros(N), K), gp.y)

end

function (gp::GP)(params, xtest)

    θ, σ = params[1:2], params[3]

    K = calculatecovariance(gp.kernel, gp.x, θ) + σ^2*I + 1e-8*I# add jitter

    K⭑ = calculatecovariance(gp.kernel, xtest, gp.x, θ)

    K⭑⭑ = calculatecovariance(gp.kernel, xtest, xtest, θ)

    μpred = K⭑*(K\gp.y)
    
    Σpred =  Symmetric(K⭑⭑ - K⭑*(K\K⭑')) + 1e-8*I

    MvNormal(μpred, Σpred)

end

