clear all; close all; clc;
dx = 50e-6;              
Nx = 200;        
Ny = 200;         
kgrid = kWaveGrid(Nx, dx, Ny, dx);

medium.sound_speed = 1480 * ones(Nx, Ny);    
medium.density = 1000 * ones(Nx, Ny);       
bone_start = round(Nx/2);
medium.sound_speed(bone_start:end, :) = 1540; 
medium.density(bone_start:end, :) = 1500;    
source.p0 = zeros(Nx, Ny);

source_x = round(5e-3 / dx);
source_y = round(1e-3 / dx);
radius_source = 50e-6;  
disc = makeDisc(Nx, Ny, source_x, source_y, round(radius_source/dx));
source.p0 = 20 * disc; 

center_x = 5e-3 / dx;
center_y = 5e-3 / dx;
radius_array = 4e-3 / dx; 
num_sensors = 50;

sensor.mask = zeros(Nx, Ny);
sensor_positions = zeros(num_sensors, 2);

for i = 1:num_sensors
    angle = 2*pi*(i-1)/num_sensors;
    pos_x = round(center_x + radius_array * cos(angle));
    pos_y = round(center_y + radius_array * sin(angle));
   
    pos_x = max(1, min(Nx, pos_x));
    pos_y = max(1, min(Ny, pos_y));
    
    sensor.mask(pos_x, pos_y) = 1;
    sensor_positions(i, :) = [pos_x, pos_y];
end

kgrid.makeTime(medium.sound_speed);
kgrid.dt = 5e-9;  % time step [s]
kgrid.Nt = 2000;  % number of time steps

input_args = {'DataCast', 'single', 'PlotSim', true, 'RecordMovie', false, 'MovieName', 'ultrasound_sim'};

try
   
    sensor_data = kspaceFirstOrder2D(kgrid, medium, source, sensor, input_args{:});
catch
    try
        sensor_data = kWaveFirstOrder2D(kgrid, medium, source, sensor, input_args{:});
    catch
        error('Could not find k-Wave simulation function. Please check k-Wave installation.');
    end
end

fprintf('Simulation completed\n');

receiver1_x = round(5e-3 / dx);
receiver1_y = round(1e-3 / dx);
[~, sensor1_idx] = min(sum((sensor_positions - [receiver1_x, receiver1_y]).^2, 2));

receiver2_x = round(5e-3 / dx);
receiver2_y = round(9e-3 / dx);
[~, sensor2_idx] = min(sum((sensor_positions - [receiver2_x, receiver2_y]).^2, 2));

figure();

subplot(2,1,1);
plot(kgrid.t_array*1e6, sensor_data(sensor1_idx, :), 'LineWidth', 1.5);
xlabel('Time (\mus)'); ylabel('Pressure (Pa)');
title('Receiver 1 at (5mm, 1mm)');
grid on;

subplot(2,1,2);
plot(kgrid.t_array*1e6, sensor_data(sensor2_idx, :), 'LineWidth', 1.5);
xlabel('Time (\mus)'); ylabel('Pressure (Pa)');
title('Receiver 2 at (5mm, 9mm) ');
grid on;


figure();
imagesc(kgrid.t_array*1e6, 1:num_sensors, sensor_data);
colorbar;
xlabel('Time (\mus)'); ylabel('Sensor Number');
title('Received Signals at All 50 Sensors');
colormap(jet);



