% This function calculates the analytic solution for the rocket velocity
% v(t)
% Inputs: A row vector t, representing time in seconds. The initial
% velocity v(0) measured in kilometers per second
% Output: The row vector of the calculated velocity v at time t measured in kilometers per second. 

function v = ConstMassSolution(t, v0)

v0 = v0 * 1000;
v = [];
for i = 1:length(t)
    v(i) = (v0 + ((3000000*9.81 - 120000000)/2000))*exp((-2000*t(i))/3000000) - ((3000000*9.81 - 120000000)/2000);
    v(i) = v(i)/1000;
end 

end




function v = ConstMassSolution(t, v0)

v0 = v0 * 1000;
v = [];
for i = 1:length(t)
    v(i) = (v0 + ((3000000*9.81 - 120000000)/2000))*exp((-2000*t(i))/3000000) - ((3000000*9.81 - 120000000)/2000);
    v(i) = v(i)/1000;
end 

end


