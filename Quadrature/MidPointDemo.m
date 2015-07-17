function I=MidPointDemo( f, a, b, n )
   
   x=[a:(b-a)/100:b];
   
   plot(x, f(x), "b", "linewidth", 2, [0,0], [0,1.5], "w")
   hold on
   
   h = (b-a)/n;
   
   xi = [a+([0:n-1]+0.5)*h];
   yi = f(xi);
   
   for i=1:length(xi)
      xs = xi(i)-h/2;
      xe = xi(i)+h/2;
      plot( xi(i), yi(i), "or", "MarkerSize", 6, "MarkerFaceColor", "r" );
      plot( [xs, xs, xe, xe], [ 0, yi(i), yi(i), 0 ], "r" );   
      bar( xi(i), yi(i), h/2, "g" );
   endfor
   
   hold off
   
   I = MidPoint( f, a, b, n )

endfunction