//https://github.com/LostKot/Scilab-dynamic-elements
function out = Gain(x,K)
    out = x*K;
endfunction

function out = Integrator(x,K,dt)
    out = [];
    out(1) = x(1)*dt*K;
    for i = 2:length(x)
        out(i) = out(i-1) + x(i)*dt*K;
    end
endfunction

function out = First_order_lag(x,K,T,dt)
    out = [];
    out1 = [];
    dx = [];
    dx(1) = x(1)/T;
    out1(1) = dx(1)*dt;
    out(1) = K*out1(1);
    for i = 2:length(x)
        dx(i) = (x(i)-out1(i-1))/T;
        out1(i) = out1(i-1) + dx(i)*dt;
        out(i) = K*out1(i);
    end
endfunction

function out = Proportional_integral(x,T0,T1,dt)
    out = [];
    out1 = [];
    out1(1) = x(1)*(dt/T1); 
    out(1) = out1(1) + x(1)*(T0/T1);
    for i = 2:length(x)
        detX = x(i)*(dt/T1);
        out1(i) = out1(i-1)+detX; 
        out(i) = out1(i) + x(i)*(T0/T1);
    end
endfunction

function out = Oscillatory_block(x,K,T0,T1,dt)//Conservative T1 = 0
    out = [];
    out1 = [];
    ddx = [];
    dx = [];
    ddx(1) = x(1);
    dx(1) = ddx(1)*(dt/T0^2);
    out1(1) = dx(1)*dt;
    out(1) = K*out1(1);
    for i = 2:length(x)
        ddx(i) = x(i)-T1*dx(i-1)-out1(i-1);
        dx(i) = dx(i-1)+ddx(i)*(dt/T0^2);
        out1(i) = out1(i-1)+dx(i)*dt;
        out(i) = K*out1(i); 
    end
endfunction

function out = Real_Integrator(x,K,T,dt)
    out = [];
    out1 = [];
    ddx = [];
    dx = [];
    ddx(1) = x(1);
    dx(1) = ddx(1)*(dt/T);
    out1(1) = dx(1)*dt;
    out(1) = K*out1(1);
    for i = 2:length(x)
        ddx(i) = x(i) - dx(i-1);
        dx(i) = dx(i-1) + ddx(i)*(dt/T);
        out1(i) = out1(i-1) + dx(i)*dt;
        out(i) = K*out1(i);
    end
endfunction

function out = Differentiator(x,K,dt)
    out = [];
    out(1) = x(1)*(K/dt);
    for i = 2:length(x)
        out(i) = (x(i)-x(i-1))*(K/dt);
    end
endfunction

function out = Real_Differentiator(x,K,T0,T1,dt)
    out = [];
    out1 = [];
    dx = [];
    dx(1) = x(1)/T0;
    out1(1) = dx(1) * dt;
    out(1) = dx(1) * T1;
    for i = 2:length(x)
        dx(i) = (x(i)-out1(i-1))/T0;
        out1(i) = out1(i-1)+dx(i)*dt;
        out(i) = dx(i)*T1;
    end
endfunction

plot(0:0.001:10,Real_Differentiator(sin(0:0.001:10),1,1,1,0.001));

