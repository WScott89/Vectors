cdef class Matrix:
    cdef int m
    cdef int n
    cdef list elements

    def __init__(self, m, n, elements):
        # The matrix is a valid size
        if m < 0 or n < 0:
            raise ValueError("Matrix dimensions cannot be negative")

        if not isinstance(m, int) or not isinstance(m, int):
            raise ValueError("Matrix dimensions must be integers")

        # The matrix has the correct number of elements.
        if len(elements) != (m * n):
            raise IndexError(f"Too many elements supplied for an {m}x{n} matrix")

        self.m = m
        self.n = n
        self.elements = elements

    def __add__(self, other):
        """Adds two matrices"""
        # Checks a matrix is being added
        if not isinstance(other, Matrix):
            raise TypeError("Only matrices can be added together")

        # Checks that the matrices can be added
        if self.m != other.m or self.n != other.n:
            raise ValueError("Matrix dimensions must match")

        cdef int i
        cdef list new_elements = []

        for i in range(len(self.elements)):
            new_elements.append(self.elements[i] + other.elements[i])

        return Matrix(self.m, self.n, new_elements)

    def __sub__(self, other):
        """Subtracts two matrices"""
        # Checks a matrix is being subtracted
        if not isinstance(other, Matrix):
            raise TypeError("Only matrices can be subtracted from other matrices")

        # Checks that the matrices can be subtracted
        if self.m != other.m or self.n != other.n:
            raise ValueError("Matrix dimensions must match")

        cdef int i
        cdef list new_elements = []

        for i in range(len(self.elements)):
            new_elements.append(self.elements[i] - other.elements[i])

        return Matrix(self.m, self.n, new_elements)

    def __mul__(self, other):
        """Find the Frobenius inner product dot product between two matrices"""
        # Checks a matrix is being subtracted
        if not isinstance(other, Matrix):
            raise TypeError("Only matrices can be used to dot product other matrices")

        # Checks that the matrices can be subtracted
        if self.m != other.m or self.n != other.n:
            raise ValueError("Matrix dimensions must match")

        cdef int i
        cdef int total = 0

        for i in range(self.elements):
            total += self.elements[i] * other.elements[i]

        return total

    def __matmul__(self, other):
        """Either multiplies a matrix by another matrix or a scalar"""
        # For scalar multiplication
        if isinstance(other, int) or isinstance(other, float):
            cdef list new_elements = []

            for entry in self.elements:
                new_elements.append(other * entry)

            return Matrix(self.m, self.n, new_elements)



    


