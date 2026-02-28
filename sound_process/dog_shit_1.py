import numpy as np
import matplotlib.pyplot as plt
from scipy import signal
from scipy.fft import fft, fftfreq

# ===== 1. Tạo tín hiệu ví dụ =====
Fs = 8000  # tần số lấy mẫu (Hz)
T = 0.01   # thời gian tín hiệu ngắn để vẽ rõ
t = np.linspace(0, T, int(Fs*T), endpoint=False)

# Tín hiệu tổng hợp: 2 tần số
f1 = 300    # Hz
f2 = 1500   # Hz
sound_input = 0.7*np.sin(2*np.pi*f1*t) + 0.3*np.sin(2*np.pi*f2*t)

# ===== 2. Thiết kế bộ lọc =====
cutoff = 1000  # tần số cắt (Hz)
N = 4          # bậc lọc
b, a = signal.butter(N, cutoff/(Fs/2), btype='low')  # LPF

# ===== 3. Lọc tín hiệu =====
# Zero-phase filtering để không bị trễ pha
filtered_audio = signal.filtfilt(b, a, sound_input)

# ===== 4. FFT =====
N_samples = len(sound_input)

# FFT tín hiệu gốc
FFT_input = fft(sound_input)
xf_input = fftfreq(N_samples, 1/Fs)

# FFT tín hiệu lọc
FFT_filtered = fft(filtered_audio)
xf_filtered = fftfreq(N_samples, 1/Fs)

# Chỉ lấy phần tần số dương
idx = xf_input >= 0

# ===== 5. Vẽ =====
plt.figure(figsize=(12,5))
plt.plot(xf_input[idx], np.abs(FFT_input[idx]), label='Tín hiệu gốc', alpha=0.7)
plt.plot(xf_filtered[idx], np.abs(FFT_filtered[idx]), label='Tín hiệu sau lọc', alpha=0.9)
plt.title('Biên độ tín hiệu theo miền tần số (Zero-phase filtering)')
plt.xlabel('Tần số [Hz]')
plt.ylabel('Biên độ')
plt.legend()
plt.grid(True)
plt.show()
