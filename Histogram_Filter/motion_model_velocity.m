function [prob] = motion_model_velocity(p_old, p_t, u_t, alpha)
    dt = 1;

    v = u_t(1);
    w = u_t(2);

    x_old = p_old(1);
    y_old = p_old(2);
    theta_old = p_old(3);
    
    x_t = p_t(1);
    y_t = p_t(2);
    theta_t = p_t(3);

    mu = 1/2*((x_old-x_t)*cos(theta_old) + (y_old-y_t)*sin(theta_old))/((y_old-y_t)*cos(theta_old) - (x_old-x_t)*sin(theta_old));
    if isnan(mu) || isinf(mu) % stessa posa
        mu = 0;
    end
    x_star = (x_old+x_t)/2 + mu*(y_old-y_t);
    y_star = (y_old+y_t)/2 + mu*(x_t-x_old);
    r_star = sqrt((x_old-x_star)^2 + (y_old-y_star)^2);
    delta_theta = atan2(y_t-y_star, x_t-x_star) - atan2(y_old-y_star, x_old-x_star);

    v_hat = delta_theta/dt*r_star;
    w_hat = delta_theta/dt;
    gamma_hat = theta_t - theta_old/ dt;

    v_tilde = v-v_hat;
    w_tilde = w-w_hat;
    gamma_tilde = gamma_hat-w_hat;

    p_v = normpdf(v_tilde, 0, sqrt(alpha(1)*v^2+alpha(2)*w^2)); % probabilità di ottenere 'w_tilde' dalla distribuzione norm(0, alpha(1)*v^2+alpha(2)*w^2)
    p_w = normpdf(w_tilde, 0, sqrt(alpha(3)*v^2+alpha(4)*w^2));
    p_gamma = normpdf(gamma_tilde, 0, sqrt(alpha(5)*v^2+alpha(6)*w^2));
    prob = p_v*p_w*p_gamma;
end
