# Quadrotor Digital Twin & Real-Time Embedded Control System


Develop a physics-based simulation and real time embedded control system for quadrotor using first-principal dynamic modeling, closed loop PID control, FreeRTOS firmware and custom PCB hardware. 

Objectives 
- first princpials model of quadrotor dynamic, with motor response, thrust torque and 6 DOF
- Desgin and tune PID controllers for altitude, roll, pitch and yaw 
- Implemeent real time controls algothrims in embedded C/C++
- Design STM32-based flight controller PCB
- Integrate sensor acquistion, motor control and communication interfaces. 
- Develop SIL and HIL testing infrastructure
- Develop simulated system behaviour against experimental measurment 



Desired state --> PID controller --> motor mixing --> quadrotor dynamics --> sensor feedback 

Technology/Tools 
- MATLAB, Simulink ,C/C++, FreeRTOS, STM32, KiCad, Python, Git

Features 
- PWM motor control
- Hardware timers and interrupts
- I2C, SPI, and UART communication
- CAN communication
- FreeRTOS task synchronization
- Fault detection and watchdog monitoring
- Real-time telemetry

Bitcraze 7x20 mm brushed DC motor
