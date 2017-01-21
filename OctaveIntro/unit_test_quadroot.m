function unit_test_quadroot()
   
    res1 = min(quadroot(1,0,-4) == [2,-2]);
    res2 = min(quadroot(1,-3,2) == [2,1]);
   
    if ( res1 == 0 || res2 == 0 )
	    error("test failed")
    else
	    display("test pass")
    endif
endfunction