#!../../bin/linux-x86_64/Utilex

< envPaths

cd "${TOP}"

dbLoadDatabase "dbd/Utilex.dbd"
Utilex_registerRecordDeviceDriver pdbbase

dbLoadRecords("${TOP}/iocBoot/${IOC}/soft_test.db")

cd "${TOP}/iocBoot/${IOC}"

iocInit
