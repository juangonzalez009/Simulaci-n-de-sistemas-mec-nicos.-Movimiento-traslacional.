% [t,x]= ode45(@din_mra,[0 10], [0.3 0]); 
% plot(t,x(:,1)); 
% plot(t,x(:,2)); 
% grid on;

[t,x] = ode45(@din_mra, [0 10], [0 0 0 0]);   

plot(t, x(:,1)); grid on;                
figure; plot(t, x(:,2)); grid on;       
