function rand_test_quadroot()

	for i=1:100
		z = sort(10 * (rand(1,2) - 0.5)); % testing roots in [-5, 5]
		a = 4*rand(1,1);
		c = a*z(1)*z(2);
		b = -a*(z(1)+z(2));

		res = sort( quadroot(a,b,c) );

        % if we check for equality, it always fail
		ok = min(abs(z-res) < 1e-7) == 1;
		% ok = min(z==res) == 1;

		if ( ~ok )
			coeff=[a,b,c]
			original=z
			computed=res
            diff=z-res
		    error('something wrong')
        end
	end

	disp('test pass')
end