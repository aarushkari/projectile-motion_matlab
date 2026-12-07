clear; clc; close all


m   = 0.145;                 % mass (kg)
rho = 1.2;                   % air density (kg/m^3)
Cd  = 0.47;                  % drag coefficient (sphere)
A   = 0.0043;                % cross-sectional area (m^2)
k   = 0.5*rho*Cd*A;          % drag constant
g   = 9.8;                   % gravity (m/s^2)
v0  = 40;                    % launch speed (m/s)

angles  = 5:5:85;            % launch angles (degrees)
nAngles = numel(angles);
landing = zeros(1, nAngles); % preallocate range storage
h       = gobjects(1, nAngles);

f    = @(t, s) projectile(t, s, k, m, g);
opts = odeset('Events', @hitGround);


figure(1); hold on
for i = 1:nAngles
    theta = angles(i);
    s0 = [0; 0; v0*cosd(theta); v0*sind(theta)];
    [~, s] = ode45(f, [0 10], s0, opts);

    landing(i) = s(end, 1);  % horizontal distance at landing
    h(i) = plot(s(:,1), s(:,2));

    [xi, hi, rangeIdeal] = idealProjectile(v0, theta, g);
    idealRange(i) = rangeIdeal;
    plot(xi, hi, '--', 'Color', h(i).Color)
end


[maxRange, idx] = max(landing);
bestAngle = angles(idx);
fprintf('Max range: %.1f m at %d degrees\n', maxRange, bestAngle);


xlabel('x (m)'); ylabel('height (m)')
title(sprintf('Best angle: %d%c (%.1f m)', bestAngle, char(176), maxRange))
legend(h, string(angles) + char(176), 'Location', 'eastoutside', 'NumColumns', 2)
grid on

figure(2)
plot(angles, landing, 'o-')
xlabel('Launch angle (degrees)'); ylabel('Range (m)')
title('Range vs. launch angle')
grid on
figure(2); hold on
plot(angles, idealRange, 's--')
legend('With drag', 'Ideal')

figure(3); hold on
[xi, hi] = idealProjectile(v0, 45, g);
s0 = [0; 0; v0*cosd(45); v0*sind(45)];
[~, sd] = ode45(f, [0 10], s0, opts);
plot(xi, hi, '--', 'DisplayName', 'Ideal')
plot(sd(:,1), sd(:,2), 'DisplayName', 'With drag')
xlabel('x (m)'); ylabel('height (m)')
legend; grid on
title('Ideal vs. drag trajectory at 45°')

function ds = projectile(~, s, k, m, g)
vx = s(3); vy = s(4);
v = sqrt(vx^2 + vy^2);
ds = [vx; vy; -(k/m)*v*vx; -g - (k/m)*v*vy];
end

function [x, h, range] = idealProjectile(v0, theta, g)
tFlight = 2*v0*sind(theta)/g;          % total time in air
t = linspace(0, tFlight, 200);         % 200 time points
x = v0*cosd(theta)*t;
h = v0*sind(theta)*t - 0.5*g*t.^2;
range = v0^2*sind(2*theta)/g;          % closed-form range
end


function [value, isterminal, direction] = hitGround(~, s)
value = s(2);       % height
isterminal = 1;     % stop the simulation
direction = -1;     % only when height is decreasing
end