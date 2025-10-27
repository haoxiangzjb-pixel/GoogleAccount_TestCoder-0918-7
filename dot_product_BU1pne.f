C     Subroutine to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(N, A, B, RESULT)
      IMPLICIT NONE
      
C     Input parameters
      INTEGER N                    ! Size of vectors
      REAL A(N)                    ! First vector
      REAL B(N)                    ! Second vector
      REAL RESULT                  ! Result of dot product
      
C     Local variables
      INTEGER I                    ! Loop index
      REAL SUM                     ! Temporary sum
      
C     Initialize sum
      SUM = 0.0
      
C     Calculate dot product
      DO I = 1, N
        SUM = SUM + A(I) * B(I)
      ENDDO
      
C     Store result
      RESULT = SUM
      
      RETURN
      END
      
C     Example program to demonstrate the subroutine
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
      
      INTEGER, PARAMETER :: N = 3
      REAL A(N), B(N), RESULT
      
C     Initialize test vectors
      A(1) = 1.0
      A(2) = 2.0
      A(3) = 3.0
      
      B(1) = 4.0
      B(2) = 5.0
      B(3) = 6.0
      
C     Call the subroutine
      CALL DOT_PRODUCT_VEC(N, A, B, RESULT)
      
C     Print the result
      PRINT *, 'Dot product of vectors A and B is:', RESULT
      
      STOP
      END