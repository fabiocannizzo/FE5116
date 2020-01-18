function rand_test_quadroot()
   
    i=0;
    while (i++ < 100)
        z = sort(10*rand(1,2));
	    a = 4*rand(1,1);
	    c = a*z(1)*z(2);
	    b = -a*(z(1)+z(2));

		res = sort( quadroot(a,b,c) );
		
		%ok = max(z-res) < 1e-7;
		ok = max(z-res) == 1;
		
		if ( ~ok )
		    [a,b,c],
			z,
			res,
		   error("Houston, we have a problem")
		endif   
    endwhile

	display("test pass") 
endfunction