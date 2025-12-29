function [out] = rad2servo(angle,nleg,type)

angleadj = 1023/(2*(5/6*pi))*(angle + 5/6*pi);

switch type
    
    case 'coxa'
        
        out = angleadj;
        
    case 'femur'
        
        if nleg == 1 || nleg == 3 || nleg == 5
            
        out = angleadj;
        
        else
            
            out = 1023/(2*(5/6*pi))*(-angle + 5/6*pi);
            
        end
        
    case 'tibia'
        
        if nleg == 1 || nleg == 3 || nleg == 5
            
        out = angleadj - 162;
        
        else
            
            out = 1023 - angleadj + 162;
            
        end
        
end

end