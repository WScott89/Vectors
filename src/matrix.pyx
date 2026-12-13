from cython cimport view

cdef class Matrix:
    cdef int m
    cdef int n
    cdef double[:, :] elements

    def __init__(self, int m, int n, elements):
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
        for i in range(m):
            for j in range(n):
                self.elements[i, j] = elements[i * n + j]

    def __str__(self):
        return f"{self.elements[0, 0]} {self.elements[0, 1]}\n{self.elements[1, 0]} {self.elements[1, 1]}"


    


