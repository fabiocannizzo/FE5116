function rand_test_quadroot()

    for i=1:100
        % random roots in [-5,5]; sort so z(1)<=z(2)
        z = sort(10 * (rand(1,2) - 0.5));
        % random leading coefficient in [1,4]
        a = 1 + 3*rand(1,1);

        % knowing a(x-z1)(x-z2) = ax^2 + bx + c, expand to get b and c
        b = -a*(z(1)+z(2));
        c =  a* z(1)*z(2);

        % solve and sort for comparison
        res = sort(quadroot(a,b,c));

        % floating-point arithmetic introduces rounding errors, so exact
        % equality (z==res) would often fail; use a tolerance instead
        ok = min(abs(z-res) < 1e-12) == 1;
        %ok = min(z==res) == 1;  % this would fail

        if (~ok)  % if there is an error, print info and stop
            coefficients=[a,b,c]
            expected=z
            got=res
            difference=z-res
            error('something wrong')
        end
    end

    disp('test pass')
end
