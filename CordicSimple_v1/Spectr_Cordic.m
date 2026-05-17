clear all% Очистка памяти

%% Параметры
Fd = 100; %MHz Частота дискретизации
FftL = 4096; % Количество линий Фурье спектра

%% Генерация рабочих массивов
T=0:1:FftL-1; % Массив отсчетов времени
Signal = load("data_cordicsimple_v1.txt");
Signal = Signal(1:FftL);
T_1 = 2300:1:2500;
Signal_1 = Signal(2300:2500);
%plot(T,Signal); % Посмотреть график сигнала

%% Шум
%Noise=10000*randn(1,length(T));% Массив случайного шума длиной равной массиву времени
Noise=2.5*randn(1,length(T));% Массив случайного шума длиной равной массиву времени
Noise = Noise'; 
%plot(T,Noise); % Посмотреть график шума

figure;

%% Сигнал + шум
Signal = Signal + Noise;
%plot(T,Signal); % Посмотреть график сигнала + шум
subplot(2, 2, 1);
%plot(T,Signal);
plot(T_1,Signal_1);
xlabel('Отчет');
ylabel('Значение 16 бит');

%%Окно
L = length(Signal); % Длина сигнала
% Применяем окно Ханна к сигналу
window = hann(L);
%window = blackman(L);
%window = hamming(L);
Signal_windowed = Signal .* window;
subplot(2, 2, 2);
%plot(T,Signal_windowed); % Построение сигнала с окном
plot(T,Noise); % Построение сигнала с окном
xlabel('Шум');

%% Спектральное представление сигнала
FftS=abs(fft(Signal_windowed,FftL)); % Амплитуды преобразования Фурье сигнала
%FftS=abs(fft(Signal,FftL)); % Амплитуды преобразования Фурье сигнала
FftS=2*FftS./FftL;% Нормировка спектра по амплитуде
F=0:Fd/FftL:(Fd/8)-Fd/FftL;% Массив частот вычисляемого спектра Фурье
subplot(2,2,3); % Выбор области окна для построения
plot(F,FftS(1:length(F))); % Построение спектра Фурье сигнала
xlabel('Частота, МГц');
ylabel('');

%%dB
FftS_dB = 20*log10((FftS + eps)/max(FftS)); % Относительные дБ
FftS_dB = max(FftS_dB, -110); % Не показывать значения ниже -100 дБ
subplot(2,2,4); % Выбор области окна для построения
plot(F,FftS_dB(1:length(F))); % Построение спектра Фурье сигнала
xlabel('Частота, МГц');
ylabel('Дбн');

