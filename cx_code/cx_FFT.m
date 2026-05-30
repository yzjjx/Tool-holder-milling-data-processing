% 频域图绘制 2*1 ，上为普通刀柄，下为复合减振刀柄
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

% 设置标题 (使用 LaTeX 解释器，对应 ap = 0.6)
titles = {'Conventional Tool Holder ($a_p = 0.6\ \mathrm{mm}$)', ...
          'Composite Damping Tool Holder ($a_p = 0.6\ \mathrm{mm}$)'};
          
% 创建图形窗口
figure('Name', '1x2 频谱图', 'Units','centimeters','Position', [5, 5, 15.6, 10]);
t = tiledlayout(2, 1, 'TileSpacing', 'compact', 'Padding', 'compact');

% 指定纵坐标范围
% y_limits = {[0, 7*10^-3], [0,  7*10^-3]};% 3500转速设置
y_limits = {[0, 5], [0,  5]};% 5500转速设置

f_base = 3500/60; % 3500转速设置
% f_base = 5500/60; % 3500转速设置
f_multiples = f_base : f_base : (Fs/2);

for i = 1:2
    nexttile; 
    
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
    
    % 7. 绘制频谱图
    hold on;
    if i == 1
        % 左侧一列（普通刀柄）：经典学术蓝
        plot(f, P1, 'Color', '#0072BD', 'LineWidth', 1.2);
    else
        % 右侧一列（减振刀柄）：红色
        plot(f, P1, 'Color', '#F27970', 'LineWidth', 1.2);
    end
    
    % 画出倍数频率的竖线
    xline(f_multiples, '--', 'Color', [0.4 0.4 0.4], 'LineWidth', 0.8);
    hold off;
    
    % 居中标题
    title(titles{i}, 'Interpreter', 'latex', 'FontSize', 10);
    grid on;
    box on;
    
    % 限制 X 轴显示范围到奈奎斯特频率 (Fs/2)
    xlim([0, Fs/2]);
    ylim(y_limits{i});
    
    % 仅在最后一行的两个子图显示 x 轴标签
    if i == 2
         xlabel('Frequency (Hz)');
    else
        xticklabels({});  % 隐藏上方子图的 x 轴刻度标签
    end

    % 左侧一列（奇数索引）标 ylabel，右侧（偶数索引）可选其它标签
    if mod(i, 2) == 1
        ylabel('Amplitude');
    else
        ylabel('Amplitude');
    end
end