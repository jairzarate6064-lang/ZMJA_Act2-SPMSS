function dxdt = pendulo(z, Ip, Mc, lp, Mp, Fc, Beq, g, Bp)

dxdt = zeros(4,1);

ec_inf = (Mc + Mp)*Ip + Mc*Mp*lp^2 + Mp^2*lp^2*(sin(z(3)))^2;

dxdt(1) = z(2);
dxdt(2) = ((Ip + Mp*lp^2)*Fc + Mp^2*lp^2*g*cos(z(3))*sin(z(3)) - (Ip + Mp*lp^2)*Beq*z(2) - (Ip*Mp*lp + Mp^2*lp^3)*z(4)^2*sin(z(3)) - Mp*lp*z(4)*cos(z(3))*Bp)/ec_inf;
dxdt(3) = z(4);
dxdt(4) = ((Mc + Mp)*Mp*g*lp*sin(z(3)) - (Mc + Mp)*Bp*z(4) + Fc*Mp*lp*cos(z(3)) - Mp^2*lp^2*z(4)^2*sin(z(3))*cos(z(3)) - Beq*Mp*lp*z(2)*cos(z(3)))/ec_inf;

end