module sqrt_module
    implicit none
contains
    function calculate_sqrt(x) result(res)
        real, intent(in) :: x
        real :: res
        
        if (x < 0.0) then
            print *, "Erro: nao e possivel calcular raiz quadrada de numero negativo"
            res = -1.0
        else
            res = sqrt(x)
        end if
    end function calculate_sqrt
end module sqrt_module

program main
    use sqrt_module
    implicit none
    
    real :: valor, resultado
    
    valor = 25.0
    resultado = calculate_sqrt(valor)
    
    print *, "A raiz quadrada de ", valor, " eh ", resultado
end program main
