function I=RectangleDemo2( f, a, b, n )
   
   % plot solid lien
   x=[a:(b-a)/100:b];
   plot(x, f(x), "b", "linewidth", 2, [0,0], [0,1.5], "w")
   
   % hold the chart
   hold on
   
   % interval size
   h = (b-a)/n;
   
   % plot red dots
   xi = [a+[0:2*n]*(h/2)];
   yi = f(xi);
   plot( xi, yi, "or", "MarkerSize", 6, "MarkerFaceColor", "r" );
   
   % plot bars
   bh  = yi(2:2:2*n);
   xi = xi(1:2:2*n+1);
   yi = yi(1:2:2*n+1);
   for i=1:n
      xs = xi(i);
      xe = xi(i)+h;
      %plot( xi(i), yi(i), "or", "MarkerSize", 6, "MarkerFaceColor", "r" );
      plot( [xs, xs, xe, xe], [ 0, bh(i), bh(i), 0 ], "r" ); 
      if i==2, c="g", else c="c"; endif,	  
      bar( xi(i)+h/2, bh(i), h/2, c );
   endfor
   
   hold off
   
   I=Rectangle( f, a, b, n )

endfunction