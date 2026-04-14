function solve_linear_equation(a::Float64, b::Float64)::Union{Float64, String}
    # Resuelve la ecuación lineal ax + b = 0
    if a == 0.0
        if b == 0.0
            return "Infinitas soluciones"
        else
            return "No tiene solución"
        end
    end
    return -b / a
end
