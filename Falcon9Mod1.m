function dqdt = Falcon9Mod1(t,q)

% data
m0 = 550000; % kg
mdot = 2500; % kg/s
T = 8e6; % N
g0 = 9.81 % m/s^2


y = q(1)
v = q(2)

ydot = v
vdot = T/(m0 - mdot*t) - g0;

dqdt = [ydot; vdot]

end
