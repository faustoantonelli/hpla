program test_axpy
use iso_fortran_env, only: real64,
→
output_unit
use blas
implicit none
integer, parameter :: n = 10
real(real64) :: x64(n), y64(n),
→
alpha64
x64 = [1,2,3,4,5,6,7,8,9,10]
y64 = 0.0_real64
alpha64 = 2.0_real64
call axpy(alpha64, x64, y64)
write(output_unit,*) "Double Precision
→
AXPY Result:"
write(output_unit,*) y64
end program test_axpy
