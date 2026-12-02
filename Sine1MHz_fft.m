%% --------------- FFT Plot for 1MHz Sine Wave -----------------------
%1. Define Signal parameters 
f	  = 1e6;   % 1MHz Signals 
fs 	= 20e6;  % 20 MSPS
A	  = 1;     % Amplitude 
T	  = 5e-6;  % No.of Cycles 

%2. Time vector (Start : Step : Stop)
t 	= 0:1/fs:T;

%3. Calculate sine wave 
y 	= A * sin(2 * pi * f * t);

% ------------ FFT ---------------
%1. Number of samples 
N 	= length(y);

%2. Raw fft which is having complex numbers (Amplitude + Phase)
y_raw = fft(y);

%3. Magnitude & Normalize - To bring the numbers back to real world , it is 2-sided signal
P2	= abs(y_raw/N);

%4. Keep Positive half and double energy(1 sided)
P1 	= P2(1:floor(N/2)+1);  % floor - ensure index is always whole integer even N is odd
P1(2:end-1) = 2 * P1(2:end-1); // multiply positive half by 2 brings it back to 1V 

%5. Create Frequency axis 
faxis = fs * ((0:floor(N/2))/N);

figure;
subplot(2,1,1); % row , col ,pos
plot(t * 1e6 , y , 'LineWidth',1.5);
xlabel('Time usec');
ylabel('Amplitude V');
title('Time Domain 1MHz Sine Signal ');
grid on;

subplot(2,1,2); % row , col ,pos
plot(faxis / 1e6 , P1 , 'r' , 'LineWidth',1.5);
xlabel('Frequency MHz');
ylabel('Amplitude V');
title('Frequency Domain Single Sided FFT ');
grid on;
