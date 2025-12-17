% Nominal parameters
a0 = 2;      % nominal damping/friction term
b0 = 1;      % nominal input gain

% Parameter changes (uncertainty)
Da = 1;      % a(t) increases by +1 at ta
ta = 4;      % time when friction increases

Db = -0.3;   % b(t) decreases by 0.3 at tb
tb = 3;      % time when gain drops

% Disturbance (load torque equivalent)
dStep = -0.8; % disturbance magnitude
td = 2.5;     % disturbance step time
am = 4;

Gamma1 = 30;     % adaptation gain for theta1 30
Gamma2 = 100;     % adaptation gain for theta2 100
sigma  = 0.5;   % leakage (prevents drift)
%ESO variables
wo = 20;        % observer bandwidth (start here)
l1 = 2*wo;
l2 = wo^2;
