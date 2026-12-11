
cdef class Matrix:
    cdef int m
    cdef int n
    cdef list elements

    def __init__(self, m, n, elements):
        # The matrix is a valid size
        if m < 0 or n < 0:
            raise ValueError("Matrix dimensions cannot be negative")

        # The matrix has the correct number of elements.
        if len(elements) != (m * n):
            raise IndexError(f"Too many elements supplied for an {m}x{n} matrix")

        self.m = m
        self.n = n
        self.elements = elements

    def __add__(self, other):
        # Checks a matrix is being added
        if not isinstance(other, Matrix):
            raise TypeError("Only matrices can be added together")

        # Checks that the matrices can be added
        if self.m != other.m or self.n != other.n:
            raise ValueError("Matrix dimensions must match")

        cdef int i
        cdef list new_elements = []

        for i in range(self.elements):
            new_elements.append(self.elements[i] + other.elements[i])

        return Matrix(self.m, self.n, new_elements)

    


