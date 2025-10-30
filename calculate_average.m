function avg = calculate_average(arr)
    if isempty(arr)
        avg = NaN; % или 0, в зависимости от предпочтений
        return
    end
    avg = sum(arr) / length(arr);
end
