## Author: Fabio Cannizzo
##
## newtonODEExample2.m
##
## r = newtonODEExample2(t0, t1, y0, a, nPower )
##
## t1 : initial time
## t1 : final time
## y0 : initial [space,velocity]
## a : acceleration (scalar)
## nPower : min time step

function res = newtonODEExample2( t0, t1, y0, a, np )
    
    ## create temporary handle pre-applying the argument a
    tempODE = @(t,y)  newtonODE( t,y, a)
    
    s = newtonODEExact([t1], y0, a);
    n = 2*10.^[0:1:np];
    r = zeros(np,1);  ## allocate memory
    for i=[1:1:length(n)],
        [ "iteration: ", num2str(i), ",  nSteps: ", num2str(n(i))],
        [ts,y] = euler(@tempODE, y0, t0, t1, n(i) );
        r(i) = y(n(i)+1,1);
    end
    
    loglog(n,abs(r-s))
    xlabel("n Steps")
    ylabel("position error")
    title(["Position Error for Newton ODE with: "; 
          ["a = ", num2str(a), ",  pos(0) = ", num2str(y0(1)), ",  vel(1) = ", num2str(y0(2)) ]
          ])
    
endfunction

