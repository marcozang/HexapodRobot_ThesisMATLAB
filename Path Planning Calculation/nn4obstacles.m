
%% Ramp

patch([350 960 960 350],[470/2 470/2 -470/2 -470/2],[0 300 300 0],'k')

%% Marker Body Centre

plot3(temp.body.bodyPosX,temp.body.bodyPosY,temp.body.bodyPosZ+dim.height,'or')

%% Popper Book

posx = 350;
posy = -200;

patch([-210/2 210/2 210/2 -210/2] + posx,[135/2 135/2 -135/2 -135/2] + posy,[45 45 45 45],'g')
patch([-210/2 -210/2 -210/2 -210/2] + posx,[135/2 135/2 -135/2 -135/2] + posy,[0 45 45 0],'g')
patch([210/2 210/2 210/2 210/2] + posx,[135/2 135/2 -135/2 -135/2] + posy,[0 45 45 0],'g')
patch([-210/2 -210/2 210/2 210/2] + posx,[135/2 135/2 135/2 135/2] + posy,[0 45 45 0],'g')
patch([-210/2 -210/2 210/2 210/2] + posx,[-135/2 -135/2 -135/2 -135/2] + posy,[0 45 45 0],'g')

%% Obstacles Filled Space

angle = pi/10;

popperposx = 350;
popperposy = 150;

popperextr1 = [cos(angle) -sin(angle) ; sin(angle) cos(angle)]*[-135/2 210/2]';
popperextr2 = [cos(angle) -sin(angle) ; sin(angle) cos(angle)]*[135/2 210/2]';
popperextr3 = [cos(angle) -sin(angle) ; sin(angle) cos(angle)]*[135/2 -210/2]';
popperextr4 = [cos(angle) -sin(angle) ; sin(angle) cos(angle)]*[-135/2 -210/2]';

GEBposx = 350;
GEBposy = -200;

GEBextr1 = [cos(angle) -sin(angle) ; sin(angle) cos(angle)]*[-155/2 235/2]';
GEBextr2 = [cos(angle) -sin(angle) ; sin(angle) cos(angle)]*[155/2 235/2]';
GEBextr3 = [cos(angle) -sin(angle) ; sin(angle) cos(angle)]*[155/2 -235/2]';
GEBextr4 = [cos(angle) -sin(angle) ; sin(angle) cos(angle)]*[-155/2 -235/2]';

appleposx = 600;
appleposy = 0;

appleextr1 = [-135/2 460/2]';
appleextr2 = [135/2 460/2]';
appleextr3 = [135/2 -460/2]';
appleextr4 = [-135/2 -460/2]';

% patch([extr1(1) extr1(1) extr2(1) extr2(1)] + posx,[extr1(2) extr1(2) extr2(2) extr2(2)] + posy,[0 height height 0],'color')
% patch([extr2(1) extr2(1) extr3(1) extr3(1)] + posx,[extr2(2) extr2(2) extr3(2) extr3(2)] + posy,[0 height height 0],'color')
% patch([extr3(1) extr3(1) extr4(1) extr4(1)] + posx,[extr3(2) extr3(2) extr4(2) extr4(2)] + posy,[0 height height 0],'color')
% patch([extr4(1) extr4(1) extr1(1) extr1(1)] + posx,[extr4(2) extr4(2) extr1(2) extr1(2)] + posy,[0 height height 0],'color')
% patch([extr1(1) extr2(1) extr3(1) extr4(1)] + posx,[extr1(2) extr2(2) extr3(2) extr4(2)] + posy,[height height height height],'color')

patch([popperextr1(1) popperextr1(1) popperextr2(1) popperextr2(1)] + popperposx,[popperextr1(2) popperextr1(2) popperextr2(2) popperextr2(2)] + popperposy,[0 45 45 0],'g')
patch([popperextr2(1) popperextr2(1) popperextr3(1) popperextr3(1)] + popperposx,[popperextr2(2) popperextr2(2) popperextr3(2) popperextr3(2)] + popperposy,[0 45 45 0],'g')
patch([popperextr3(1) popperextr3(1) popperextr4(1) popperextr4(1)] + popperposx,[popperextr3(2) popperextr3(2) popperextr4(2) popperextr4(2)] + popperposy,[0 45 45 0],'g')
patch([popperextr4(1) popperextr4(1) popperextr1(1) popperextr1(1)] + popperposx,[popperextr4(2) popperextr4(2) popperextr1(2) popperextr1(2)] + popperposy,[0 45 45 0],'g')
patch([popperextr1(1) popperextr2(1) popperextr3(1) popperextr4(1)] + popperposx,[popperextr1(2) popperextr2(2) popperextr3(2) popperextr4(2)] + popperposy,[45 45 45 45],'g')

patch([GEBextr1(1) GEBextr1(1) GEBextr2(1) GEBextr2(1)] + GEBposx,[GEBextr1(2) GEBextr1(2) GEBextr2(2) GEBextr2(2)] + GEBposy,[0 40 40 0],'b')
patch([GEBextr2(1) GEBextr2(1) GEBextr3(1) GEBextr3(1)] + GEBposx,[GEBextr2(2) GEBextr2(2) GEBextr3(2) GEBextr3(2)] + GEBposy,[0 40 40 0],'b')
patch([GEBextr3(1) GEBextr3(1) GEBextr4(1) GEBextr4(1)] + GEBposx,[GEBextr3(2) GEBextr3(2) GEBextr4(2) GEBextr4(2)] + GEBposy,[0 40 40 0],'b')
patch([GEBextr4(1) GEBextr4(1) GEBextr1(1) GEBextr1(1)] + GEBposx,[GEBextr4(2) GEBextr4(2) GEBextr1(2) GEBextr1(2)] + GEBposy,[0 40 40 0],'b')
patch([GEBextr1(1) GEBextr2(1) GEBextr3(1) GEBextr4(1)] + GEBposx,[GEBextr1(2) GEBextr2(2) GEBextr3(2) GEBextr4(2)] + GEBposy,[40 40 40 40],'b')

patch([appleextr1(1) appleextr1(1) appleextr2(1) appleextr2(1)] + appleposx,[appleextr1(2) appleextr1(2) appleextr2(2) appleextr2(2)] + appleposy,[0 40 40 0],'w')
patch([appleextr2(1) appleextr2(1) appleextr3(1) appleextr3(1)] + appleposx,[appleextr2(2) appleextr2(2) appleextr3(2) appleextr3(2)] + appleposy,[0 40 40 0],'w')
patch([appleextr3(1) appleextr3(1) appleextr4(1) appleextr4(1)] + appleposx,[appleextr3(2) appleextr3(2) appleextr4(2) appleextr4(2)] + appleposy,[0 40 40 0],'w')
patch([appleextr4(1) appleextr4(1) appleextr1(1) appleextr1(1)] + appleposx,[appleextr4(2) appleextr4(2) appleextr1(2) appleextr1(2)] + appleposy,[0 40 40 0],'w')
patch([appleextr1(1) appleextr2(1) appleextr3(1) appleextr4(1)] + appleposx,[appleextr1(2) appleextr2(2) appleextr3(2) appleextr4(2)] + appleposy,[40 40 40 40],'w')
