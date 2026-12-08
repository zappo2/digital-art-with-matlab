%% Teardrop Shaped Ornament
n=200;        % Resolution around the drop
vstretch=3;   % How tall is the vertical radius?
nbumps=6;     % Number of bumps
spiralness=.7;% How many spirals around?
map=[1 1 1;0 1 0;1 0 0]; % colors to use

theta=linspace(-.5,.5,n);
dtheta=linspace(0,2,n);
R=1+sinpi(nbumps*dtheta'-2*nbumps*spiralness*theta)/10;
X=cospi(dtheta)'.*(1-sinpi(theta)).*cospi(theta).*R;
Y=sinpi(dtheta)'.*(1-sinpi(theta)).*cospi(theta).*R;
Z=repmat((1-sinpi(theta))*vstretch,n,1);

% Draw
surf(X,Y,Z,R)
shading interp
lighting gouraud
axis tight equal off
colormap(map)
camlight
material([.5 .7 .9 20 1])
