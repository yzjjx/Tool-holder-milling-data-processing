% 用来导入侧铣数据为csv文件
% 需要导入的csv文件名
excel_filename = '侧铣原始数据\钛合金铣削时域频域3500转切深6切宽1 时域频域信号.xlsx';

% sheetName = 'y1';
% rawData = readmatrix(excel_filename, 'Sheet', sheetName);
rawData = readmatrix(excel_filename);

% 指定行数、列数
startRow = 3;
endRow = startRow+10240;
targetData = rawData(startRow:endRow,1);

% 保存为 MAT 文件
save('侧铣原始数据\pt_3500_05.mat', 'targetData'); 

disp('保存成功');