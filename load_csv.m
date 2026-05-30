% 用来导入csv文件的某一行到某一列为mat文件
% 需要导入的csv文件名
csv_filename = '原始数据\普通刀柄钛合金切宽5切深0.6转速3000进给100.csv';

% 读取 CSV 数据 
rawData = readmatrix(csv_filename); 

% 指定行数、列数
startRow = 120000;
endRow = startRow+10240;
targetData = rawData(startRow:endRow,2);

% 保存为 MAT 文件
save('X轴参数\pt06_3000_x.mat', 'targetData'); 

disp('保存成功');