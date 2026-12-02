%% --- PART 1: TIME DOMAIN (Your Existing Flow) ---
f  = 1e6;          % Signal frequency = 1 MHz
fs = 20e6;         % Sampling frequency = 20 MHz
A  = 1;            % Amplitude = 1 V
T  = 10e-6;        % 10 microseconds (exact integer cycles prevent smearing)

t = 0 : 1/fs : T - 1/fs;   % Exact 200 samples (10 full cycles)
y = A * sin(2 * pi * f * t);

%% --- PART 2: FREQUENCY DOMAIN (5-Step FFT Flow) ---
% Step 1: Measure total samples
N = length(y);

% Step 2: Run raw FFT
Y_raw = fft(y);

% Step 3: Magnitude & normalize (2-sided)
P2 = abs(Y_raw / N);

% Step 4: Keep positive half & double energy (1-sided)
P1 = P2(1 : floor(N/2) + 1);
P1(2 : end-1) = 2 * P1(2 : end-1);

% Step 5: Create frequency axis & plot
f_axis = fs * (0 : floor(N/2)) / N;

figure;
subplot(2,1,1);
plot(t * 1e6, y, 'LineWidth', 1.5);
grid on;
xlabel('Time (\mus)');
ylabel('Amplitude (V)');
title('Time Domain: 1 MHz Sine Wave');

subplot(2,1,2);
plot(f_axis / 1e6, P1, 'r', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (MHz)');
ylabel('Amplitude (V)');
title('Frequency Domain: Single-Sided FFT');



To plot a single-sided FFT in MATLAB without forgetting, follow a 5-step workflow: Measure Length, Run FFT, Normalize Amplitude, Keep Half, and Build Frequency Axis.
Think of the raw fft() function as giving you a raw, unscaled, double-sided list of complex numbers. The remaining four steps simply clean up that list so the height matches your real voltage (in Volts) and the horizontal axis matches real frequencies (in MHz).

The 5-Step MATLAB FFT Code Flow


1. Find the Total Number of Samples (N)

First, check how many data points are inside your sine wave vector y.
• Formula: N = length(y);
• Why we need it: MATLAB uses N to scale the spike height accurately and to divide the frequency axis into equal bins.

2. Compute the Raw FFT (Y_raw)

Pass your time-domain signal y into MATLAB's built-in fft() function.
• Formula: Y_raw = fft(y);
• Memory Trick: Raw FFT output has two quirks: it contains complex numbers (amplitude + phase) and its values are multiplied by N.

3. Take Magnitude and Normalize (P2)

Strip away the complex phase using abs() and divide by N to bring the numbers back to real-world scale.
• Formula: P2 = abs(Y_raw / N);
• Memory Trick: Call it P2 because it is still a 2-sided spectrum (containing both positive and negative frequencies).

4. Keep Only the Positive Half (P1)

Slice P2 in half so you only keep positive frequencies (0 Hz up to fs/2), and multiply the middle bins by 2 to recover the energy from the discarded negative half.
• Formulas:matlab
P1 = P2(1 : floor(N/2) + 1);
P1(2 : end-1) = 2 * P1(2 : end-1);
Use code with caution.
• Memory Trick: Call it P1 for 1-sided spectrum. You multiply 2 : end-1 by 2 because DC (1) and Nyquist (end) do not have negative mirror twins.

5. Build the Frequency Axis (f_axis) and Plot

Create a matching list of frequencies from 0 to fs/2 so MATLAB knows where to place your 1 MHz spike.
• Formula: f_axis = fs * (0 : floor(N/2)) / N;
• Plot Trick: Divide f_axis by 1e6 inside plot() so the X-axis displays clean MHz (0, 1, 2, 3...).
