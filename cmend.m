% Foucault pendulum animation (2D top view) using RK4
% x'' = 2*wz*y' - w0^2*x
% y'' = -2*wz*x' - w0^2*y
clear; clc; close all



g   = 9.81;    % gravity (m/s^2)
% -> changes only the swing speed (w0 = sqrt(g/L)).
%    Larger g = faster swinging. Does NOT change precession.

L   = 60;      % wire length (m)
% -> changes only the swing speed. Larger L = slower swing
%    (swing period = 2*pi*sqrt(L/g)).
%    Precession period does NOT depend on L.

lat = 30;      % latitude (degrees)
% -> changes how fast the swing plane rotates: wz = W*sin(lat)
%    lat = 0   : no rotation (pendulum keeps its plane)
%    lat = 90  : fastest rotation (pole)
%    lat < 0   : southern hemisphere, rotation direction reverses

W   = 0.02;    % Earth's rotation rate (rad/s), sped up so turning is visible
% -> larger W = plane rotates faster and the run gets shorter.
%    Real Earth value is 7.292e-5 (one rotation = 24/sin(lat)
%    hours), far too slow to animate: with it, the run would
%    need millions of steps. Keep W large for animation.

x0  = 1;       % starting x position (m)
y0  = 0;       % starting y position (m)
% -> change swing amplitude (and starting direction).
%    Axis limits adjust automatically.

vx0 = 0;       % starting x velocity (m/s)
vy0 = 0;       % starting y velocity (m/s)
% -> keep both 0 for a straight-line swing (classic Foucault).
%    Non-zero values give elliptical orbits instead.

h    = 0.05;   % RK4 time step (s)
% -> smaller = more accurate but slower to compute.
%    Keep it much smaller than the swing period (~16 s).

skip = 10;     % draw every 'skip'-th step
% -> larger = faster animation (fewer frames, 1 frame per
%    skip*h seconds); 1 = draw every step (smoothest, slowest).

pauseTime = 0.005;   % pause after each frame (s)
% -> larger = slower, easier-to-watch animation; 0 = fastest.



w0 = sqrt(g/L);          % natural frequency
wz = W*sin(lat*pi/180);  % vertical component of Earth's rotation
T  = 2*pi/abs(wz);       % precession period (infinite at lat = 0)

% state s = [x y vx vy]
f = @(s) [s(3); s(4); 2*wz*s(4) - w0^2*s(1); -2*wz*s(3) - w0^2*s(2)];

% ---- RK4 ----
if lat == 0, T = 20*2*pi/w0; end   % no precession: just run 20 swings
t = 0 : h : T;
N = length(t);
s = zeros(N, 4);
s(1,:) = [x0 y0 vx0 vy0];
for k = 1:N-1
    y  = s(k,:)';
    k1 = f(y);
    k2 = f(y + h/2*k1);
    k3 = f(y + h/2*k2);
    k4 = f(y + h*k3);
    s(k+1,:) = (y + h/6*(k1 + 2*k2 + 2*k3 + k4))';
end

lim = 1.2*max(max(abs(s(:,1:2))));      % axis limit from the swing size
figure(1); clf
plot(0, 0, 'k+'); hold on
axis equal; axis([-lim lim -lim lim]); grid on
xlabel('x (m)'); ylabel('y (m)')
title(['Foucault pendulum, latitude = ' num2str(lat) ' deg'])
trail = plot(s(1,1), s(1,2), 'b-');
bob   = plot(s(1,1), s(1,2), 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 10);

for k = 1:skip:N
    if ~ishandle(bob), break, end       % stop if figure was closed
    set(trail, 'XData', s(1:k,1), 'YData', s(1:k,2));
    set(bob,   'XData', s(k,1),   'YData', s(k,2));
    drawnow
    pause(pauseTime)
end