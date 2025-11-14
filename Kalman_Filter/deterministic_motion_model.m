function [new_pose] = deterministic_motion_model(old_pose, u)
    dt = 1;
    
    v = u(1);
    w = u(2);

    if w == 0
        w = eps;
    end
    
    x_old = old_pose(1);
    y_old = old_pose(2);
    theta_old = old_pose(3);

    r = v/w;
 
    x_new = x_old - r*sin(theta_old) + r*sin(theta_old + w*dt);
    y_new = y_old + r*cos(theta_old) - r*cos(theta_old + w*dt);

    theta_new = mod(theta_old + w*dt, 2*pi);
    new_pose = [x_new; y_new; theta_new];
end