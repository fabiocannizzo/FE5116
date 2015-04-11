function y=oumk(x0,kappa,theta,sigma)
   y.a=@(x)kappa*(theta-x);
   y.ax=@(x)-kappa;
   y.b=@(x)sigma;
   y.bx=@(x)0;
  
   y.theta=theta;
   y.kappa=kappa;
   y.sigma=sigma;
  
   y.x0=x0;
  
   y.ivp=@(x,t)oupdf(x,t,y);
   
   %y.stiffness=@(x,dx,n,z)stiffness(x,dx,n,z,y); % default implementation
   y.stiffness=@(x,dx,n,z)auxstiff(x,dx,n,z,y); % specialized implementation
endfunction

function y=auxstiff(x,dx,n,z,cf)
   assert(false);
endfunction