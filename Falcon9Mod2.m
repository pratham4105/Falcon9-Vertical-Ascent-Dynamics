function dqdt = Falcon9Mod2(t, q)
m0 = 550000 % kg
mdot = 2500 % kg/s
T = 8e6 % N
d = 3.7 % diameter (m)
Ac = (pi*d^2)/ 4

% atmospheric factors
g0 = 9.81
rho0 = 1.225 % air density at ground level
Cd = 0.8 % constant

y = q(1)
v = q(2)

rho = rho0 * exp(-0.00012*y) % density as rocket goes up
D = (1/2)*rho*v^2*Ac*Cd

ydot = v
vdot = ((T - D)/(m0 - (mdot*t))) - g0

dqdt = [ydot; vdot]


end