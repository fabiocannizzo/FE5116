function I = Simpson( f, a, b, n )
   
   assert(mod(n,2)==0);
   
   h = (b-a)/n;
   
   yi = f( a+[0:n]*h );
   
   I=h*( yi(1)+yi(n+1) + 2*sum(yi(3:2:n-1)) + 4*sum(yi(2:2:n)) )/3;

endfunction