do i = 1, 1000
elapsed_time = 0.0
t1 = omp_get_wtime() ! Start timer
!$omp parallel do shared(x, y, alpha) private(j) schedule(static)
do j = 1, n
y(j) = alpha * x(j) + y(j)
end do
!$omp end parallel do
t2 = omp_get_wtime() ! Stop timer
elapsed_time = elapsed_time + (t2 - t1)
end do
