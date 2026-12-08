%% Poinsettia
N = 30; % resolution along leaf
M = 21; % resolution across leaf
H = .8; % max tilt of leaf
bractclr = [1 0 0];
leafclr = [0 .5 .1];
cyathiaclr = [1 1 0];
Zscale = .2; % scale from spine to leaf edge
Nleaf = 18; % number of leaves and bracts
Nbract = Nleaf-5; % number of bracts

% Control pts for bract perimeter
Xc = [0 0.2 0.5 1.0 1.7 2.70 3.1];
Yc = [0 0.5 0.8 .95 0.8 0.09 0.02];
xx = linspace(0,Xc(end),N);
yy = spline(Xc,Yc,xx); % Spline 1/2 a leaf

% Compute Bract surface
Yd = interp1([-1 1],[-yy;yy],linspace(-1,1,M));
Zd = abs(linspace(-1,1,M)').^0.5.*(yy*Zscale) + linspace(0,H,N);

% Fibonacci Spiral Points for Bract and Leaves
n = 1:Nleaf;
r = (n/Nleaf).^.3;
theta = n * pi*(1+sqrt(5));

% Create each bract/leaf in the spiral
newplot
for k=1:Nleaf
    % r is a scale, theta is rotation around Z
    tx = hgtransform('Matrix',makehgtform('translate',[0 0 -k*.05],...
                                          'scale',r(k),...
                                          'zrotate',theta(k)));
    Cd = Zd/max(Zd(:)) + (k<=Nbract);
    surface(tx, xx+.1,Yd,Zd,Cd);
end
% Add the little Cyathia (flowers) in the middle
hold on
cr = sqrt(n)*.06; % distance from center
plot(cos(theta).*cr,sin(theta).*cr,'o',... reuse leaf spiral
     'MarkerSize',4,'LineWidth',1,... % small green w/ yellow center marker
     'MarkerEdgeColor',leafclr,'MarkerFaceColor',cyathiaclr);
hold off
% Configure visuals
shading interp
lighting gouraud
material([.6 .9 .3 2 .5])
colormap(gca,interp1([1 100 101 200],...
                     [leafclr*.4;leafclr; bractclr*.4; bractclr],...
                     1:200))
caxis([0 2])
view([-22 50])
axis equal tight off
camlight
