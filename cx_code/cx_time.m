% 时域图绘制 1*2，1行两列，左边为普通刀柄，右边为复合减振刀柄
clear; clc; close all;
% 采样频率
Fs = 5120;

% 需要的文件
test1 = load("侧铣原始数据/pt_3500_06.mat");
test2 = load("侧铣原始数据/dy_3500_06.mat");

data1 = test1.targetData*1000/5.1;
data2 = test2.targetData*1000/5.1;

all_data = {data1, data2};

titles = {'Conventional Tool Holder ($a_p =6\ \mathrm{mm}$)', ...
            'Composite Damping Tool Holder ($a_p = 6\ \mathrm{mm}$)'};

% 指定纵坐标范围
% y_limits = {[-0.06, 0.08], [-0.06, 0.08]}; % 3500转
y_limits = {[-30,30], [-30, 30]}; % 5500转

figure('Name', '1x2 时域图', 'Units','centimeters','Position', [5, 5, 15.6, 10]);
t = tiledlayout(2, 1, 'TileSpacing', 'compact', 'Padding', 'compact');

for i = 1:2
    nexttile; % 激活下一个子图区域 (按照从左到右，从上到下的顺序)
    
    data = all_data{i};
    L = length(data);

    % 时间轴（秒）
    t_axis = (0:L-1) / Fs;   

    if mod(i, 2) == 1
        % 左侧一列（奇数索引，普通刀柄）：使用 MATLAB 经典学术蓝
        plot(t_axis, data, 'Color', '#0072BD', 'LineWidth', 1.2);
    else
        % 右侧一列（偶数索引，减振刀柄）
        plot(t_axis, data, 'Color', '#F27970', 'LineWidth', 1.2);
    end

    title(titles{i}, 'Interpreter', 'latex', 'FontSize', 10);

    grid on;

    ylim(y_limits{i});
    
    % 仅在最后一行的两个子图显示 x 轴标签
    if i == 2
        xlabel('Time (s)');
    else
        xticklabels({});  % 隐藏上方子图的 x 轴刻度标签
    end
    
    % 左侧一列（奇数索引）标 ylabel，右侧（偶数索引）可选其它标签
    if mod(i, 2) == 1
        ylabel('a_Y (m/s^2)');
    else
        ylabel('a_Y (m/s^2)');
    end

end