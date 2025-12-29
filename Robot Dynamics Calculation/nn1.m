figure(1)

subplot(3,1,1)
plot(coxa.Time,coxa.Data)
hold on
plot(dynres.time,dynres.Torque(10,:))
ylabel("Torque [N*m]")
legend("SimMechanics Simulation","Dynamic Alorithm")

subplot(3,1,2)
plot(femur.Time,femur.Data)
hold on
plot(dynres.time,dynres.Torque(11,:))
ylabel("Torque [N*m]")

subplot(3,1,3)
plot(tibia.Time,tibia.Data)
hold on
plot(dynres.time,dynres.Torque(12,:))
ylabel("Torque [N*m]")
xlabel("Time [s]")