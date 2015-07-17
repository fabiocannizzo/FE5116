## newtonODEExample
##
## Author: Fabio Cannizzo
##
## r = newtonODEExample(t0, t1, y0, a, n )
##
## t1 : initial time
## t1 : final time
## y0 : initial [space,velocity]
## a : acceleration (scalar)
## n  : number of intervals

function res = newtonODEExample( t0, t1, y0, a, n )
    
    ## create temporary handle pre-applying the argument a
    tempODE = @(t,y)  newtonODE( t,y, a)
    
    [t,y] = euler(@tempODE, y0, t0, t1, n);
    space = y0(1) + y0(2)*t + 0.5*a*t.*t;
    
    plot( t, space, t, y(:,1) )
    legend( "analytical", ["euler with ", num2str(n), " steps"]
          , "location", "west")
    xlabel("time")
    ylabel("position error")
    title(["Position Error for Newton ODE with: "; 
          ["a = ", num2str(a), ",  pos(0) = ", num2str(y0(1)), ",  vel(1) = ", num2str(y0(2)) ]
          ])
endfunction

