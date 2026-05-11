! Função Fortran para calcular a raiz quadrada
module sqrt_module
    implicit none
contains
    function sqrt_func(x) result(res)
        real, intent(in) :: x
        real :: res
        
        if (x < 0.0) then
            res = -1.0  ! Retorna -1 para entradas negativas (erro)
        else
            res = sqrt(x)
        end if
    end function sqrt_func
end module sqrt_module

! Programa de teste
program test_sqrt
    use sqrt_module
    implicit none
    
    real :: valor, resultado
    
    valor = 25.0
    resultado = sqrt_func(valor)
    print *, 'Raiz quadrada de ', valor, ' = ', resultado
    
    valor = 2.0
    resultado = sqrt_func(valor)
    print *, 'Raiz quadrada de ', valor, ' = ', resultado
    
    valor = -4.0
    resultado = sqrt_func(valor)
    print *, 'Raiz quadrada de ', valor, ' = ', resultado
    
end program test_sqrt
