cmake_minimum_required(3.28)
project(objblas LANGUAGES Fortran)
find_package(BLAS REQUIRED)

add_library(objblas src/blas.f90)
target_link_libraries(objblas PUBLIC BLAS::BLAS)
