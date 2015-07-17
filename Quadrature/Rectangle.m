function I = Rectangle( f, a, b, n )
   
   h = (b-a)/n;
   
   yi = f( a+[0:n-1]*h );
   
   I=h*sum(yi);

endfunction