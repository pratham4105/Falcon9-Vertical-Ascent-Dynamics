% initial conditions
v0 = 0;
y0 = 0;
q0 = [y0; v0];

tspan = [0 160];

% now we solve the ODE
[t,q] = ode45(@Falcon9Mod1, tspan, q0)
y = q(:,1);
v = q(:,2);

m0 = 550000; % kg
mdot = 2500; % kg/s
T = 8e6; % N
g0 = 9.81 % m/s^2

y_analytical = (t.*T)./mdot - ((T.*(m0 - t.*mdot))./mdot^2).*log(m0./(m0-t.*mdot)) - (((t).^2)./2).*g0

figure
plot(t,y)
hold on
plot(t,y_analytical)
legend('numerical', 'analytical')
xlabel('Time (s)')
ylabel('Altitude (m)')

figure
plot(t,v)
xlabel('Time (s)')
ylabel('Velocity (m/s)')
