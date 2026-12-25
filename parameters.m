
% Bitcraze 7x20 mm brushed DC motor

% Motor Parameter ----------------

r= 0.75; % (ohms) terminal resistance 
Kv= 13000; % (RPM/V) speed cnst
v_rated= 3.4;  % (V) rated voltage 
i_max = 2.6; % (A) max rated current 
m_motor = 0.0036; % (kg) Motor mass

%derived motor constants ---------

Ke= 60/(2*pi*Kv); % EMF (voltage per unit rotational speed)
Kt=Ke;  % ideal torque 
omega_nl = v_rated/Ke; % max rotational speed w/out load

%quadrotor parameters --------

m=0.036; % (kg) est. total mass
g= 9.81; % gravity
N= 4; % number of motors 
D= 0.051; % (m) propeller diameter 
rho = 1.225; % (kg/m^3) air density 

%Unknown -------------

L = 10e-6; % Motor inductance (H)
J = 8e-8;  % Rotational inertia (kg*m^2)
b = 1.9e-8;  % Friction coefficient
kf = 3.46e-8;  % Thrust coefficient
kq = 2.06e-10;  % Aerodynamic torque coefficient

%IC ----------
% Hover equilibrium calculations
omega_hover = sqrt(m*g/(N*kf));

i_hover = (b*omega_hover + ...
    kq*omega_hover^2)/Kt;

V_hover = r*i_hover + Ke*omega_hover;

% Initial conditions
i0 = i_hover;
omega0 = omega_hover;
z0 = 5;

% Altitude controller gains
Kp_z = 0.45;
Ki_z = 0;
Kd_z = 0.37;

% Hover calculations, agree with simulation
F_hover = m*g/N %[output:270c3a60]
omega_hover = sqrt(F_hover/kf) %[output:5442a012]
i_hover = (b*omega_hover + kq*omega_hover^2)/Kt %[output:9c10b564]
V_hover = r*i_hover + Ke*omega_hover %[output:5ad0fbd7]
RPM_hover = omega_hover*60/(2*pi) %[output:9aa4b713]

%body 
% Quadrotor geometry
l = 0.045;          % Center-to-motor distance (m)
d = l/sqrt(2);     % X/Y moment arm (m)

% Estimated moments of inertia (kg*m^2)
Ixx = 1.8e-5;
Iyy = 1.8e-5;
Izz = 3.6e-5;

Kp_roll = 0.03;
Kd_roll = 0.012;

Kp_pitch = 0.03;
Kd_pitch = 0.012;

Kp_yaw = 0.15;
Kd_yaw = 0.09;


%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":25.7}
%---
%[output:270c3a60]
%   data: {"dataType":"textualVariable","outputData":{"name":"F_hover","value":"0.0883"}}
%---
%[output:5442a012]
%   data: {"dataType":"textualVariable","outputData":{"name":"omega_hover","value":"1.5974e+03"}}
%---
%[output:9c10b564]
%   data: {"dataType":"textualVariable","outputData":{"name":"i_hover","value":"0.7569"}}
%---
%[output:5ad0fbd7]
%   data: {"dataType":"textualVariable","outputData":{"name":"V_hover","value":"1.7411"}}
%---
%[output:9aa4b713]
%   data: {"dataType":"textualVariable","outputData":{"name":"RPM_hover","value":"1.5254e+04"}}
%---
