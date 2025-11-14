function prob = measurement_model(pose_estim, laser_data, map)
pose_estim = pose_estim(1:2);
% calculating probability of the measurement error
var = 8; % laser data variance
% expected z based on the estimated position
z_exp = vecnorm(pose_estim' - map');
% comparing expected z to real laser data finding error
mu = laser_data - z_exp;
% calculating probability of the error with a gaussian model
prob = prod(normpdf(mu,0,var));
end