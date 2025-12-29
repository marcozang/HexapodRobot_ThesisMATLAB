
plot(linspace(0,100,601),rad2deg(servo2rad(outvarsaux.pos4,2,'femur')))

plot(linspace(0,100,601),rad2deg(servo2rad(outvarsaux.pos16,4,'femur')))

xlabel('Operation Completion [%]')
ylabel('Angle [deg]')
legend('NUKE and Feed-forward control only','Complete control architecture')