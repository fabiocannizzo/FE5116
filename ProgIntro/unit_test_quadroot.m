function unit_test_quadroot()

    res = [
        quadroot(1,2,1) == [-1,-1]
        quadroot(1,0,-4) == [2,-2]
        quadroot(1,-3,2) == [2,1]
        quadroot(1,5,6) == [-2,-3]
        ];

    assert(min(min(res)), 'test failed');
	disp('test pass')
end
