# SPDX-FileCopyrightText: 2003 Argonne National Laboratory
#
# SPDX-License-Identifier: EPICS

TOP=../..

include $(TOP)/configure/CONFIG
#----------------------------------------
#  ADD MACRO DEFINITIONS AFTER THIS LINE
#=============================

#=============================
# Build the IOC application

PROD_IOC = Utilex
# Utilex.dbd will be created and installed
DBD += Utilex.dbd

# Utilex.dbd will be made up from these files:
Utilex_DBD += base.dbd
Utilex_DBD += asyn.dbd
Utilex_DBD += drvAsynIPPort.dbd
Utilex_DBD += modbusSupport.dbd

# Include dbd files from all support applications:
#Utilex_DBD += xxx.dbd

# Add all the support libraries needed by this IOC
#Utilex_LIBS += xxx
Utilex_LIBS += modbus
Utilex_LIBS += asyn

# Utilex_registerRecordDeviceDriver.cpp derives from Utilex.dbd
Utilex_SRCS += Utilex_registerRecordDeviceDriver.cpp

# Build the main IOC entry point on workstation OSs.
Utilex_SRCS_DEFAULT += UtilexMain.cpp
Utilex_SRCS_vxWorks += -nil-

# Add support from base/src/vxWorks if needed
#Utilex_OBJS_vxWorks += $(EPICS_BASE_BIN)/vxComLibrary

# Finally link to the EPICS Base libraries
Utilex_LIBS += $(EPICS_BASE_IOC_LIBS)

#===========================

include $(TOP)/configure/RULES
#----------------------------------------
#  ADD RULES AFTER THIS LINE

