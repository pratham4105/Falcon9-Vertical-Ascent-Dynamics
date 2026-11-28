function dqdt = Falcon9Mod3(t,q)
m0 = 550000; % kg
mdot = 2500; % kg/s
g0 = 9.81; % m/s
T = 8e6; % N
d = 3.7; % m
Cd = 0.8; % constant
rho0 = 1.225; % air density at ground level
RE = 6378000; % m
Ac = (pi * d^2) / 4;

y = q(1)
v = q(2)

rho = rho0 .* exp(-0.00012*y);
D = (1/2).*rho .* v^2 .* Ac .* Cd;
g = (g0 .* RE^2) ./ (RE+y).^2;

ydot = v;
vdot = ((T - D)/(m0-mdot*t)) - g;

dqdt = [ydot; vdot]

end