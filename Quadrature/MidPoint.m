function I = MidPoint( f, a, b, n )
   
   h = (b-a)/n;
   
   yi = f( a+([0:n-1]+0.5)*h );
   
   I=h*sum(yi);

endfunction