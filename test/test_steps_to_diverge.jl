@testset "Steps to diverge" begin
    @test steps_to_diverge() == 3
    @test steps_to_diverge(c=0, max_steps=10) == 0
    @test @allocated(steps_to_diverge(z=1.1+4.4im, p=2+0.2im, c=-1+3.02im, max_steps=15)) == 0
end
