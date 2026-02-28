import numpy as np
import soundfile as sf
from scipy import signal
from scipy.fftpack import fft, fftfreq
from scipy.io import wavfile  
import matplotlib.pyplot as plt
import sounddevice as sd

#am thanh input 
sound_input, Fs = sf.read('test_1.wav')             #am thanh input 
#sound_input = am thanh ban dau 
#Fs          =  tan so lay mau 
if sound_input.ndim > 1:
    sound_input = sound_input[:,0]

print(Fs)       
t = np.arange(len(sound_input)) / Fs            #truc thoi gian 

#thong so cua bo loc 
filter_order = 3 
Fc = 4000
nyquist_fre = Fs / 2
Wn = Fc / nyquist_fre 

b, a = signal.butter(filter_order,Wn,'highpass') #tao bo loc butterworth thong cao 


#am thanh duoc xu ly qua bo loc thong cao 
filtered_audio = signal.lfilter(b,a,sound_input)


#khoi tao do thi
plt.figure(figsize=(16,9))

#ve dang song cua audio input 
plt.subplot(2,1,1) 
color_input = "#0638AC"
plt.plot(t, sound_input,color_input)
plt.title('original audio')
plt.xlabel('t(s)')

#dang song sau bo loc
plt.subplot(2,1,2) 
color_output = "#FF1616"
plt.plot(t, filtered_audio,color_output)
plt.title('filtered audio')
plt.xlabel('t(s)')

#ve do thi 
plt.tight_layout() 
plt.show() 

#FFT cua audio ban dau 
N_input = len(sound_input)
FFT_input = fft(sound_input) 

xf = fftfreq(N_input, 1/Fs) 
magnitude = np.abs(FFT_input)*2/N_input


#FFT cua audio sau khi di qua bo loc
N_filtered = len(filtered_audio)    #so mau cua bo loc 
FFT_output = fft(filtered_audio)

xf_filtered = fftfreq(N_filtered, 1/Fs)
magnitude_output = np.abs(FFT_output)*2/N_filtered


plt.figure(figsize=(12, 9))

#pho tin hieu cua audio goc 
plt.subplot(2,1,1)
plt.plot(xf, magnitude,color_input)
plt.title('FFT original audio')
plt.xlabel('frequency (Hz)')
plt.ylabel('magnitude')
plt.grid()
plt.xlim(-Fs/2, Fs/2)

#pho tin hieu cua audio sau bo loc
plt.subplot(2,1,2)
plt.plot(xf_filtered,magnitude_output,color_output)
plt.title('FFT filtered audio')
plt.xlabel('frequency (Hz)')
plt.ylabel('magnitude')
plt.grid() 
plt.xlim(-Fs/2,Fs/2) 


#ve do thi 
plt.tight_layout()
plt.show()

#am thanh sau khi qua bo loc thong cao 
sd.play(filtered_audio, Fs)
sd.wait() 