% 频域图绘制：将普通刀柄与复合减振刀柄叠加在同一张图上
clear; clc; close all;

% 采样频率
Fs = 5120;

% 需要的文件
test1 = load("侧铣原始数据/pt_3500_06.mat");
test2 = load("侧铣原始数据/dy_3500_06.mat");
data1 = test1.targetData*1000/5.1;
data2 = test2.targetData*1000/5.1;

% 构建数据单元数组
all_data = {data1, data2};

% 创建图形窗口
figure('Name', '合并频谱图', 'Units','centimeters','Position', [5, 5, 15.6, 8]);
hold on; % 开启图形保持，允许叠加绘制

% 预设颜色数组
colors = {'#0072BD', '#F27970'};

h_plots = zeros(1, 2);

for i = 1:2
    % 1. 获取当前数据并去除直流偏置
    data = all_data{i};
    data = data - mean(data); 
    
    L = length(data);
    
    % 2. 执行 FFT
    Y = fft(data);
    
    % 3. 计算双边频谱的幅值，并归一化
    P2 = abs(Y / L);
    
    % 4. 截取单边频谱
    P1 = P2(1:floor(L/2)+1);
    
    % 5. 补偿交流分量的幅值
    P1(2:end-1) = 2 * P1(2:end-1);
    
    % 6. 构建频率轴
    f = Fs * (0:(floor(L/2))) / L;
    
    % 7. 绘制频谱图，并将这根线的句柄保存到 h_plots(i) 中
    h_plots(i) = plot(f, P1, 'Color', colors{i}, 'LineWidth', 1.2);
end

% 画出倍数频率的竖线 
f_base = 3500/60; 
% f_base = 5500/60; 
f_multiples = f_base : f_base : (Fs/2);
xline(f_multiples, '--', 'Color', [0.4 0.4 0.4], 'LineWidth', 0.8);

hold off; % 关闭图形保持

% 统一设置标题
title('Frequency Domain Response Comparison ($a_p = 0.6\ \mathrm{mm}$)', 'Interpreter', 'latex', 'FontSize', 10);

% 统一设置坐标轴标签
xlabel('Frequency (Hz)');
ylabel('Amplitude');

% 限制 X 轴和 Y 轴显示范围
xlim([0, Fs/2]);
% ylim([0, 7*10^-3]);% 3500转速配置
ylim([0, 5]);% 5500转速配置

% 开启网格和封闭边框
grid on;
box on;

% 精确添加图例：仅使用 h_plots 里的线来生成，避免灰色竖线干扰图例
legend(h_plots, {'Conventional Tool Holder', 'Composite Damping Tool Holder'}, ...
       'Interpreter', 'latex', 'FontSize', 8, 'Location', 'northeast');