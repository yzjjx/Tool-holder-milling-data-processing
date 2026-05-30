Fs = 5120;  
t = 0:1/Fs:1-1/Fs; 
% % 定义数据读取范围
% startRow = 120000;
% endRow = startRow+10240;
load("侧铣原始数据/dy_3500_06.mat");

acc_data = targetData;

% 1. 获取数据长度
L = length(acc_data);

% 2. 执行 FFT
Y = fft(acc_data);

% 3. 计算双边频谱的幅值，并归一化 (除以数据长度 L)
P2 = abs(Y / L);

% 4. 截取单边频谱 (只取前半部分，因为实数信号的频谱是对称的)
P1 = P2(1:floor(L/2)+1);

% 5. 补偿交流分量的幅值 (除了直流和奈奎斯特频率点，其余乘以 2)
P1(2:end-1) = 2 * P1(2:end-1);

% 6. 构建频率轴
f = Fs * (0:(floor(L/2))) / L;

% 7. 绘制频谱图
figure;
plot(f, P1, 'LineWidth', 1.2);
title('单边幅值频谱 (Single-Sided Amplitude Spectrum)');
xlabel('频率 (Hz)');
ylabel('幅值 (m/s^2)');
grid on;