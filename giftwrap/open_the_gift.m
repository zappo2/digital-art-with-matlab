%% Unwrapping a Gift Box

fig = figure('Name','Open the Gift Box','defaultAxesToolbarVisible','off');

% General Gift Box & Ribbon Patterns
pat = [0 .4 .6 1];
Zpat = zeros(4);
Cpat = Zpat+[0 1 0 0]'; % ribbon stripe
Cpat(:,:,2) = min(Zpat+[0 1 0 0]+[0 1 0 0]',1); % ribbon cross
trans = [ -.5 -.5 0; 1 0 0; 1 1 0; 0 1 0; 0 0 0; 1 0 0 ];
rot = [ 0 0 1 2 -1 0 ]; % quarter turns
clr = [ 2 1 1 1 1 2 ]; % 1 stripe, 2 cross
par = [ 1 2 2 2 2 6 ]; % parent side
bs=.4; % bow scale factor

% 2 Nested Boxes - differences for rotation and color
bzr = [ .5 1 ]; % zrotation difference
bclr = [ 0 2 ]; % color offset (2 colors per box)

% The bow on the gift geometry
N=21;
[X,Y,Z] = sph2cart(...
    (1+sqrt(5))*(1:N)*pi,...
    (linspace(.5,1,N).^.8+linspace(-.2,.2,N)'.*linspace(.8,1,N))*pi,...
    -(1-abs(linspace(-1,1,N)'.^2)));

% Colors
map=[0 .7 0; 1 0 0; 0 0 1; 1 1 0 ]; % Colors used
colormap(map);

% Create the 2 boxes
for bx=1:numel(bzr)
    txr = hgtransform; % root transform
    tx = hgtransform(txr, 'Matrix',makehgtform('zrotate', bzr(bx)*pi));
    srf = gobjects(0);

    % Create each side of the box from the box pattern variables.
    for sx=1:size(trans,1)
        H=hgtransform(tx(par(sx)),'Matrix',makehgtform('translate',trans(sx,:),'zrotate',rot(sx)*.5*pi)); % orientation
        tx(sx+1)=hgtransform(H); % Folding Transform
        srf(sx)=surface(tx(sx+1),pat,pat,Zpat,Cpat(:,:,clr(sx))+bclr(bx),'FaceColor','flat','EdgeColor','none');
    end
    
    % Put a bow on the top
    bowtx=hgtransform('Parent',tx(end),'Matrix',makehgtform('scale',bs,'translate',[.5/bs .5/bs -.2]));
    rib=streamribbon(...
        mat2cell([reshape(X,[],1),reshape(Y,[],1),reshape(Z,[],1)],repelem(N,N))',...
        mat2cell(repmat([pi/2;zeros(N-1,1)],N,1),repelem(N,N))',.3);
    set(rib,'Parent',bowtx,'FaceColor',map(bclr(bx)+2,:),'EdgeColor','none');

    % Change up materials on our objects
    material(srf, [.6 .9 .3 2 .5]); % soft lighting for package
    material(rib, [.3 .9 1 20 1]); % shiny foil for ribbon

    % Save xform handles for unfolding, and surface for alpha
    BX(bx,:)=[ txr, tx(2:end) ];
    SRF(bx,:)=[srf(:);rib(:)]';
end

% Configure Axes
daspect([1 1 1]);
view(3)
axis([-2.5 2.5 -2.5 2.5 -.5 2.5],'off')

camlight
camzoom(2);

% Open the Box in 2 phases, 40 frames each
nframes = 40;

folds = linspace(-pi/2,0,nframes);
spindir = [1 -1];

boxloop = 1; % Box unfolding
foldloop = 0;

% Loop until the figure is closed
while isgraphics(fig)
    foldloop = foldloop+1;
    if foldloop > nframes
        foldloop = 1;
        boxloop = mod(boxloop,2)+1;
    end
    altbox = mod(boxloop,2)+1; % box flying in

    scale=foldloop/nframes;

    % Unfold the big box: skip root & box bottom
    set(BX(boxloop,3:end), 'Matrix', makehgtform('yrotate',folds(foldloop)));
    alpha(SRF(boxloop,:),1-scale);

    % Twirl and scale in the new box
    alpha(SRF(altbox,:),1);
    set(BX(altbox,3:end), 'Matrix', makehgtform('yrotate',-pi/2));
    srot = (1-scale)*pi*2;
    set(BX(altbox,1),'Matrix', ...
       makehgtform('scale',scale,'translate',[0 0 (1-scale)*3],...
                   'yrotate',srot*spindir(boxloop),'zrotate',srot))
    pause(1/32)
end
