% 频域图绘制 3*2 (3行2列)，左边为普通刀柄，右边为复合减振刀柄 (功率谱密度 PSD)
clear; clc; close all;
% 采样频率
Fs = 5120;
% 加载文件数据
test1 = load("pt02_3000.mat");
test2 = load("pt04_3000.mat");
test3 = load("pt06_3000.mat");
test4 = load("dy02_3000.mat");
test5 = load("dy04_3000.mat");
test6 = load("dy06_3000.mat");
data1 = test1.targetData;
data2 = test2.targetData;
data3 = test3.targetData;
data4 = test4.targetData;
data5 = test5.targetData;
data6 = test6.targetData;

all_data = {data1, data4, data2, data5, data3, data6};

% 设置标题 (使用 LaTeX 解释器)
titles = {'Conventional Tool Holder ($a_p = 0.2\ \mathrm{mm}$)', 'Composite Damping Tool Holder ($a_p = 0.2\ \mathrm{mm}$)', ...
          'Conventional Tool Holder ($a_p = 0.4\ \mathrm{mm}$)', 'Composite Damping Tool Holder ($a_p = 0.4\ \mathrm{mm}$)', ...
          'Conventional Tool Holder ($a_p = 0.6\ \mathrm{mm}$)', 'Composite Damping Tool Holder ($a_p = 0.6\ \mathrm{mm}$)'};

% 创建图形窗口
figure('Name', '3x2 功率谱图 (FFT)', 'Units','centimeters','Position', [5, 5, 15.6, 10]);
t = tiledlayout(3, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

for i = 1:6
    nexttile; % 激活下一个子图区域
    
    % 1. 获取当前数据并去除直流偏置
    data = all_data{i};
    data = data - mean(data); 
    
    L = length(data);

    % 1. 获取当前数据并去除直流偏置
    data = all_data{i}; 
    data = data - mean(data); 
    
    % 2. 使用 pwelch 计算功率谱密度
    % 默认分段数为 8 段，使用汉明窗(Hamming)，重叠率为 50%
    window_length = floor(length(data)/8);
    [P1, f] = pwelch(data, hamming(window_length), [], [], Fs);
    
    % 3. 绘制频谱图
    if mod(i, 2) == 1
        plot(f, P1, 'Color', '#0072BD', 'LineWidth', 1.2);
    else
        plot(f, P1, 'Color', '#F27970', 'LineWidth', 1.2);
    end

    title(titles{i}, 'Interpreter', 'latex', 'FontSize', 8, 'Units', 'normalized', 'Position', [0.6, 1.02, 0]);
    grid on;
    
    % 限制 X 轴显示范围到奈奎斯特频率 (Fs/2)
    xlim([0, Fs/2]);
    
    % ylim(y_limits{i}); 
    
    % 仅在最后一行的两个子图显示 x 轴标签
    if i == 5 || i == 6
        xlabel('Frequency (Hz)');
    else
        xticklabels({});  
    end
    
    % Y 轴标签改为功率谱密度 (单位如 g^2/Hz 或 V^2/Hz)
    ylabel('PSD');
end