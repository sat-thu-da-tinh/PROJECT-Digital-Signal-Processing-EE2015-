Fs = 1000;
omegas = 100;
omegap = 200;
Rs = -20; % do suy giam trong dai chan (dB)
Rp = -2; % do gon trong dai thong (dB)

% Chuan hoa tan so
Ws = omegas / (Fs/2);
Wp = omegap / (Fs/2);

% Tinh toan bac va tan so cat cho Chebyshev loai II
[n, Wn] = cheb2ord(Wp, Ws, abs(Rp), abs(Rs));
cut_off_frequency = Wn * (Fs/2);

% Tao bo loc Chebyshev loai II thong cao
[b, a] = cheby2(n, abs(Rs), Wn, 'high');
[H, w] = freqz(b, a, 1024, Fs);

% Dap ung bien do
figure('Color', 'w'); % nen trang
subplot(2,1,1);
plot(w, abs(H), 'LineWidth', 1.8, 'Color', [0 0.447 0.741]);
xlabel('Tan so (Hz)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('|H(j\omega)|', 'FontSize', 12, 'FontWeight', 'bold');
title('Dap ung bien do cua bo loc Chebyshev loai II thong cao', ...
    'FontSize', 13, 'FontWeight', 'bold');
grid on;
xlim([0 Fs/2]);
ylim([0 1.1]);

% Dap ung pha
subplot(2,1,2);
plot(w, unwrap(angle(H))*180/pi, 'LineWidth', 1.5, 'Color', [0.85 0.33 0.10]);
xlabel('Tan so (Hz)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Pha (do)', 'FontSize', 12, 'FontWeight', 'bold');
title('Dap ung pha', 'FontSize', 13, 'FontWeight', 'bold');
grid on;
xlim([0 Fs/2]);

% Hien thi thong tin
sgtitle(sprintf('Chebyshev Type II High-pass Filter (n = %d, f_c = %.1f Hz)', ...
    n, cut_off_frequency), 'FontSize', 14, 'FontWeight', 'bold');