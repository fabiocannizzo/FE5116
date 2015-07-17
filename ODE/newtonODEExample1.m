## Author: Fabio Cannizzo
##
## newtonODEExample1.m
##
## r = newtonODEExample1(t0, t1, y0, a, n )
##
## t1 : initial time
## t1 : final time
## y0 : initial [space,velocity]
## a : acceleration (scalar)
## n  : number of intervals

function res = newtonODEExample1( t0, t1, y0, a, n )
    
    t = [t0:(t1-t0)/100:t1];
    s = newtonODEExact(t, y0, a);
    
    ## create temporary handle pre-applying the argument a
    tempODE = @(t,y)  newtonODE( t,y, a)
   
    plot(t,s)
    xlabel("time")
    ylabel("position error")
    title(["Position Error for Newton ODE with: "; 
          ["a = ", num2str(a), ",  pos(0) = ", num2str(y0(1)), ",  vel(0) = ", num2str(y0(2)) ]
          ])
    hold all
    
    l = cell(length(n)+1,1);
    l{1} = "analytic";

    for i=[1:1:length(n)],
        [ts,y] = euler(@tempODE, y0, t0, t1, n(i) );
        plot( ts, y(:,1) )
        l{i+1} = [ "euler with ", num2str(n(i)), " steps" ];
    end

    legend(l, "location", "west")
       
    hold off      
    
endfunction

