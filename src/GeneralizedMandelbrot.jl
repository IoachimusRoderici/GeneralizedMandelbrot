module GeneralizedMandelbrot

mandelbrot_next(z, c, p) = z^p + c
export mandelbrot_next

"""
Return the amount of steps that it takes for `norm(mandelbrot_next(z, c, p))` to
be grater than `max_norm`, or 0 if that condition is not reached after
`max_steps`.
"""
function steps_to_diverge(;z=0.0+0.0im, c=1, p=2, norm=abs, max_norm=2.0, max_steps=1000) :: UInt
    n:: UInt = 0
    while true
        z = mandelbrot_next(z, c, p)
        n += 1
        if norm(z) > max_norm; return n end
        if n == max_steps; return 0 end
    end
end
export steps_to_diverge

end # module GeneralizedMandelbrot
