module blas
	use iso_fortran_env, only: real64, real32
	implicit none

interface axpy
module procedure daxpy_blas
! Other data types procedures
end interface axpy
public :: axpy

	contains

subroutine daxpy_blas(alpha, x, y, incx, incy)
use iso_fortran_env, only: real64
implicit none
real(real64), intent(in) :: alpha
real(real64), intent(in) :: x(:)
real(real64), intent(inout) :: y(:)
integer, intent(in), optional :: incx, incy
! Local variables
integer :: incx_, incy_
incx_ = 1
incy_ = 1
if (present(incx)) incx_ = incx
if (present(incy)) incy_ = incy
call daxpy(size(x),alpha,x,incx_,y,incy_)
end subroutine daxpy_blas

end module blas
