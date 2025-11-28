% Define domain
x = linspace(0, 1, 100);

% Define a family of functions: f_n(x) = sin(n*pi*x)/n
N = 5; % Number of functions
F = zeros(N, length(x)); % Preallocate

% Plot each function
figure;
hold on;
for n = 1:N
    F(n, :) = sin(n * pi * x) / n;
    plot(x, F(n, :), 'DisplayName', ['f_' num2str(n) '(x)']);
end

% Add equibound line
yline(1, '--k', 'Upper Bound');
yline(-1, '--k', 'Lower Bound');

title('Equibounded Family: f_n(x) = sin(n\pi x)/n');
xlabel('x');
ylabel('f_n(x)');
legend;
grid on;
