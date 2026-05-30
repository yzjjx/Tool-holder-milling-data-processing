% 频域图绘制 3*2 (3行2列)，左边为普通刀柄，右边为复合减振刀柄
clear; clc; close all;

% 采样频率
Fs = 5120;

% 加载文件数据
test1 = load("Y轴参数/pt02_5000.mat");
test2 = load("Y轴参数/pt04_5000.mat");
test3 = load("Y轴参数/pt06_5000.mat");
test4 = load("Y轴参数/dy02_5000.mat");
test5 = load("Y轴参数/dy04_5000.mat");
test6 = load("Y轴参数/dy06_5000.mat");

data1 = test1.targetData;
data2 = test2.targetData;
data3 = test3.targetData;
data4 = test4.targetData;
data5 = test5.targetData;
data6 = test6.targetData;

% 构建数据单元数组 (注意顺序：普通0.2, 减振0.2, 普通0.4, 减振0.4...)
all_data = {data1, data4, data2, data5, data3, data6};

% 设置标题 (使用 LaTeX 解释器)
titles = {'Conventional Tool Holder ($a_p = 0.2\ \mathrm{mm}$)', 'Composite Damping Tool Holder ($a_p = 0.2\ \mathrm{mm}$)', ...
          'Conventional Tool Holder ($a_p = 0.4\ \mathrm{mm}$)', 'Composite Damping Tool Holder ($a_p = 0.4\ \mathrm{mm}$)', ...
          'Conventional Tool Holder ($a_p = 0.6\ \mathrm{mm}$)', 'Composite Damping Tool Holder ($a_p = 0.6\ \mathrm{mm}$)'};

% 创建图形窗口
figure('Name', '3x2 频谱图', 'Units','centimeters','Position', [5, 5, 15.6, 10]);
t = tiledlayout(3, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

% 指定纵坐标范围
y_limits = {[0, 5*10^-3], [0,  5*10^-3], ...    % 第 1 行 (ap = 0.2) 普通 vs 减振
            [0, 5*10^-3], [0,  5*10^-3], ...  % 第 2 行 (ap = 0.4) 普通 vs 减振
            [0, 5*10^-3], [0,  5*10^-3]};     % 第 3 行 (ap = 0.6) 普通 vs 减振

f_base = 333;
f_multiples = f_base : f_base : (Fs/2);

for i = 1:6
    nexttile; % 激活下一个子图区域
    
    % 1. 获取当前数据并去除直流偏置 (关键步骤，避免 0 Hz 峰值过大)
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
    
    % 7. 绘制频谱图
    if mod(i, 2) == 1
        % 左侧一列（奇数索引，普通刀柄）：经典学术蓝
        plot(f, P1, 'Color', '#0072BD', 'LineWidth', 1.2);
    else
        % 右侧一列（偶数索引，减振刀柄）：红色
        plot(f, P1, 'Color', '#F27970', 'LineWidth', 1.2);
    end

    xline(f_multiples, '--', 'Color', [0.4 0.4 0.4], 'LineWidth', 0.8);
    
    title(titles{i}, 'Interpreter', 'latex', 'FontSize', 8, 'Units', 'normalized', 'Position', [0.6, 1.02, 0]);
    grid on;
    
    % 限制 X 轴显示范围到奈奎斯特频率 (Fs/2)
    xlim([0, Fs/2]);

    ylim(y_limits{i});
    
    % 仅在最后一行的两个子图显示 x 轴标签
    if i == 5 || i == 6
        xlabel('Frequency (Hz)');
    else
        xticklabels({});  % 隐藏上方子图的 x 轴刻度标签，让图面更干净
    end
    
    % Y 轴统一标签
    ylabel('Amplitude');
end