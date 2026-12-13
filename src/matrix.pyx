from cython cimport view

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
        # Checks a matrix is being added
        if not isinstance(other, Matrix):
            raise TypeError("Only matrices can be added together")

        # Checks that the matrices can be added
        if self.m != other.m or self.n != other.n:
            raise ValueError("Matrix dimensions must match")

        cdef int i
        cdef int j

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
        """Adds two matrices"""
        # Checks a matrix is being added
        if not isinstance(other, Matrix):
            raise TypeError("Only a matrix can be subtracted from another matrix")

        # Checks that the matrices can be added
        if self.m != other.m or self.n != other.n:
            raise ValueError("Matrix dimensions must match")

        cdef int i
        cdef int j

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
    
    


