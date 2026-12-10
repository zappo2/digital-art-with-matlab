%% Candy Cane

N = 60;      % Resolution
rat = 2;     % Stretch ratio for the cane
radius = .4; % Of cane tube
nstripe = 2; % # of stripes
nrot = 4;    % # of 1/2 twists in the cane
canelen = 3; % Length of the cane under the curve

% Compute path through center of cane
theta = linspace(1,0,N);
Xt = [ -ones(1,N) cospi(theta) ];
Yt = [ linspace(-canelen,-canelen/N,N) sinpi(theta) ];

% Compute matrices for the rotating circle around the path
ctheta = linspace(-1,1,N)'+linspace(0,nrot,N*2);
Xc = cospi(ctheta); % circle in X/Z plane
Zc = sinpi(ctheta);
cap = zeros(N,1); % Cap at end of the cane

% Cane Mesh: Xt & Yt are both the angle vector and X/Y locations
Nx = [cap+Xt(1), radius*Xc.*Xt+Xt, cap+Xt(end)];
Ny = [cap+Yt(1)*rat, radius*Xc.*max(Yt,0)+Yt*rat, cap+Yt(end)*rat ];
Nz = [cap, radius*Zc, cap];
% Simple linear stripes are twisted by the geometry
Nc = abs(cospi(linspace(0,nstripe,N)))' .* ones(1,N*2+2);

% Draw the cane
surf(Nx,Ny,Nz,Nc)
colormap([ones(3); 1 0 0]) % mostly white and red stripe
axis tight equal off
view([340 65])
shading interp
lighting gouraud
camlight
