% initial conditions
v0 = 0;
y0 = 0;
q0 = [y0; v0];

tspan = [0 160];

% now we solve the ODE
[t2,q2] = ode45(@Falcon9Mod2, tspan, q0)
y2 = q2(:,1);
v2 = q2(:,2);

figure
plot(t2,y2)
xlabel('Time (s)')
ylabel('Altitude (m)')

figure
plot(t2,v2)
xlabel('Time (s)')
ylabel('Velocity (m/s)')
