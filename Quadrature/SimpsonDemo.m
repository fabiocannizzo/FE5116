function I=SimpsonDemo( f, a, b, n )
   
   assert(mod(n,2)==0);
   
   x=[a:(b-a)/100:b];
   
   plot(x, f(x), "b", "linewidth", 2, [0,0], [0,1.5], "w")
   hold on
   
   h = (b-a)/n;
   
   xi = [a+[0:n]*h];
   yi = f(xi);
   
   plot( xi, yi, "or", "MarkerSize", 6, "MarkerFaceColor", "r", "linestyle", "none" );
   
   for i=1:2:length(xi)-1
      xx = xi(i:i+2)'; yy=yi(i:i+2)';
      p = vander(xx) \ yy;
      xxx = [xx(1):(xx(3)-xx(1))/20:xx(3)];
      yyy = polyval( p, xxx );
      
      area( xxx, yyy, "facecolor", "g", "edgecolor", "r" );
   endfor
   
   hold off
   
   I=Simpson( f, a, b, n )

endfunction