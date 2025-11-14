function F_u = Fu(pose,u)
dt = 1;

v = u(1);
w = u(2);

if w == 0
    w = eps;
end

x = pose(1);
y = pose(2);
theta = pose(3);

F_u = [(sin(theta + dt*w) - sin(theta))/w, (v*(sin(theta) - sin(theta + dt*w) + dt*w*cos(theta + dt*w)))/w^2;
       -(cos(theta + dt*w) - cos(theta))/w, (v*(cos(theta + dt*w) - cos(theta) + dt*w*sin(theta + dt*w)))/w^2;
       0, dt];

end

