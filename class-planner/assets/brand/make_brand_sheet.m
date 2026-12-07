% make_brand_sheet.m: draws course_brand_sheet.(png|pdf) from brand_colors.m
B = brand_colors(); fn = 'Carlito';
f = figure('Color', B.bg, 'Units', 'inches', 'Position', [0 0 13.33 7.5], 'Visible', 'off');
a = axes(f, 'Position', [0 0 1 1], 'Color', B.bg, 'XLim', [0 13.33], 'YLim', [0 7.5], 'YDir', 'reverse'); axis(a, 'off'); hold(a, 'on'); rectangle(a, 'Position', [0 0 13.33 7.5], 'EdgeColor', B.bg, 'FaceColor', 'none')   % keeps full frame in export
T = @(x, y, s, c, sz, w) text(a, x, y, s, 'Color', c, 'FontSize', sz, 'FontName', fn, 'FontWeight', w, 'Interpreter', 'none');
T(0.6, 0.55, 'COURSE IDENTITY', B.ink, 14, 'bold');
T(0.6, 1.15, 'One ink for the course; color only where it means a quantity', B.ink, 26, 'bold');
T(0.6, 1.85, 'Identity', B.grey, 14, 'bold');
id = {'ink · headlines, dividers, tags', B.ink, '#1F2A44'; 'grey · context, axes', B.grey, '#6B7280'; 'background', B.bg, '#F7F5F0'};
for i = 1:3
    rectangle(a, 'Position', [0.6, 2.05 + (i-1)*0.62, 0.9, 0.48], 'FaceColor', id{i,2}, 'EdgeColor', [0.85 0.84 0.81]);
    T(1.65, 2.3 + (i-1)*0.62, [id{i,1} '   ' id{i,3}], B.ink, 14, 'normal');
end
T(6.0, 1.85, 'Concept code  (line shade · text shade · style · marker)', B.grey, 14, 'bold');
names = {'plant','controller','reference','disturbance','spare'};
for i = 1:5
    c = B.(names{i}); y = 2.3 + (i-1)*0.6; x = linspace(6.0, 7.3, 8);
    plot(a, x, y*ones(1,8), 'LineStyle', c.style, 'Marker', c.marker, 'MarkerIndices', [1 8], 'Color', c.line, 'LineWidth', 3, 'MarkerSize', 9, 'MarkerFaceColor', c.line);
    T(7.55, y, names{i}, c.text, 17, 'bold');
    T(9.3, y, sprintf('line %s    text %s', upper(rgb2hex(c.line)), upper(rgb2hex(c.text))), B.ink, 13, 'normal');
end
T(0.6, 5.4, 'In use', B.grey, 14, 'bold');
ax = axes(f, 'Position', [0.05 0.07 0.40 0.17], 'Color', B.bg, 'XColor', B.grey, 'YColor', B.grey, 'FontName', fn, 'FontSize', 11, 'Box', 'off'); hold(ax, 'on')
t = linspace(0, 8, 300); y = 1 - exp(-0.6*t).*cos(1.6*t);
plot(ax, t, ones(size(t)), B.reference.style, 'Color', B.reference.line, 'LineWidth', 2.5);
plot(ax, t, y, B.plant.style, 'Color', B.plant.line, 'LineWidth', 3, 'Marker', B.plant.marker, 'MarkerIndices', 1:30:300, 'MarkerFaceColor', B.plant.line);
text(ax, 5.3, 1.25, 'reference r', 'Color', B.reference.text, 'FontSize', 13, 'FontWeight', 'bold', 'FontName', fn);
text(ax, 2.1, 1.36, 'plant output y', 'Color', B.plant.text, 'FontSize', 13, 'FontWeight', 'bold', 'FontName', fn); ylim(ax, [0 1.6])
T(6.6, 5.4, 'Rules', B.grey, 14, 'bold');
R = {'Code colors mean the same quantity on slides, board, notes and MATLAB; never decoration.', ...
     'Frames, dividers, section tags and headlines use ink only.', ...
     'Text in a code color uses its text shade (>= 4.5:1); lines use the line shade (>= 3:1).', ...
     'Every code color travels with its line style and marker; label on the figure, no legends.', ...
     'Anything outside the headline''s story is grey.'};
for i = 1:5, T(6.6, 5.8 + (i-1)*0.32, ['•  ' R{i}], B.ink, 12, 'normal'); end
set(f, 'InvertHardcopy', 'off', 'PaperUnits', 'inches', 'PaperSize', [13.33 7.5], 'PaperPosition', [0 0 13.33 7.5]);
print(f, 'course_brand_sheet.png', '-dpng', '-r150');   % print keeps the full 16:9 frame (exportgraphics crops)
print(f, 'course_brand_sheet.pdf', '-dpdf', '-vector');
