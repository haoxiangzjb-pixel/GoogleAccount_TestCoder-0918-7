program leer_guardar_aleatorio
    implicit none
    integer, parameter :: max_datos = 100
    integer :: datos(max_datos)
    integer :: i, n_datos, io_status
    character(len=20) :: entrada_nombre = 'datos_entrada.txt'
    character(len=50) :: salida_nombre
    integer :: semilla
    
    ! Inicializar generador de números aleatorios
    call random_seed()
    
    ! Leer datos del archivo de entrada
    open(unit=10, file=entrada_nombre, status='old', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se puede abrir el archivo de entrada: ', entrada_nombre
        stop
    end if
    
    n_datos = 0
    do i = 1, max_datos
        read(10, *, iostat=io_status) datos(i)
        if (io_status /= 0) exit
        n_datos = n_datos + 1
    end do
    
    close(10)
    
    if (n_datos == 0) then
        print *, 'No se encontraron datos en el archivo de entrada'
        stop
    end if
    
    print *, 'Se leyeron', n_datos, 'datos del archivo'
    
    ! Generar nombre aleatorio para el archivo de salida
    call generar_nombre_aleatorio(salida_nombre)
    
    print *, 'Guardando datos en:', salida_nombre
    
    ! Escribir datos en el archivo de salida
    open(unit=20, file=salida_nombre, status='replace', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se puede crear el archivo de salida: ', salida_nombre
        stop
    end if
    
    do i = 1, n_datos
        write(20, *) datos(i)
    end do
    
    close(20)
    
    print *, 'Datos guardados exitosamente en el archivo:', salida_nombre

end program leer_guardar_aleatorio

subroutine generar_nombre_aleatorio(nombre)
    implicit none
    character(len=50), intent(out) :: nombre
    real :: r
    integer :: num_aleatorio
    
    call random_number(r)
    num_aleatorio = int(r * 100000)  ! Genera un número entre 0 y 99999
    write(nombre, '(A,I0,A)') 'salida_', num_aleatorio, '.txt'
    
end subroutine generar_nombre_aleatorio