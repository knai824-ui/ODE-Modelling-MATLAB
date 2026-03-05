% This function calculates the rocket's velocity derivative (dv/dt) 
% Inputs: time (t) in seconds, and the velocity v (kms/s)
% Output: The derivative dv/dt (km/s^2)
% Author: Kairav Nair


function dvdt = RocketDerivative(t, v)
m = 3000000;
p = 14000;
c = 2000;
T = 120000000;
g = 9.81;
v = v*1000;
dvdt = T/(m-p*t) - (c*v)/(m-p*t) + p*v/(m-p*t) - g;

dvdt = dvdt / 1000;
end
