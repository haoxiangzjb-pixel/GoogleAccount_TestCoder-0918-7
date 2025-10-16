C     Fortran子程序计算向量点积
      SUBROUTINE DOT_PRODUCT_VEC(N, A, B, RESULT)
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END
      
C     示例程序，演示如何使用子程序
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 5)
      REAL A(N), B(N), RESULT
      INTEGER I
      
C     初始化向量A和B
      DO I = 1, N
        A(I) = I * 1.0
        B(I) = I * 2.0
      END DO
      
C     调用子程序计算点积
      CALL DOT_PRODUCT_VEC(N, A, B, RESULT)
      
C     输出结果
      PRINT *, 'Vector A: '
      DO I = 1, N
        PRINT *, A(I)
      END DO
      
      PRINT *, 'Vector B: '
      DO I = 1, N
        PRINT *, B(I)
      END DO
      
      PRINT *, 'Dot Product: ', RESULT
      
      STOP
      END