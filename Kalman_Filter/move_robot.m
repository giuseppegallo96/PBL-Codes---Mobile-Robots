function newpose = move_robot(oldpose,u,alpha_real)
    % calcola la nuova posa a partire dai comandi e la vecchia posa
    delta = 1;
    v = u(1);
    w = u(2);
    % generazione dei comandi rumorosi
    v_hat = v + (alpha_real(1)*v+alpha_real(2)*w)*randn;
    w_hat = w + (alpha_real(3)*v+alpha_real(4)*w)*randn;
    gamma_hat = (alpha_real(5)*v+alpha_real(6)*w)*randn;
    if w_hat == 0
        w_hat = eps; % gestisce caso raggio infinito
    end
    r_hat = v_hat/w_hat;
    % calcolo nuova posa
    x = oldpose(1,1);
    y = oldpose(1,2);
    theta = oldpose(1,3);
    x = x - r_hat*sin(theta) + r_hat*sin(theta+w_hat*delta);
    y = y + r_hat*cos(theta) - r_hat*cos(theta+w_hat*delta);
    theta = theta + w_hat*delta + gamma_hat*delta;
    newpose = [x y theta];
end

