% Extract
omega_ts   = out.get('omega_ts');
omega_m_ts = out.get('omega_m_ts');
t = omega_ts.Time;
omega = omega_ts.Data;
omega_m = omega_m_ts.Data;

e_m = omega - omega_m;

idx_dist = (t >= 2.5) & (t <= 3.2);

peak_dev_m = max(abs(e_m(idx_dist)));
IAE_dist_m = trapz(t(idx_dist), abs(e_m(idx_dist)));

peak_dev_m, IAE_dist_m
