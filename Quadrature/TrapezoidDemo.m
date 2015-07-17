function I=TrapezoidDemo( f, a, b, n )
   
   x=[a:(b-a)/100:b];
   
   plot(x, f(x), "b", "linewidth", 2, [0,0], [0,1.5], "w")
   hold on
   
   h = (b-a)/n;
   
   xi = [a+[0:n]*h];
   yi = f(xi);
   
   plot( xi, yi, "or", "MarkerSize", 6, "MarkerFaceColor", "r", "linestyle", "none" );
   
   for i=1:length(xi)-1
      area( xi(i:i+1), yi(i:i+1), "facecolor", "g", "edgecolor", "r" );
   endfor
   
   hold off
   
   I=Trapezoid( f, a, b, n )

endfunction