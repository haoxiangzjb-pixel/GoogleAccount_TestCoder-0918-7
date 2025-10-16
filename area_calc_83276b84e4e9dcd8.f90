program circle_area_calc
    implicit none
    real, parameter :: pi = 3.14159265
    real :: radius, area
    
    write(*,*) 'This program calculates the area of a circle.'
    write(*,*) 'Enter the radius of the circle:'
    read(*,*) radius
    
    area = pi * radius * radius
    
    write(*,*) 'The area of the circle with radius', radius, 'is', area
    
end program circle_area_calc