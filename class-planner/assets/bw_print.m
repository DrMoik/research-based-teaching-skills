function bw_print(f, lw)
% bw_print(f): make figure f readable in black-and-white print; call it just before exportgraphics.
% - Lines: LineWidth >= lw (2.5) when solid, lw + 0.5 when dashed/dotted; gray reference lines >= 2.
% - With 2+ colored curves in one axes, each gets its own marker (~12, staggered) and, if they all
%   share a line style, its own style. Points already drawn with a marker keep it (made >= 8 pt).
% - Chart lines (tagged, e.g. rlocus branches) are thickened but get no markers.
% - Control System Toolbox charts (bode, step, rlocus, ...): every response gets LineWidth >= lw,
%   and several responses with the same style get distinct styles (no markers: the chart puts one on every
%   sample). With more than 4 responses, draw them with plot(t, step(T, t)) instead so they get markers.
if nargin < 2, lw = 2.5; end
mk = {'o', 's', '^', 'd', 'v', 'x'}; st = {'-', '--', '-.', ':'};
for c = findall(f, '-property', 'Responses')'
    R = c.Responses;
    same = numel(R) > 1 && numel(unique(string({R.LineStyle}))) == 1;
    for k = 1:numel(R)
        R(k).LineWidth = max(R(k).LineWidth, lw);
        if same, R(k).LineStyle = st{mod(k-1, 4) + 1}; end
    end
end
for ax = findall(f, 'Type', 'axes')'
    L = flipud(findobj(ax, 'Type', 'line'));                 % only lines the script drew, in creation order
    gray = arrayfun(@(h) isnumeric(h.Color) && max(h.Color) - min(h.Color) < 0.05, L);
    curve = arrayfun(@(h) numel(h.XData) > 2 && strcmp(h.Marker, 'none') && isempty(h.Tag), L) & ~gray;   % tagged = a chart's own lines (rlocus branches)
    C = L(curve);
    if numel(C) > 1
        same = numel(unique(string({C.LineStyle}))) == 1;
        for k = 1:numel(C)
            h = C(k); n = numel(h.XData);
            if same, h.LineStyle = st{mod(k-1, 4) + 1}; end
            h.Marker = mk{mod(k-1, numel(mk)) + 1}; h.MarkerFaceColor = h.Color; h.MarkerSize = 8;
            h.MarkerIndices = unique(round(linspace(1 + (k-1)*n/(12*numel(C)), n, 12)));
        end
    end
    for k = 1:numel(L)
        h = L(k);
        if gray(k), h.LineWidth = max(h.LineWidth, 2);
        else, h.LineWidth = max(h.LineWidth, lw + 0.5*~strcmp(h.LineStyle, '-')); end
        if ~strcmp(h.Marker, 'none'), h.MarkerSize = max(h.MarkerSize, 8); end
    end
    for h = findobj(ax, 'Type', 'constantline')', h.LineWidth = max(h.LineWidth, 2); end
    for h = findobj(ax, 'Type', 'stem')', h.LineWidth = max(h.LineWidth, lw); h.MarkerSize = max(h.MarkerSize, 8); end
end
end
