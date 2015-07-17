function d=ConvergenceTest( f, a, b, I )
   
   n = ceil( 2.^[2:10] );
   
   for i=1:length(n), 
        er(i)=abs(Rectangle(f,0, 0.75*pi(), n(i))-I);
        em(i)=abs(MidPoint (f,0, 0.75*pi(), n(i))-I);
        et(i)=abs(Trapezoid(f,0, 0.75*pi(), n(i))-I);
        es(i)=abs(Simpson(f,0, 0.75*pi(),   n(i))-I);
        esr(i)=abs(SimpsonRichardson(f,0, 0.75*pi(),   n(i))-I);
   endfor
   
   loglog( n, er, n, em, n, et, n, es, n, esr );
   legend( "rectangle", "midpoint", "trapezoid", "simpson", "simpson-richardson" );
   lx=xlabel( "n" ); set(lx, "fontsize", 26);
   ly=ylabel( "error" ); set(ly, "fontsize", 26);
   
   d =[ n', er', em', et', es', esr' ];

endfunction