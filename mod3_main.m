% initial conditions
v0 = 0;
y0 = 0;
q0 = [y0; v0];

tspan = [0 160];

% now we solve the ODE
[t3,q3] = ode45(@Falcon9Mod3,tspan,q0);
y3 = q3(:,1);
v3 = q3(:,2);

m0 = 550000;
mdot = 2500;
g0 = 9.81;
T = 8e6;
d = 3.7;
Cd = 0.8;
rho0 = 1.225;
RE = 6378000;

Ac = (pi*d^2)/4;

% mass at every time
m = m0 - mdot.*t3;

% density at every altitude
rho = rho0 .* exp(-0.00012*y3);

% drag at every time
D = (1/2) .* rho .* v3.^2 .* Ac .* Cd;

% gravity at every altitude
g = (g0 .* RE^2) ./ (RE + y3).^2;

% gravitational force
Fg = m .* g;

% total force
Ftotal = T - D - Fg;

% acceleration
a = Ftotal ./ m;

figure
plot(t3, T*ones(size(t3)))
hold on
plot(t3, Fg)
plot(t3, D)
plot(t3, Ftotal)
xlabel('Time (s)')
ylabel('Force (N)')
legend('Thrust','Gravitational Force','Drag','Total Force')
title('Model 3 (a)')
hold off

figure
plot(t3,y3)
hold on
plot(t3,v3)
plot(t3,a)
xlabel('Time (s)')
ylabel('Altitude (m), Speed (m/s), Acceleration (m/s^2)')
legend('Altitude','Speed','Acceleration')
title('Model 3 (b)')
hold off