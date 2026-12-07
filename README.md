# projectile-motion_matlab
A MATLAB Project to determine the impact of drag on the most optimal angle to launch a baseball at in projectile motion. 

# Overview
While making this project, I wanted to see how drag force affects the best angle to maximise range for a ball in semi-ideal conditions. In basic High School Physics, projectile motion is taught with only 4 major variables, velocity, split into horizontal and vertical, displacement, which can be used as either height or range, acceleration due to gravity and time. In this ideal conditions, it can be found that the maximum range is created when the launch angle is 45 degrees or pi/4 radians. However, this is not always the case in real life, due to the forces of drag, wind, density changes and other factors. Therefore I wanted to model how the best angle of launch changes when drag is taken into consideration. 

# Equations

For this project, I used the kinematics equations for the velocity and distance, and I used the drag equation <img width="127" height="21" alt="image" src="https://github.com/user-attachments/assets/bda99f33-c90c-4171-9c4b-49359d5bb3da" /> to find the drag force. 

# Assumptions
This project is built around the standard trajectory of a baseball, and so I assumed a perfectly spherical ball, with a mass 0.145kg, a drag coefficient of 0.47 and a cross sectional area of 0.0043. I also assumed that Air Density is constant at all heights, and that this ball works in ideal conditions, i.e no wind as well as other factors. Finally I took a launch speed of 40m/s, however this is not standard and can be made variable.
