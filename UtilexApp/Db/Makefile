# SPDX-FileCopyrightText: 1998 Argonne National Laboratory
#
# SPDX-License-Identifier: EPICS

TOP=../..
include $(TOP)/configure/CONFIG
#----------------------------------------
#  ADD MACRO DEFINITIONS AFTER THIS LINE

#----------------------------------------------------
# Create and install (or just install) into <top>/db
# databases, templates, substitutions like this
DB += coil_read.template   
DB += float_holding_read.template   
DB += float_input.template       
DB += int_holding_write.template  
DB += utilex_pv.substitutions
DB += coil_write.template  
DB += float_holding_write.template  
DB += int_holding_read.template  
DB += int_input.template
DB += temp_records.db
# BEFORE
# DB += test.db
# AFTER

#----------------------------------------------------
# If <anyname>.db template is not named <anyname>*.template add
# <anyname>_template = <templatename>

include $(TOP)/configure/RULES
#----------------------------------------
#  ADD RULES AFTER THIS LINE

