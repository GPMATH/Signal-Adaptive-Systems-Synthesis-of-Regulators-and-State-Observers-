% Extract signals from the SimulationOutput
omega_ts   = out.get('omega_ts');
r_ts       = out.get('r_ts');
omega_m_ts = out.get('omega_m_ts');
u_sat_ts   = out.get('u_sat_ts');

% Now you can access Time/Data
t     = omega_ts.Time;
omega = omega_ts.Data;
r     = r_ts.Data;
omega_m = omega_m_ts.Data;
u_sat = u_sat_ts.Data;
