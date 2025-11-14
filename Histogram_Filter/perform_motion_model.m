function newpose = perform_motion_model(oldpose,u,alpha)
% calcola la nuova posa a partire dai comandi e la vecchia posa
% defining time step
delta = 1;
v = u(1);
w = u(2);
% creating noisy commands
v_hat = v + (alpha(1)*v+alpha(2)*w)*randn;
w_hat = w + (alpha(3)*v+alpha(4)*w)*randn;
gamma_hat = (alpha(5)*v+alpha(6)*w)*randn;
if w_hat == 0
    w_hat = eps; % handle the case for infinite curvature radius
end
r_hat = v_hat/w_hat;
% calculating new pose
x = oldpose(1,1);
y = oldpose(1,2);
theta = oldpose(1,3);
x = x - r_hat*sin(theta) + r_hat*sin(theta+w_hat*delta);
y = y + r_hat*cos(theta) - r_hat*cos(theta+w_hat*delta);
theta = theta + w_hat*delta + gamma_hat*delta;
newpose = [x y theta];
end

