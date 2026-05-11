! Função Fortran para calcular a raiz quadrada
function sqrt_func(x) result(y)
    implicit none
    real, intent(in) :: x
    real :: y
    
    if (x < 0.0) then
        y = -1.0  ! Retorna -1 para números negativos (erro)
    else
        y = sqrt(x)
    end if
end function sqrt_func

! Programa de exemplo para testar a função
program test_sqrt
    implicit none
    real :: valor, resultado
    external :: sqrt_func
    
    print *, "Digite um número para calcular a raiz quadrada:"
    read *, valor
    
    resultado = sqrt_func(valor)
    
    if (resultado < 0.0) then
        print *, "Erro: não é possível calcular a raiz quadrada de número negativo."
    else
        print *, "A raiz quadrada de ", valor, " é ", resultado
    end if
end program test_sqrt
