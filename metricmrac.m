% Extract
omega_ts   = out.get('omega_ts');
r_ts       = out.get('r_ts');
omega_m_ts = out.get('omega_m_ts');
u_sat_ts   = out.get('u_sat_ts');

t = omega_ts.Time;
omega = omega_ts.Data;
r = r_ts.Data;
omega_m = omega_m_ts.Data;
u = u_sat_ts.Data;

% Errors
e_r = r - omega;        % command tracking (compare PI vs MRAC)
e_m = omega - omega_m;  % model-following (MRAC objective)

% Windows
idx_all  = (t >= 0.5);
idx_step = (t >= 0.5) & (t <= 2.4);
idx_dist = (t >= 2.5) & (t <= 3.2);

% Metrics vs r
IAE_r = trapz(t(idx_all), abs(e_r(idx_all)));
ISE_r = trapz(t(idx_all), e_r(idx_all).^2);
peak_dev_r = max(abs(e_r(idx_dist)));
IAE_dist_r = trapz(t(idx_dist), abs(e_r(idx_dist)));

% Metrics vs omega_m
IAE_m = trapz(t(idx_all), abs(e_m(idx_all)));
ISE_m = trapz(t(idx_all), e_m(idx_all).^2);

% Control effort
U2 = trapz(t(idx_all), u(idx_all).^2);

% Step response metrics pre-disturbance
info5 = stepinfo(omega(idx_step), t(idx_step), 1, 'SettlingTimeThreshold', 0.05);

MRAC_metrics = table(IAE_r, ISE_r, IAE_m, ISE_m, U2, peak_dev_r, IAE_dist_r, ...
                     info5.Overshoot, info5.SettlingTime, info5.RiseTime)
