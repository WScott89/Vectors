from cython cimport view

cdef Matrix _scalarMultiplication(Matrix mat1, double scalar):
    """Multiplies a matrix by a scalar value"""

    cdef int i, j

    new_elements = view.array(
        shape=(mat1.m, mat1.n),
        itemsize=sizeof(double),
        format="d"
    )  

    for i in range(mat1.m):
        for j in range(mat1.n):
            new_elements[i, j] = scalar * mat1.elements[i, j]

    return Matrix(mat1.m, mat1.n, new_elements)

cdef Matrix _matrixMultiplication(Matrix mat1, Matrix mat2):
    """Multiplies a matrix by another matrix"""

    cdef int i, j, k

    if mat1.n != mat2.m:
        raise DimensionError("Incompatible matrix dimensions")

    new_elements = view.array(
        shape=(mat1.m, mat2.n),
        itemsize=sizeof(double),
        format="d"
    )

    for i in range(mat1.m):
        for j in range(mat2.n):

            new_elements[i, j] = 0

            for k in range(mat1.n):
                new_elements[i, j] += (
                    mat1.elements[i, k] * mat2.elements[k, j]
                )

    return Matrix(mat1.m, mat2.n, new_elements)

class DimensionError(Exception):
    pass

cdef class Matrix:
    cdef int m
    cdef int n
    cdef double[:, :] elements

    def __init__(self, int m, int n, elements, flat_list=False):
        # Enters dimensions
        self.m = m
        self.n = n

        # Creates space for an m × n matrix
        self.elements = view.array(
            shape=(m, n),
            itemsize=sizeof(double),
            format="d"
        )

        # Enters elements into the matrix
        if flat_list:
            for i in range(m):
                for j in range(n):
                    self.elements[i, j] = elements[i * n + j]

        else:
            for i in range(m):
                for j in range(n):
                    self.elements[i, j] = elements[i, j]

    def __str__(self):
        return f"{self.elements[0, 0]} {self.elements[0, 1]}\n{self.elements[1, 0]} {self.elements[1, 1]}"

    def __add__(self, Matrix other):
        """Adds two matrices"""

        cdef int i, j

        # Checks that the matrices can be added
        if self.m != other.m or self.n != other.n:
            raise ValueError("Matrix dimensions must match")

        # Creates space for a new m x n matrix
        new_elements = view.array(
            shape=(self.m, self.n),
            itemsize=sizeof(double),
            format="d"
        )

        # Creates new matrix
        for i in range(self.m):
            for j in range(self.n):
                new_elements[i, j] = self.elements[i, j] + other.elements[i, j]

        return Matrix(self.m, self.n, new_elements)

    def __sub__(self, Matrix other):
        """Subtracts two matrices"""

        cdef int i, j

        # Checks that the matrices can be added
        if self.m != other.m or self.n != other.n:
            raise ValueError("Matrix dimensions must match")

        # Creates space for a new m x n matrix
        new_elements = view.array(
            shape=(self.m, self.n),
            itemsize=sizeof(double),
            format="d"
        )

        # Creates new matrix
        for i in range(self.m):
            for j in range(self.n):
                new_elements[i, j] = self.elements[i, j] - other.elements[i, j]

        return Matrix(self.m, self.n, new_elements)
    
    def __matmul__(self, other):
        """Performs either scalar or matrix multiplication on a matrix"""
        # For scalar multiplication
        if isinstance(other, (int, float)):
            return _scalarMultiplication(self, other)

        # For matrix multiplication
        elif isinstance(other, Matrix):
            try:
                return _matrixMultiplication(self, other)
            except DimensionError:
                raise DimensionError("Matrix dimensions are not compatible")
                
        else:
            raise TypeError("Matrix multiplication requires either another matrix or scalar value")

    def __rmatmul__(self, other):
        """Performs only scalar multiplication when first object does not have multiplication defined"""
        if isinstance(other, (int, float)):
            return _scalarMultiplication(self, other)
        
        else:
            raise TypeError("Matrix multiplication requires either another matrix or scalar value")

    def __pow__(self, int other):
        """Peforms exponentiation on a matrix"""
        cdef int i
        cdef Matrix result = self

        if self.m != self.n:
            raise DimensionError("Square matrices must be used for exponentiation")

        for i in range(1, other):
            result = _matrixMultiplication(result, self)

        return result

    def __eq__(self, other):
        """Checks if two matrices are equal"""

        cdef int i, j

        if not isinstance(other, Matrix):
            return False

        cdef Matrix mat2 = other

        if self.m != mat2.m:
            return False
        if self.n != mat2.n:
            return False

        for i in range(self.m):
            for j in range(self.n):

                if abs(self.elements[i, j] - mat2.elements[i, j]) > 1e-9:
                    return False

        return True

    def __ne__(self, other):
        """Checks if two matrices are equal"""

        cdef int i, j

        if not isinstance(other, Matrix):
            return True

        cdef Matrix mat2 = other

        if self.m != mat2.m:
            return True
        if self.n != mat2.n:
            return True

        for i in range(self.m):
            for j in range(self.n):

                if abs(self.elements[i, j] - mat2.elements[i, j]) > 1e-9:
                    return True

        return False
