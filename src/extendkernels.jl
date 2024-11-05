struct ProductKernel{T1,T2} <: AbstractKernel
    k₁::T1
    k₂::T2    
end

function (k::ProductKernel)(x,y; θ) 
    
    k.k₁(x,y; θ = θ[1:numparams(k.k₁)]) * k.k₂(x,y; θ = θ[1+numparams(k.k₂):end])

end


numparams(k::ProductKernel) = numparams(k.k₁) + numparams(k.k₂)

Base.:*(k₁, k₂) = ProductKernel(k₁, k₂)