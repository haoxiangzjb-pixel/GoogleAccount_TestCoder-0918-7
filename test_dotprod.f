C     Test program for the dot product subprogram
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
      INTEGER N
      REAL A(3), B(3), RESULT
      
      N = 3
      A(1) = 1.0
      A(2) = 2.0
      A(3) = 3.0
      
      B(1) = 4.0
      B(2) = 5.0
      B(3) = 6.0
      
      CALL DOT_PRODUCT(A, B, N, RESULT)
      
      PRINT *, 'Dot product result: ', RESULT
      
      STOP
      END
      
C     Subprogram to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT(A, B, N, RESULT)
      IMPLICIT NONE
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
      RESULT = 0.0
      DO I = 1, N
         RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END