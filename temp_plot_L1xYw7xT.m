% MATLAB script to plot a sine wave
% Generated randomly

% Define time vector
t = 0:0.01:2*pi;

% Define sine wave
y = sin(t);

% Plot the sine wave
figure;
plot(t, y, 'b-', 'LineWidth', 2);
xlabel('Time (radians)');
ylabel('Amplitude');
title('Sine Wave');
grid on;
