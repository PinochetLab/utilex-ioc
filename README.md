# Собираем IOC для работы со стойкой Utilex с поддержкой modbus

### (адрес устройства здесь - IP_ADDR=10.0.0.21:502, см. iocBoot/iocutilexIOC/st.cmd, может понадобиться изменить на свой!)

1) Изменяем пути у модулям EPICS, modbus и asyn в файле config/RELEASE. Пример путей:
```python
EPICS_BASE=/home/username/EPICS/base-7.0.9
ASYN=/home/username/asyn
MODBUS=/home/username/modbus
```
2) Переходим в папку с проектом (ИОКом) и выполняем команду **make** 
3) Если сборка прошла успешно, выполняем:
```bash
cd /utilexioc/iocBoot/iocutilexIOC

../../bin/linux-x86_64/utilexIOC st.cmd 
```

4) В терминале, где запущен IOC можем посмотреть список доступных каналов командой *dbl*. 

5) В другом терминале можно проверить доступность каналов командой caget имя_канала
Если не срабатывает, проверить переменный окружения и установить заново:
```bash
export EPICS_BASE=${HOME}/EPICS/base-7.0.9
export EPICS_HOST_ARCH=$(${EPICS_BASE}/startup/EpicsHostArch)
export PATH=${EPICS_BASE}/bin/${EPICS_HOST_ARCH}:${PATH}
```# utilex-ioc
