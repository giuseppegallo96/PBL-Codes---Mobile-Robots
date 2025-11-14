function rand_poses = generate_initial_distribution(X_MAX,X_MIN,Y_MAX,Y_MIN,theta_MAX,theta_MIN,sample_number)
% genera delle pose causali entro i limiti desiderati
    X_rand = X_MIN + rand(sample_number,1)*(X_MAX-X_MIN);
    Y_rand = Y_MIN + rand(sample_number,1)*(Y_MAX-Y_MIN);
    theta_rand = theta_MIN + rand(sample_number,1)*(theta_MAX-theta_MIN);
    rand_poses = [X_rand,Y_rand,theta_rand];
end