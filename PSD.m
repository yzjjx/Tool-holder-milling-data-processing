% 单组数据功率谱密度 (PSD) 计算与绘制
clear; clc; close all;

% 采样频率
Fs = 5120;
filename = "pt06_3000_4s.mat"; 

% 加载数据
fileData = load(filename);
data = fileData.targetData;

% 去除直流偏置
data = data - mean(data);   

% 功率谱计算 (pwelch法)
% 默认分8段，使用汉明窗，重叠率50%
window_length = floor(length(data) / 8); 
[P1, f] = pwelch(data, hamming(window_length), [], [], Fs);

% 4. 绘制频谱图
figure('Name', '单组数据功率谱', 'Units', 'centimeters', 'Position', [10, 10, 14, 8]);
plot(f, P1, 'Color', '#0072BD', 'LineWidth', 1.2); 

title(sprintf('Power Spectral Density (%s)', filename), 'Interpreter', 'none');
xlabel('Frequency (Hz)');
ylabel('PSD');
grid on;

% 限制 X 轴显示范围到奈奎斯特频率 (采样率的一半)
xlim([0, Fs/2]);