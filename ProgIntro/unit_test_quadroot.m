function unit_test_quadroot()

    % sort: quadroot returns roots in arbitrary order; sort before comparing
    % ==: element-wise comparison, returns a 1x2 logical vector per row
    % stacking rows builds a 6x2 logical matrix (1=pass, 0=fail)
    res = [
        sort(quadroot(1,2,1)) == [-1,-1]
        sort(quadroot(1,0,-4)) == [-2,2]
        sort(quadroot(1,-3,2)) == [1,2]
        sort(quadroot(1,5,6)) == [-3,-2]
        sort(quadroot(1,-5,6)) == [2,3]
        sort(quadroot(2,-10,12)) == [2,3]
        ];

    % min(res): min of each column -> 1x2 vector
    % min(min(res)): scalar, 1 only if every single entry passed
    assert(min(min(res)), 'test failed');
    disp('test pass')
end
