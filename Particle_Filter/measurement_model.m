function prob = measurement_model(pose_estim,z,map)
    sigma = 1;
    z_estim = vecnorm(map-pose_estim);
    err = z - z_estim;
    prob = prod(normpdf(err,0,sigma));
end