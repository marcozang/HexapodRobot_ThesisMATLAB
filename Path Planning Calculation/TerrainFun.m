function[out] = TerrainFun(TerrainType)

switch char(TerrainType)
    
    case {'RAMP'}
        
        %% Terrain Data
        
        alpha = 0;
        beta = -0.2915;
        origin = [350 ; 0 ; 0];
        
        %% Terrain Creation
        
        roty = [cos(beta) 0 sin(beta) 0 ; 0 1 0 0 ; -sin(beta) 0 cos(beta) 0 ; 0 0 0 1];
        rotx = [1 0 0 0 ; 0 cos(alpha) -sin(alpha) 0 ; 0 sin(alpha) cos(alpha) 0 ; 0 0 0 1];

        M = roty*rotx;
        
        v = M*[0 0 1 1]';
        
        d = -v(1:3)'*origin;
        
        zt = @(x,y) x.*0 -(x*v(1) + y*v(2) + d)/v(3).*(x > origin(1));
        dztdx = @(x,y) x.*0 -v(1)/v(3).*(x > origin(1));
        dztdy = @(x,y) x.*0 -v(2)/v(3).*(x > origin(1));
        
        out.plottype = 1;
        
    case {'STAIRCASE'}
        
        %% Terrain Data
        
        step_height = 80;
        origin = 300;
        
        %% Terrain Creation
        
        lininterp = @(x,y,x1,x2,z1,z2) z1 + (x - x1)/(x2 - x1)*(z2 - z1);
        
        zt = @(x,y) (0.*(mod(x,origin) <= origin-10) + lininterp(mod(x,origin),y,origin-10,origin,0,step_height).*(mod(x,origin) > origin-10)) + floor(x/origin)*step_height;
        dztdx = @(x,y) (0.*(mod(x,origin) <= origin-10) + step_height/10.*(mod(x,origin) > origin-10));
        dztdy = @(x,y) x.*0;
        
        out.plottype = 2;
        
        out.origin = origin;
        
    case {'FLAT'}
        
        zt = @(x,y) x.*0;
        dztdx = @(x,y) x.*0;
        dztdy = @(x,y) x.*0;
        
        out.plottype = 1;
        
    case {'OBSTACLE'}
        
        zt = @(x,y) 50.*(x >= 260).*(x < 500).*(y >= 100).*(y < 270);
        dztdx = @(x,y) x.*0;
        dztdy = @(x,y) x.*0;
        
        out.plottype = 1;
        
    case {'STEP'}
        
        origin = 250;
        step_height = 150;
        
        zt = @(x,y) step_height*(x > origin-10);
        dztdx = @(x,y) x.*0;
        dztdy = @(x,y) x.*0;
        
        out.plottype = 2;
        
        out.origin = origin;
        
        case {'STEPS'}
        
        step_length = 120;
        step_height = 55;
        origin = 520;
        
        zt = @(x,y) step_height*(x > origin).*(x <= origin + step_length) + 2*step_height*(x > origin + step_length).*(x <= origin + 2*step_length) + 3*step_height*(x > origin + 2*step_length);
        dztdx = @(x,y) x.*0;
        dztdy = @(x,y) x.*0;
        
        out.plottype = 4;
        
        out.origin = origin;
        
    case {'SINUSOIDAL'}
        
        zt = @(x,y) 50*(cos(x/100) + sin(y/100));
        dztdx = @(x,y) 50*(-sin(x/100)/100);
        dztdy = @(x,y) 50*(cos(y/100)/100);
        
        out.plottype = 3;
        
    case {'SINUSOIDAL_LINEAR'}
        
        zt = @(x,y) 50*(cos(x/100) + sin(y/100)) - sqrt(x.^2 + y.^2)/2;
        dztdx = @(x,y) 50*(-sin(x/100)/100) - x./(2*sqrt(x.^2 + y.^2));
        dztdy = @(x,y) 50*(cos(y/100)/100) - y./(2*sqrt(x.^2 + y.^2));
        
        out.plottype = 3;
        
    otherwise
        error('%s Terrain type not recognized', TerrainType);
end


out.fun = zt;
out.dfundx = dztdx;
out.dfundy = dztdy;

end