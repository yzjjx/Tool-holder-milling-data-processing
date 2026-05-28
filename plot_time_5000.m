% 时域图绘制 6*2，6行两列，左边为普通刀柄，右边为复合减振刀柄
clear; clc; close all;
% 采样频率
Fs = 5120;

% 需要的文件
test1 = load("pt02_5000.mat");
test2 = load("pt04_5000.mat");
test3 = load("pt06_5000.mat");
test4 = load("dy02_5000.mat");
test5 = load("dy04_5000.mat");
test6 = load("dy06_5000.mat");

data1 = test1.targetData;
data2 = test2.targetData;
data3 = test3.targetData;
data4 = test4.targetData;
data5 = test5.targetData;
data6 = test6.targetData;

all_data = {data1, data4, data2, data5, data3, data6};

titles = {'Conventional Tool Holder ($a_p = 0.2\ \mathrm{mm}$)', 'Composite Damping Tool Holder ($a_p = 0.2\ \mathrm{mm}$)', ...
          'Conventional Tool Holder ($a_p = 0.4\ \mathrm{mm}$)', 'Composite Damping Tool Holder ($a_p = 0.4\ \mathrm{mm}$)', ...
          'Conventional Tool Holder ($a_p = 0.6\ \mathrm{mm}$)', 'Composite Damping Tool Holder ($a_p = 0.6\ \mathrm{mm}$)'};

% 指定纵坐标范围
y_limits = {[-0.03, 0.032], [-0.03, 0.032], ...    % 第 1 行 (ap = 0.2) 普通 vs 减振
            [-0.03, 0.032], [-0.03, 0.032], ...  % 第 2 行 (ap = 0.4) 普通 vs 减振
            [-0.03, 0.032], [-0.03, 0.032]};     % 第 3 行 (ap = 0.6) 普通 vs 减振

figure('Name', '3x2 时域图', 'Units','centimeters','Position', [5, 5, 15.6, 10]);
t = tiledlayout(3, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

for i = 1:6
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

    title(titles{i}, 'Interpreter', 'latex', 'FontSize', 8);

    grid on;

    ylim(y_limits{i});
    
    % 仅在最后一行的两个子图显示 x 轴标签
    if i == 5 || i == 6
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