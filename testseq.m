S = [ 0.4144    0.5014
    0.8521    0.6088
    0.9837    0.7066
    0.3462    0.0507
    0.4716    0.5884
    0.5256    0.8029
    0.5724    0.7085
    0.2658    0.3609
    0.2440    0.9833
    0.0937    0.5832]
S
% 获取目标的数量（列数）
w = size(S, 2);

% 初始化变量
q = S;  % 直接使用矩阵
x1 = 0;
F = {};  % 存储前沿的 cell 数组
to_remove = false(1, length(q));  % 标记已移除的解

% 非支配排序
while size(q, 1) > 0
    sizek=length(q);
    current_front = {};  % 当前前沿
    x1 = x1 + 1;  % 增加前沿编号
    
    % 按照第一个目标值对解进行排序
    q = sortrows(q, 1);  % 按第一列（第一个目标值）排序
    str=[];
    % 检查每个解是否支配其他解
     current_front{end+1} = q(1,:);
    for j = 2:size(q, 1)
        if to_remove(j) == true
            continue;  % 跳过已被支配的解
        end

        % 检查解 q{1} 是否支配 q{j}
        q
        size(q, 1)
       
        if dominates(q(1,:), q(j,:))
             str=[str;q(j,:)];     
        else
            for x=j+1:length(q)
            if to_remove(x)==true
                continue; % 跳过自身、已排序或被支配的解
            end
          
            if dominates(q(j,:), q(x,:))
               str=[str;q(x,:)];  
              to_remove(x) = true;
            end
          end
         current_front{end+1} = q(j,:);
        end
    end
    
    % 更新待处理解集
   

 q=str;
 to_remove = false(1, length(q));
 F{x1}=current_front;
end
FrontNo=inf(1,length(F));
for i = 1:length(F)
    front_vals = vertcat(F{i}{:});  % 保证是 N 行 2 列
    [~, idx] = ismember(front_vals, S, 'rows');   
    FrontNo(idx) = i;
end
FrontNo
% 支配关系判断函数
function d = dominates(a, b)
    % 判断解 a 是否支配解 b
    d = all(a <= b) && any(a < b);
end
