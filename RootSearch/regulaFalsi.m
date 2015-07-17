##
## 	regulaFalsi( f, a, b, yAcc )
##
## rootsearching by regulaFalsi method 
##
## f is a real numeric function s.t. f( a ) * f( b ) < 0.0
## xAcc convergence threshold 
## nIter max number of iterations
function [c, x] = regulaFalsi( f, a, b, yAcc )
	
	fb = f( b );  
	fa = f( a );
	
	if ( fa * fb >= 0.0 ), 
	    error(" f( a ) * f( b ) >= 0.0 " ); 
	endif
	
	# init loop variables
	c = a;  
	iter = 1;  
	x = [];  
	
    do
        cOld = c;     # save previous value of c. Guard for infinite loop
	    c  = a - fa * ( b  - a ) / ( fb - fa );  # new point
	    fc = f( c );
    	
	    if ( fc * fb < 0.0 )  # update interval
		   a  = c;
		   fa = fc;
	    else 
		   b  = c;
		   fb = fc; 
	    endif
	    
	    x(iter,:)=[iter, c]; iter++;  # unnecessary, just for display
          
	until ( abs(fc) < yAcc || cOld == c ) # Exit criteria is on yAcc.
endfunction
