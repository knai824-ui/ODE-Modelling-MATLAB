% Helpful script for plotting the constant mass and non-constant mass
% solutions.
% Note that the functions DisplacementEstimate and ConstMassSolution need
% to have been written for this script to work!
% Author: Nick Wright

% Check if the required functions exist and are available locally
if ~exist('ConstMassSolution','file')
    error(['Missing function: ConstMassSolution.m\n' ...
           'This script requires ConstMassSolution to be written and on the MATLAB path.']);
end

if ~exist('DisplacementEstimate','file')
    error(['Missing function: DisplacementEstimate.m\n' ...
           'This script requires DisplacementEstimate to be written and on the MATLAB path.']);
end

tf = 200;
v0 = 0;

% Analytical constant mass solution.
t_analytic = linspace(0, tf, 100);
v_analytic = ConstMassSolution(t_analytic, v0);

% Use the DisplacementEstimate function
[t_ode, s_ode, v_ode] = DisplacementEstimate(tf);

% Plot the analytical versus the numerical velocity solutions
figure(1);
plot(t_ode, v_ode, 'b', t_analytic, v_analytic, 'r');
title('Velocities over time')
legend('Non-constant mass', 'Constant mass')
xlabel('Time (s)')
ylabel('Velocity (km s-1)')

% Plot the numerical displacement over time
figure(2);
plot(t_ode, s_ode);
title('Rocket Height')
xlabel('Time (s)')
ylabel('Height (km)')