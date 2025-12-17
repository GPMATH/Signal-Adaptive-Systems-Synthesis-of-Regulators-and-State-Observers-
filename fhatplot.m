u1 = out.get('u_mrac_cmd_ts');    % before ESO
u2 = out.get('u_cmd_total_ts');   % after ESO subtraction
u3 = out.get('u_sat_ts');         % applied to plant
t  = u1.Time;

du12 = max(abs(u1.Data - u2.Data));
du23 = max(abs(u2.Data - u3.Data));

du12, du23
