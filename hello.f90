program hello
	use, intrinsic :: iso_fortran_env, 
		only: output_unit
	write (output_unit, '("Hello, world!")')
end program hello