function [out] = loadadjust(load,ind)

if ind == 1 || ind == 2 || ind == 13 || ind == 14 || ind == 7  || ind == 8 || ind == 2 || ind == 4 || ind == 16 || ind == 10 || ind == 6 || ind == 18 || ind == 12
    
    out = load.*(load <= 1023) + -(load - 1024).*(load >= 1024);
    
else 
    
    out = -(load.*(load <= 1023) + -(load - 1024).*(load >= 1024));

end

end

