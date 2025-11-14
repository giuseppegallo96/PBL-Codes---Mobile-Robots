function pose = sample_velocity_model(previous_pose,alpha,u_t)
    delta_t = 1;
    x = previous_pose(1);
    y = previous_pose(2);
    theta = previous_pose(3);
    v = u_t(1);
    w = u_t(2);
    % Applicazione del rumore sull'input
    v_hat = v + sample_normal_distribution(alpha(1)*v+alpha(2)*w);
    w_hat = w + sample_normal_distribution(alpha(3)*v+alpha(4)*w);
    gamma_hat = sample_normal_distribution(alpha(5)*v+alpha(6)*w);
    if w_hat == 0
        w_hat = eps; % caso raggio di curvatura infinito
    end
    r_hat = v_hat/w_hat;
    x = x - r_hat*sin(theta) + r_hat*sin(theta+w_hat*delta_t);
    y = y + r_hat*cos(theta) - r_hat*cos(theta+w_hat*delta_t);
    theta = theta + w_hat*delta_t + gamma_hat*delta_t;

    pose = [x,y,theta];

end