##
## Author: Fabio Cannizzo
##

function dt=measureTime(fun, nRepeat, dryRun, args)
    # dry run: one-off init costs (e.g. loading DLL)
    if (dryRun), fun(args); endif
    
    tStart=time();
    # total cost of the loop is nRepeat*costOf(fun)
    # if nRepeat is large enough, this will dominate on the cost of time()
    # and will be material with respect to the accuracy ot time() 
    for i=1:nRepeat,
        fun(args);
    endfor
    dt=(time()-tStart)/nRepeat;
endfunction