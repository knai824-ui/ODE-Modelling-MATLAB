% this function uses ode45 to find the velocity of the rocket at specific
% times then uses the cumtrapz function to find the rocket displacement at
% each of those times. 
% Inputs: the final time in seconds
% Outputs: row vector of times t which were used by ode45, 
% row vector of s values returned by cumtrapz, 
% row vector of the calculated velocity v

function [t, s, v] = DisplacementEstimate(tf)
[t, v] = ode45(@RocketDerivative, [0, tf], 0);



s = cumtrapz(t, v);
v = v';
t = t';
s = s'; 
end


