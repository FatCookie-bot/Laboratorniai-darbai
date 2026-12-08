function varargout = grafsincos(x)
s = sin(x);
c = cos(x);
if nargout == 0
    figure;
    plot(x, s, x, c);
else
    varargout{1} = s;
    varargout{2} = c;
end
end
