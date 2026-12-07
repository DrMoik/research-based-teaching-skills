function B = brand_colors()
% B = brand_colors(): template course palette (see course_brand_template.json). Use B.plant.line, B.controller.text, etc.
hex = @(h) sscanf(h(2:end), '%2x%2x%2x')'/255;
B.bg = hex('#F7F5F0'); B.ink = hex('#1F2A44'); B.grey = hex('#6B7280');
k = {'plant','#0072B2','#0072B2','-','o'; 'controller','#D55E00','#B95200','--','s'; ...
     'reference','#BD8300','#946700','-.','^'; 'disturbance','#C972A2','#B84685',':','d'; 'spare','#009E73','#007F5D','-','v'};
for i = 1:size(k,1)
    B.(k{i,1}) = struct('line', hex(k{i,2}), 'text', hex(k{i,3}), 'style', k{i,4}, 'marker', k{i,5});
end
end
