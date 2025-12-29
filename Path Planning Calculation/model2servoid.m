function [out] = model2servoid(nleg,type)

switch type
    
    case 'coxa'
        
        out = 1*(nleg == 1) + 2*(nleg == 2) + 13*(nleg == 3) + 14*(nleg == 4) + 7*(nleg == 5) + 8*(nleg == 6);
        
    case 'femur'
        
        out = 3*(nleg == 1) + 4*(nleg == 2) + 15*(nleg == 3) + 16*(nleg == 4) + 9*(nleg == 5) + 10*(nleg == 6);
        
    case 'tibia'
        
        out = 5*(nleg == 1) + 6*(nleg == 2) + 17*(nleg == 3) + 18*(nleg == 4) + 11*(nleg == 5) + 12*(nleg == 6);
        
end

end
