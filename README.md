# CordicDR

---------------------------------------------------------------------------------------------------------

Несколько вариантов rtl-модулей (system verilog) генерации гармонического сигнала с помощью алгоритма CORDIC.

## Модули для генерации квадратурных сигналов с фиксированными параметрами:
	- **CordicSimple_v1** - первая версия
	- **CordicSimple_v2** - удвоенная точность по уровню
  
<img width="1103" height="497" alt="Рис6" src="https://github.com/user-attachments/assets/f8f0cd1a-bae6-47a0-b6fe-1df184344453" />

## Модули для генерации квадратурных сигналов с параметрами, заданными пользователем:
	- **CordicParam_v1** - параметризированная версия от CordicSimple_v2
	- **CordicParam_v2** - добавлена возможность увеличения быстродействия
  
<img width="727" height="697" alt="Рис8" src="https://github.com/user-attachments/assets/4ca3a616-9586-4107-be90-c6c8c0925ffc" />


Программное обеспечения для демонстрации: ModelSim/QuestaSim, MatLAB.
1. **ModelSim/QuestaSim** -> `File` -> `Change Directory` :  выбрать путь к `CordicParam_v2`, например.
2. Отредактировать скрипт `start.do`: `set_prj` - прописать путь.
3. В окне `Transcript`: do start.do
3. По окончании симуляции сгенерируется файл `data_cordicparam_v2.txt`
4. **MathLAB**: в окне `Console`: cd:/путь
5. Run (F5)
6. Результат:

<img width="993" height="820" alt="Рис9" src="https://github.com/user-attachments/assets/1044a5a2-51bf-408e-8a82-698f68e9ce0e" />

---------------------------------------------------------------------------------------------------------

Multiple RTL module variants (SystemVerilog) for harmonic signal generation using the CORDIC algorithm.

## Modules for quadrature signal generation with fixed parameters:
	- **CordicSimple_v1** – first version
	- **CordicSimple_v2** – double precision level)
	
## Modules for quadrature signal generation with user‑defined parameters:	
	- **CordicParam_v1** – parameterized version derived from CordicSimple_v2
	- **CordicParam_v2** – adds performance improvement capabilities
	
## Demonstration Software: ModelSim/QuestaSim, MATLAB
1. **ModelSim/QuestaSim** → `File` → `Change Directory`: select the path to, e.g., `CordicParam_v2`.  
2. Edit the script `start.do`: set the project path in `set_prj`.  
3. In the `Transcript` window, run:	do start.do
4. After simulation finishes, a file `data_cordicparam_v2.txt` will be generated.  
5. **MATLAB**: in the `Console` window, navigate to the path cd:/your_path
6. Run the script (F5).  
7. View the results.
