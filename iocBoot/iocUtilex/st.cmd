#!../../bin/linux-x86_64/Utilex


< envPaths


cd "${TOP}"

## Register all support components
dbLoadDatabase "dbd/Utilex.dbd"
Utilex_registerRecordDeviceDriver pdbbase

iocshLoad("${TOP}/iocBoot/${IOC}/rack_init.cmd", "IP_ADDR=10.0.0.21:502, AP=jora, RG_NUM=1, RK_LEFT=1, RK_RIGHT=2")



cd "${TOP}/iocBoot/${IOC}"
iocInit
