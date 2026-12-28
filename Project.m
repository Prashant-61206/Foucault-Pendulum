% Foucault pendulum animation (top view)
% Equations (from Euler-Lagrange):
%   x'' = 2*wz*y' - w0^2*x
%   y'' = -2*wz*x' - w0^2*y
clear; clc; close all

g   = 9.81;            % gravity (m/s^2)
L   = 67;              % wire length (m)
lat = 45;              % latitude (degrees)
W   = 0.02;            % Earth's rotation rate (rad/s) - SPED UP so turning is visible
                       % (real value is 7.292e-5 rad/s)

w0 = sqrt(g/L);        % natural frequency
wz = W*sind(lat);      % vertical component of rotation

% state s = [x y vx vy]
f = @(t,s) [s(3); s(4); 2*wz*s(4) - w0^2*s(1); -2*wz*s(3) - w0^2*s(2)];

t = 0 : 0.25 : 2*pi/wz;                 % simulate one full precession
[~, s] = ode45(f, t, [1 0 0 0]);        % start at x = 1 m, at rest

% animation
figure; axis equal; axis([-1.1 1.1 -1.1 1.1]); grid on; hold on
xlabel('x (m)'); ylabel('y (m)')
title(sprintf('Foucault pendulum, latitude = %d°, T = 2\\pi/(W sin\\lambda) = %.0f s', lat, 2*pi/wz))
trail = animatedline('Color', 'b');
bob   = plot(s(1,1), s(1,2), 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 10);

for k = 1:length(t)
    addpoints(trail, s(k,1), s(k,2));
    set(bob, 'XData', s(k,1), 'YData', s(k,2));
    drawnow
end
