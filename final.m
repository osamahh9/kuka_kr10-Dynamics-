clear; clc; close all;
sim_link = timeseries(zeros(6,1), 0); 
Position = sim_link;
Velosity= sim_link;
Torque = sim_link;


kuka = importrobot('body.slx'); 
kuka.DataFormat = 'column'; 
end_effector = 'Body6';

ik = inverseKinematics('RigidBodyTree',kuka); 
weights = [0.25 0.25 0.25 1 1 1];


q0 = [0 0 -pi/2 0 0 0]'; 

q1_4 = [ 0.6              0.6            (3-sqrt(2))/5    (3-sqrt(2))/5     0.6          
         0.2             -0.2            -0.2              0.2              0.2                   
        (2*sqrt(2))/5   (2*sqrt(2))/5     0.2*sqrt(2)      0.2*sqrt(2)     (2*sqrt(2))/5 ];

T_06 = getTransform(kuka,q0,end_effector);
R_06 = tform2rotm(T_06);
R_ofs = [0   -1    0;
         0    0    1;
        -1    0    0];

R = R_06 * R_ofs;

istedik_T_06 = [0    1    0     0.6          ;
                0    0    1     0.2          ;
                1    0    0    (2*sqrt(2))/5 ;
                0    0    0    1.0          ];


ilkD = ik(end_effector, istedik_T_06, weights, q0);

adim = 2/0.05;
[D1,~,~] = trapveltraj([q0, ilkD], adim);

D2 = []; 
sonD = ilkD;

for i = 1:4
    T = transformtraj( ...
                        trvec2tform(q1_4(:,i)')   * rotm2tform(R), ...
                        trvec2tform(q1_4(:,i+1)') * rotm2tform(R), ...
                        [0 1.5], ...
                        0:.05:1.5);
    
    for k = 1 : size(T,3)
        sonD = ik(end_effector, T(:,:,k), weights, sonD);
        D2 = [D2, sonD];
    end
end

[D3,~,~] = trapveltraj( [D2(:,end), q0] , adim);

J = [D1, D2, D3];

sim_link = timeseries(J', linspace(0, 10, size(J,2)));

Position = sim_link;
Velosity= sim_link;
Torque = sim_link;

