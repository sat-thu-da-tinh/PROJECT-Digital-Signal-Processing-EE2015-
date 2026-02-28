Fs = 8000;
omegas = 2000;
omegap = 3000;
Rs = -20; % do suy giam trong dai chan (dB)
Rp = -3; % do gon trong dai thong (dB)
% --- Thiet ke Bo loc Butterworth Thong cao ---
% Chuan hoa tan so
Ws = omegas / (Fs/2);
Wp = omegap / (Fs/2);
% Tinh toan bac va tan so cat
[n, Wn] = buttord(Wp, Ws, abs(Rp), abs(Rs)); % dung abs() cho cac gia tri dB am
cut_off_frequency = Wn * (Fs/2);
% Tao bo loc Butterworth thong cao
[b, a] = butter(n, Wn, 'high');
[H, w] = freqz(b, a, 1024, Fs);
% --- Tao va Loc Tin hieu Chirp ---
t_end = 6; % Thoi gian tin hieu (giay)
t = 0:1/Fs:t_end; % Vector thoi gian

f0 = 0; % Tan so bat dau (Hz)
f1 = 4000; % Tan so ket thuc (Hz) (Luu y: Tan so Nyquist la 4000 Hz)
t1 = t_end; 

x_chirp = chirp(t, f0, t1, f1); % Tin hieu dau vao chirp
% Loc tin hieu chirp qua bo loc
y_filtered = filter(b, a, x_chirp); 
% ======================================================= %
figure('Color', 'w', 'Position', [100, 100, 700, 900]); % Dieu chinh kich thuoc figure
sgtitle(sprintf('Phan tich Bo loc Butterworth HP (n = %d, f_c = %.1f Hz)', ...
    n, cut_off_frequency), 'FontSize', 14, 'FontWeight', 'bold');
% Bieu do 1/4: Dap ung bien do (Hang 1)
subplot(4, 1, 1);
plot(w, abs(H), 'LineWidth', 1.8, 'Color', [0 0.447 0.741]);
ylabel('|H(j\omega)|', 'FontSize', 10);
title('1. Dap ung Bien do cua Bo loc (Mien Tan so)', 'FontSize', 11, 'FontWeight', 'bold');
grid on;
xlim([0 Fs/2]);
ylim([0 1.1]);
set(gca, 'XTickLabel', []); % An nhan X de gop cac bieu do tan so
% Bieu do 2/4: Dap ung pha (Hang 2)
subplot(4, 1, 2);
plot(w, unwrap(angle(H))*180/pi, 'LineWidth', 1.5, 'Color', [0.85 0.33 0.10]);
xlabel('Tan so (Hz)', 'FontSize', 10);
ylabel('Pha (do)', 'FontSize', 10);
title('2. Dap ung Pha cua Bo loc (Mien Tan so)', 'FontSize', 11, 'FontWeight', 'bold');
grid on;
xlim([0 Fs/2]);
% Bieu do 3/4: Tin hieu Chirp Dau vao (Hang 3)
subplot(4, 1, 3);
plot(t, x_chirp, 'LineWidth', 1.5, 'Color', [0 0.447 0.741]);
ylabel('Bien do', 'FontSize', 10);
title(sprintf('3. Tin hieu Chirp Dau vao (Mien Thoi gian, 0 - %d Hz)', Fs/2), 'FontSize', 11, 'FontWeight', 'bold');
grid on;
xlim([0 t_end]);
set(gca, 'XTickLabel', []); % An nhan X de gop cac bieu do thoi gian
% Bieu do 4/4: Tin hieu Ngo ra sau loc (Hang 4)
subplot(4, 1, 4);
plot(t, y_filtered, 'LineWidth', 1.5, 'Color', [0.85 0.33 0.10]);
xlabel('Thoi gian (s)', 'FontSize', 10);
ylabel('Bien do', 'FontSize', 10);
title('4. Tin hieu Ngo ra sau Loc Thong cao (Mien Thoi gian)', 'FontSize', 11, 'FontWeight', 'bold');
grid on;
xlim([0 t_end]);