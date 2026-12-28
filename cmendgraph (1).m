% Foucault pendulum: double the latitude at t = T/2 (RK4)
clear; clc; close all

g = 9.81;  L = 67;  m = 28;  W = 0.02;  h = 0.05;
lat1 = 30;             % latitude before the jump
lat2 = 2*lat1;         % latitude after the jump (doubled)

w0 = sqrt(g/L);                        % swing frequency
f  = @(s,wz) [s(3); s(4); 2*wz*s(4) - w0^2*s(1); -2*wz*s(3) - w0^2*s(2)];

T = 2*pi/(W*sind(lat1));               % one precession period
t = 0 : h : T;
s = zeros(length(t), 4);
s(1,:) = [1 0 0 0];                    % start at x = 1 m, at rest

for k = 1:length(t)-1
    if t(k) < T/2, wz = W*sind(lat1); else, wz = W*sind(lat2); end
    y  = s(k,:)';
    k1 = f(y, wz);
    k2 = f(y + h/2*k1, wz);
    k3 = f(y + h/2*k2, wz);
    k4 = f(y + h*k3, wz);
    s(k+1,:) = (y + h/6*(k1 + 2*k2 + 2*k3 + k4))';
end

KE = 0.5*m*(s(:,3).^2 + s(:,4).^2);    % kinetic energy
PE = 0.5*m*w0^2*(s(:,1).^2 + s(:,2).^2);   % potential energy

subplot(2,1,1)
plot(t, s(:,1), t, s(:,2)); hold on
plot([T/2 T/2], ylim, 'g--'); grid on
xlabel('time (s)'); ylabel('displacement (m)'); legend('x', 'y', 'jump')

subplot(2,1,2)
plot(t, KE, t, PE, t, KE+PE); hold on
plot([T/2 T/2], ylim, 'g--'); grid on
xlabel('time (s)'); ylabel('energy (J)'); legend('KE', 'PE', 'Total', 'jump')

% ---- terminal output ----
E = KE + PE;                           % total energy
v = sqrt(s(:,3).^2 + s(:,4).^2);       % speed
b = (t' < T/2);  a = ~b;               % before / after the jump

fprintf('\nFOUCAULT PENDULUM - PARAMETER JUMP - RK4\n\n')
fprintf('L = %g m, m = %g kg, g = %g m/s^2\n', L, m, g)
fprintf('W = %g rad/s (sped up)\n', W)
fprintf('Initial position = 1 m, initial speed = 0 m/s\n')
fprintf('Simulation time = %.0f s, jump at t = %.0f s\n', T, T/2)
fprintf('RK4 time step = %g s\n\n', h)

fprintf('BEFORE JUMP (latitude = %g deg)\n', lat1)
fprintf('Plane rotation rate = %.4f rad/s\n', W*sind(lat1))
fprintf('Precession period = %.1f s\n', 2*pi/(W*sind(lat1)))
fprintf('Maximum |x| = %.4f m\n', max(abs(s(b,1))))
fprintf('Maximum |y| = %.4f m\n', max(abs(s(b,2))))
fprintf('Maximum speed = %.4f m/s\n', max(v(b)))
fprintf('Initial energy = %.4f J\n', E(1))
fprintf('Final energy = %.4f J\n\n', E(find(b,1,'last')))

fprintf('AFTER JUMP (latitude = %g deg)\n', lat2)
fprintf('Plane rotation rate = %.4f rad/s\n', W*sind(lat2))
fprintf('Precession period = %.1f s\n', 2*pi/(W*sind(lat2)))
fprintf('Maximum |x| = %.4f m\n', max(abs(s(a,1))))
fprintf('Maximum |y| = %.4f m\n', max(abs(s(a,2))))
fprintf('Maximum speed = %.4f m/s\n', max(v(a)))
fprintf('Initial energy = %.4f J\n', E(find(a,1)))
fprintf('Final energy = %.4f J\n', E(end))