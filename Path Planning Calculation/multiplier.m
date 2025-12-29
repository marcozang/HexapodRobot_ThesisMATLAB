function [out] = multiplier(GaitType)

RIPPLE_SPEED = 1;
AMBLE_SPEED = 3;
TRIPOD_SPEED = 5;
TOP_SPEED = 10;

for i = 1:length(GaitType)
    
    switch char(GaitType(i))
        
        case {'RIPPLE_SMOOTH'}
            out(i) = RIPPLE_SPEED;
            
        case {'AMBLE_SMOOTH'}
            out(i) = AMBLE_SPEED;
            
        case {'RIPPLE'}
            out(i) = RIPPLE_SPEED;
            
        case {'AMBLE'}
            out(i) = AMBLE_SPEED;
            
        case {'TRIPOD'}
            out(i) = TOP_SPEED;
            
        case {'TRIPOD_SMOOTH'}
            out(i) = TRIPOD_SPEED;
            
        case {'NONE'}
            out(i) = 0;
            
    end
    
end

end