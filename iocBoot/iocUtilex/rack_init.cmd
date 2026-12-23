
epicsEnvSet("SLAVE_ADDRESS", 1)
epicsEnvSet("POLL_MSEC", 1000)


drvAsynIPPortConfigure("ModbusPort_$(IP_ADDR)", "$(IP_ADDR)", 0, 0, 0) 
modbusInterposeConfig("ModbusPort_$(IP_ADDR)", 0, 100, 0)

## Read coil registers
drvModbusAsynConfigure("PE-$(AP):RG$(RG_NUM)-CoilRead", "ModbusPort_$(IP_ADDR)", ${SLAVE_ADDRESS}, 1, 201, 1, "UINT16", ${POLL_MSEC}, "Default") 

## Write coil registers
drvModbusAsynConfigure("PE-$(AP):RG$(RG_NUM)-CoilWrite", "ModbusPort_$(IP_ADDR)", ${SLAVE_ADDRESS}, 5, 201, 1, "UINT16", ${POLL_MSEC}, "Default") 

## Read int input registers (Big Endian)
drvModbusAsynConfigure("PE-$(AP):RG$(RG_NUM)-IntInputRead", "ModbusPort_$(IP_ADDR)", ${SLAVE_ADDRESS}, 4, 1, 103, "UINT16", ${POLL_MSEC}, "Default")

## Read float input registers (Little Endian)
drvModbusAsynConfigure("PE-$(AP):RG$(RG_NUM)-FloatInputRead", "ModbusPort_$(IP_ADDR)", ${SLAVE_ADDRESS}, 4, 2, 67, "FLOAT32_LE", ${POLL_MSEC}, "Default")

## Write int holding registers
drvModbusAsynConfigure("PE-$(AP):RG$(RG_NUM)-IntHoldingWrite", "ModbusPort_$(IP_ADDR)", ${SLAVE_ADDRESS}, 16, 303, 20, "UINT16", ${POLL_MSEC}, "Default")

## Read int holding registers
drvModbusAsynConfigure("PE-$(AP):RG$(RG_NUM)-IntHoldingRead", "ModbusPort_$(IP_ADDR)", ${SLAVE_ADDRESS}, 3, 303, 20, "UINT16", ${POLL_MSEC}, "Default")

## For Temperature records 
## Write float holding registers
drvModbusAsynConfigure("PE-$(AP):RG$(RG_NUM)-FloatHoldingWrite", "ModbusPort_$(IP_ADDR)", ${SLAVE_ADDRESS}, 16, 301, 2, "FLOAT32_LE", ${POLL_MSEC}, "Default")

## Read float holding registers
drvModbusAsynConfigure("PE-$(AP):RG$(RG_NUM)-FloatHoldingRead", "ModbusPort_$(IP_ADDR)", ${SLAVE_ADDRESS}, 3, 301, 2, "FLOAT32_LE", ${POLL_MSEC}, "Default")


#asynSetTraceIOMask("ModbusPort_10.0.0.21", -1, 0x2)  # HEX дамп
#asynSetTraceMask("ModbusPort_10.0.0.21", -1, 0xFF)   # Всю отладку
#
#asynSetTraceIOMask("PE-$(AP):RG$(RG_NUM)-IntHoldingWrite", -1, 0x2)
#asynSetTraceMask("PE-$(AP):RG$(RG_NUM)-IntHoldingWrite", -1, 0xFF)
#dbLoadRecords("db/test.db", "AP=$(AP), RG_NUM=$(RG_NUM), RK_LEFT=$(RK_LEFT), RK_RIGHT=$(RK_RIGHT)")

dbLoadTemplate("db/utilex_pv.substitutions", "AP=$(AP), RG_NUM=$(RG_NUM), RK_LEFT=$(RK_LEFT), RK_RIGHT=$(RK_RIGHT)")
#dbLoadRecords("db/temp_records.db", "AP=$(AP), RG_NUM=$(RG_NUM), RK_LEFT=$(RK_LEFT), RK_RIGHT=$(RK_RIGHT)")

