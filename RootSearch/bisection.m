## Author: Fabio Cannizzo
##
## bisection.m
##
## res = bisection (f, a, b, eps )
##
## f   : function handle
## a   : begin of interval
## b   : end of interval
## eps : accuracy

function [c,x] = bisection( f, a, b, eps )
    fa = f(a);
    fb = f(b);
    i  = 1; x = [];
    if (fa*fb >= 0 ), error( "f(a)f(b)>=0" ); endif
    while (b-a > eps)
        c  = (a+b)/2;
        fc = f(c);
        x(i,:)=[i, c, a, b, b-a]; i++;
        if (fc*fa<0), 
           b = c;
           fb = fc;
        elseif fc == 0
           return
        else        
           a = c;
           fa = fc;
        endif
    endwhile
endfunction


