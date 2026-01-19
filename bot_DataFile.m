% Simscape(TM) Multibody(TM) version: 24.1
% CLEANED DATA FILE - MODIFIED FOR MDH TABLE CONFORMANCE
% VariableName: smiData

%============= RigidTransform =============%
% Initialize
smiData.RigidTransform(13).translation = [0.0 0.0 0.0];
smiData.RigidTransform(13).angle = 0.0;
smiData.RigidTransform(13).axis = [0.0 0.0 0.0];
smiData.RigidTransform(13).ID = "";

% --- JOINT 1 (Base to Turret) ---
% MDH: alpha = 180, d = -400
smiData.RigidTransform(1).translation = [0 0 400]; % d_1 along Z (Applied here for base)
smiData.RigidTransform(1).angle = pi; % alpha_0 = 180 deg
smiData.RigidTransform(1).axis = [1 0 0]; % Rotate around X
smiData.RigidTransform(1).ID = "B[L0_Base-1:-:L1_Turret-1]";

smiData.RigidTransform(2).translation = [0 0 0]; 
smiData.RigidTransform(2).angle = 0; 
smiData.RigidTransform(2).axis = [0 0 0];
smiData.RigidTransform(2).ID = "F[L0_Base-1:-:L1_Turret-1]";

% --- JOINT 2 (Turret to Lower Arm) ---
% MDH: alpha = 90, a = 25
smiData.RigidTransform(3).translation = [25 0 0]; % a_1 along X
smiData.RigidTransform(3).angle = pi/2; % alpha_1 = 90 deg
smiData.RigidTransform(3).axis = [1 0 0]; % Rotate around X
smiData.RigidTransform(3).ID = "B[L1_Turret-1:-:L2_Lower_Arm-1]";

smiData.RigidTransform(4).translation = [0 0 0]; 
smiData.RigidTransform(4).angle = pi/2; % theta_offset (Home position adjustment)
smiData.RigidTransform(4).axis = [0 0 1]; % Rotate around Z
smiData.RigidTransform(4).ID = "F[L1_Turret-1:-:L2_Lower_Arm-1]";

% --- JOINT 3 (Lower to Upper Arm) ---
% MDH: alpha = 0, a = 560
smiData.RigidTransform(7).translation = [560 0 0]; % a_2 along X
smiData.RigidTransform(7).angle = 0; % alpha_2 = 0
smiData.RigidTransform(7).axis = [0 0 0];
smiData.RigidTransform(7).ID = "B[L2_Lower_Arm-1:-:L3_Upper_Arm-1]";

smiData.RigidTransform(8).translation = [0 0 0];
smiData.RigidTransform(8).angle = 0;
smiData.RigidTransform(8).axis = [0 0 0];
smiData.RigidTransform(8).ID = "F[L2_Lower_Arm-1:-:L3_Upper_Arm-1]";

% --- JOINT 4 (Upper Arm to Forearm) ---
% MDH: alpha = 90, a = 35, d = -515
smiData.RigidTransform(9).translation = [35 0 0]; % a_3 along X
smiData.RigidTransform(9).angle = pi/2; % alpha_3 = 90 deg
smiData.RigidTransform(9).axis = [1 0 0]; % Rotate around X
smiData.RigidTransform(9).ID = "B[L3_Upper_Arm-1:-:L4_Forearm-1]";

smiData.RigidTransform(10).translation = [0 0 515]; % d_4 along Z
smiData.RigidTransform(10).angle = 0;
smiData.RigidTransform(10).axis = [0 0 0];
smiData.RigidTransform(10).ID = "F[L3_Upper_Arm-1:-:L4_Forearm-1]";

% --- JOINT 5 (Forearm to Wrist) ---
% MDH: alpha = -90, a = 0
smiData.RigidTransform(11).translation = [0 0 0];
smiData.RigidTransform(11).angle = -pi/2; % alpha_4 = -90 deg
smiData.RigidTransform(11).axis = [1 0 0]; % Rotate around X
smiData.RigidTransform(11).ID = "B[L4_Forearm-1:-:L5_Wrist_Bend-1]";

smiData.RigidTransform(12).translation = [0 0 0];
smiData.RigidTransform(12).angle = 0;
smiData.RigidTransform(12).axis = [0 0 0];
smiData.RigidTransform(12).ID = "F[L4_Forearm-1:-:L5_Wrist_Bend-1]";

% --- JOINT 6 (Wrist to Tool) ---
% MDH: alpha = 90, a = 0
smiData.RigidTransform(5).translation = [0 0 0];
smiData.RigidTransform(5).angle = pi/2; % alpha_5 = 90 deg
smiData.RigidTransform(5).axis = [1 0 0]; % Rotate around X
smiData.RigidTransform(5).ID = "B[L5_Wrist_Bend-1:-:L6_Tool_Mount-1]";

smiData.RigidTransform(6).translation = [0 0 0];
smiData.RigidTransform(6).angle = 0;
smiData.RigidTransform(6).axis = [0 0 0];
smiData.RigidTransform(6).ID = "F[L5_Wrist_Bend-1:-:L6_Tool_Mount-1]";

% --- GROUND ---
smiData.RigidTransform(13).translation = [0 0 0];
smiData.RigidTransform(13).angle = 0;
smiData.RigidTransform(13).axis = [0 0 0];
smiData.RigidTransform(13).ID = "RootGround[L0_Base-1]";


%============= Solid =============%
% IMPORTANT: The Solid definitions below are kept original. 
% Note: Because the joint transforms above were changed to theoretical D-H values, 
% the visual CAD meshes (Solids) might appear offset or detached in the simulation 
% unless their CoM/Inertia frames are also updated to match the new D-H frames.

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(1).mass = 0.44798454592039538;  % kg
smiData.Solid(1).CoM = [-0.02996789370452059 16.60930700032079 1.8880643222014537];  % mm
smiData.Solid(1).MoI = [587.0045190099537 322.79523922672968 553.18399171055671];  % kg*mm^2
smiData.Solid(1).PoI = [17.322862086152831 0.32727986567910278 0.31168110595738091];  % kg*mm^2
smiData.Solid(1).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(1).opacity = 1;
smiData.Solid(1).ID = "L5_Wrist_Bend*:*Default";
%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(2).mass = 0.013916296749674916;  % kg
smiData.Solid(2).CoM = [-0.043384554888589728 -2.9009310314088694e-12 -72.478104401474098];  % mm
smiData.Solid(2).MoI = [1.6980071583373588 1.7074298809998305 3.0053697549168819];  % kg*mm^2
smiData.Solid(2).PoI = [0 -0.00054770661222477599 0];  % kg*mm^2
smiData.Solid(2).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(2).opacity = 1;
smiData.Solid(2).ID = "L6_Tool_Mount*:*Default";
%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(3).mass = 4.0353225362205221;  % kg
smiData.Solid(3).CoM = [0.3379934836434742 -0.49420234973111038 212.93018035279144];  % mm
smiData.Solid(3).MoI = [51615.804424926384 50660.794191931345 7340.1102531399374];  % kg*mm^2
smiData.Solid(3).PoI = [-235.6041195563752 -13.161028429953543 12.668727326119223];  % kg*mm^2
smiData.Solid(3).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(3).opacity = 1;
smiData.Solid(3).ID = "L4_Forearm*:*Default";
%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(4).mass = 10.507316102381555;  % kg
smiData.Solid(4).CoM = [-44.483047391497898 -0.050109219199778121 110.09234762525952];  % mm
smiData.Solid(4).MoI = [66670.778599451602 107320.01112776971 94825.695346775858];  % kg*mm^2
smiData.Solid(4).PoI = [-17.05191262349652 -1131.2726381757238 -98.523677461925701];  % kg*mm^2
smiData.Solid(4).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(4).opacity = 1;
smiData.Solid(4).ID = "L0_Base*:*Default";
%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(5).mass = 10.062289811798008;  % kg
smiData.Solid(5).CoM = [260.96218122363189 -8.3425523044444372 -4.4475868205898186];  % mm
smiData.Solid(5).MoI = [44695.477619551537 460542.35209354537 442936.39076240128];  % kg*mm^2
smiData.Solid(5).PoI = [125.56122360132775 -1007.4867574568964 1163.5427627862798];  % kg*mm^2
smiData.Solid(5).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(5).opacity = 1;
smiData.Solid(5).ID = "L2_Lower_Arm*:*Default";
%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(6).mass = 6.2751710007801149;  % kg
smiData.Solid(6).CoM = [7.9665829389082621 -2.0082091777618127 67.284793902028525];  % mm
smiData.Solid(6).MoI = [76204.756991022659 50077.613116799141 56267.76303454431];  % kg*mm^2
smiData.Solid(6).PoI = [-516.47218324981691 5301.0545603502687 -10.450805846584119];  % kg*mm^2
smiData.Solid(6).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(6).opacity = 1;
smiData.Solid(6).ID = "L1_Turret*:*Default";
%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(7).mass = 2.8741204440119787;  % kg
smiData.Solid(7).CoM = [10.478185559186977 16.068788176558058 0.024457137769990929];  % mm
smiData.Solid(7).MoI = [9841.1968856677577 8177.318934291985 11137.622884297332];  % kg*mm^2
smiData.Solid(7).PoI = [0.5535111027496199 -3.9395463017827645 -1403.0460172328294];  % kg*mm^2
smiData.Solid(7).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(7).opacity = 1;
smiData.Solid(7).ID = "L3_Upper_Arm*:*Default";
%============= Joint =============%
%X Revolute Primitive (Rx) %Y Revolute Primitive (Ry) %Z Revolute Primitive (Rz)
%X Prismatic Primitive (Px) %Y Prismatic Primitive (Py) %Z Prismatic Primitive (Pz) %Spherical Primitive (S)
%Constant Velocity Primitive (CV) %Lead Screw Primitive (LS)
%Position Target (Pos)
%Initialize the RevoluteJoint structure array by filling in null values.
smiData.RevoluteJoint(6).Rz.Pos = 0.0;
smiData.RevoluteJoint(6).ID = "";
smiData.RevoluteJoint(1).Rz.Pos = 0;  % deg
smiData.RevoluteJoint(1).ID = "[L0_Base-1:-:L1_Turret-1]";
smiData.RevoluteJoint(2).Rz.Pos = 0;  % deg (Adjusted for DH: 0 is now L-shape)
smiData.RevoluteJoint(2).ID = "[L1_Turret-1:-:L2_Lower_Arm-1]";
smiData.RevoluteJoint(3).Rz.Pos = 0;  % deg
smiData.RevoluteJoint(3).ID = "[L5_Wrist_Bend-1:-:L6_Tool_Mount-1]";
smiData.RevoluteJoint(4).Rz.Pos = 0;  % deg
smiData.RevoluteJoint(4).ID = "[L2_Lower_Arm-1:-:L3_Upper_Arm-1]";
smiData.RevoluteJoint(5).Rz.Pos = 0;  % deg
smiData.RevoluteJoint(5).ID = "[L3_Upper_Arm-1:-:L4_Forearm-1]";
smiData.RevoluteJoint(6).Rz.Pos = 0;  % deg
smiData.RevoluteJoint(6).ID = "[L4_Forearm-1:-:L5_Wrist_Bend-1]";