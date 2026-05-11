! Função Fortran para calcular a raiz quadrada
module sqrt_module
    implicit none
contains
    function calculate_sqrt(x) result(sqrt_result)
        real, intent(in) :: x
        real :: sqrt_result
        
        if (x < 0.0) then
            print *, "Erro: Não é possível calcular raiz quadrada de número negativo"
            sqrt_result = -1.0
        else
            sqrt_result = sqrt(x)
        end if
    end function calculate_sqrt
end module sqrt_module

program main
    use sqrt_module
    implicit none
    real :: value, result
    
    value = 25.0
    result = calculate_sqrt(value)
    
    print *, "Raiz quadrada de ", value, " = ", result
end program main
