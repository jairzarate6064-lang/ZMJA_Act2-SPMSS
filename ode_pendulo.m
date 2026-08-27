Ip = 0.0079;
Mc = 0.7031;
lp = 0.3302;
Mp = 0.23;
Fc = 0;
Beq = 4.3;
g = 9.81;
Bp = 0.0024;

x0 = 0;
v0 = 0;
alpha0 = deg2rad(1);
vrad0 = 0;
vec_ini = [x0; v0; alpha0; vrad0];

t_ini = 0;
t_fin = 10;
tspan = [t_ini t_fin];

[t, z] = ode45(@(t,z) pendulo(z, Ip, Mc, lp, Mp, Fc, Beq, g, Bp), tspan, vec_ini);

plot(t,z(:,1));
hold on
plot(t,z(:,3));