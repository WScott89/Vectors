from setuptools import setup # type: ignore
from Cython.Build import cythonize  # type: ignore

setup(
    name='Matrix',
    ext_modules=cythonize("src/matrix.pyx"),
)