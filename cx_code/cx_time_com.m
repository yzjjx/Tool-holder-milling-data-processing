% 时域图绘制：将普通刀柄与复合减振刀柄叠加在同一张图上
clear; clc; close all;

% 采样频率
Fs = 5120;

% 加载数据
test1 = load("侧铣原始数据/pt_3500_06.mat");
test2 = load("侧铣原始数据/dy_3500_06.mat");
data1 = test1.targetData*1000/5.1;
data2 = test2.targetData*1000/5.1;

% 构建时间轴
L1 = length(data1);
t_axis1 = (0:L1-1) / Fs;   
L2 = length(data2);
t_axis2 = (0:L2-1) / Fs;

% 创建图形窗口
figure('Name', '合并时域图', 'Units','centimeters','Position', [5, 5, 15.6, 8]);

% 开启图形保持
hold on;

% 第一条曲线：普通刀柄
% 先画振幅较大的普通刀柄，作为底图
plot(t_axis1, data1, 'Color', '#0072BD', 'LineWidth', 1.0);

% 第二条曲线：减振刀柄
plot(t_axis2, data2, 'Color', '#F27970', 'LineWidth', 1.0);

% 关闭图形保持
hold off;

% 添加图例，置于图区最佳位置，使用 LaTeX 渲染
legend({'Conventional Tool Holder', 'Composite Damping Tool Holder'}, ...
       'Interpreter', 'latex', 'FontSize', 8, 'Location', 'best');

% 统一设置标题和标签
title('Time Domain Response Comparison ($a_p = 6\ \mathrm{mm}$)', 'Interpreter', 'latex', 'FontSize', 10);
xlabel('Time (s)', 'Interpreter', 'latex');
ylabel('$a_Y\ \mathrm{(m/s^2)}$', 'Interpreter', 'latex');

% 限制纵横坐标范围
% ylim([-0.06, 0.08]);% 3500转设置
ylim([-30, 30]);% 5500转设置
xlim([0, max(t_axis1(end), t_axis2(end))]); % X轴范围取两个数据中最长的时间

grid on;