function poses = distribution_init(x_range,y_range,theta_range,n_split)

arguments
    x_range(1,2) {mustBeNumeric}
    y_range(1,2) {mustBeNumeric}
    theta_range(1,2) {mustBeNumeric}
    n_split {mustBeNumeric}
end
xi = x_range(1,1);
xf = x_range(1,2);
x = linspace(xi,xf,n_split);

yi = y_range(1,1);
yf = y_range(1,2);
y = linspace(yi,yf,n_split);

thetai = theta_range(1,1);
thetaf = theta_range(1,2);
theta = linspace(thetai,thetaf,8);

[x,y,theta] = ndgrid(x,y,theta);
poses = [x(:),y(:),theta(:)];
n = size(poses, 1);
prob = ones(n, 1) / n;
poses = [poses, prob];

end

