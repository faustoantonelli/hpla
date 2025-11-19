program axpy_opm_example
use iso_fortran_env, only: int64, real64, output_unit
use omp_lib
implicit none
integer(kind=int64), parameter :: n = 5
real(kind=real64) :: x(n), y(n), alpha
integer(kind=int64) :: i
! Initialize the vectors and scalar
x = [1.0, 2.0, 3.0, 4.0, 5.0]
y = [10.0, 20.0, 30.0, 40.0, 50.0]
alpha = 2.0
! Write the OpenMP directive to parallelize the for loop
!$omp parallel do
do i = 1, n
y(i) = y(i) + alpha * x(i)
end do
!$omp end parallel do
! Print the result
write(output_unit, '("Resulting vector y:")')
do i = 1, n
write(output_unit, '(F6.2)', advance='no') y(i)
end do
write(output_unit, '("")')
! Return
return
end program axpy_opm_example
