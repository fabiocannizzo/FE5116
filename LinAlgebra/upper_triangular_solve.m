function X=upper_triangular_solve(A, B)
    n = rows(A);
    m = columns(B);
    assert(n == columns(A) && n == rows(A), "inconsistent matrix dimensions");
    X = B;
    X(n,:) /= A(n,n);
    for r=n-1:-1:1,
        X(r,:) = (B(r,:) - A(r,r+1:end) * X(r+1:end,:) ) / A(r,r);
    endfor
endfunction