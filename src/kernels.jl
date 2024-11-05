abstract type AbstractKernel end

struct RBF <:AbstractKernel

end

function (a::RBF)(x, y; θ) 

    θ[1]^2*exp(-(x-y)^2 /  θ[2]^2)

end

struct OU <:AbstractKernel

end

function (a::OU)(x, y; θ) 

    θ[1]^2*exp(-norm(x-y) /  θ[2]^2)

end

numparams(::RBF) = 2

numparams(::OU) = 2

calculatecovariance(kernel, x, y, θ) = [kernel(xᵢ, yᵢ; θ) for xᵢ in x, yᵢ in y]

calculatecovariance(kernel, x, θ) = calculatecovariance(kernel, x, x, θ)

