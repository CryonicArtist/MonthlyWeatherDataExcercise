clear;
clc; 

% Daily high temperatures for a 30-day month
daily_temps = [75, 77, 82, 85, 84, 80, 78, 73, 72, 76, ...
               79, 81, 86, 88, 91, 90, 87, 85, 89, 92, ...
               93, 91, 88, 85, 82, 79, 81, 83, 85, 81];

avg_temp = mean(daily_temps); % Average
max_temp = max(daily_temps); % Max
min_temp = min(daily_temps); % Min

disp("Monthly Weather Data");
fprintf("Average: " + avg_temp + "\n");
fprintf("Monthly High: " + max_temp + "\n");
fprintf("Monthly Low: " + min_temp + "\n");

% How many days were considered "hot" (temperature above 90°F)?
% How many days were "cool" (temperature below 75°F)?

sample_size = numel(daily_temps);
hot_days = 0;
cool_days = 0;

for i = 1:sample_size
    if daily_temps(i) > 90
        hot_days = hot_days + 1; % Count the number of hot days
    elseif daily_temps(i) < 75
        cool_days = cool_days + 1; % Count the number of cool days
    else
        
    end
end

fprintf("Days above 90 deg: " + hot_days + "\n");
fprintf("Days below 75 deg: " + cool_days + "\n");

% On which day of the month (e.g., Day 15) did the hottest temperature occur? 

highest_day = 0;
highest_temp = 0;

for g = 1:sample_size
    if daily_temps(g) > highest_temp
        highest_temp = daily_temps(g);
        highest_day = g; % Store the day of the highest temperature
    else

    end
end

fprintf("Day where highest temperature occured: " + highest_day + " at " + highest_temp + " degrees\n");

avg_firstweek = mean(daily_temps(1:7));
fprintf("Average in first week: " + avg_firstweek + "\n");

celsius_temps = (daily_temps - 32) .* (5/9);

fprintf("Daily Temperatures in Celsius: \n");
disp(celsius_temps);

plot(1:30,daily_temps, "ob-", LineWidth=3)
grid on;
title("Monthly Daily Highs")
xlabel("Day #")
ylabel("Temperature (°F)");

