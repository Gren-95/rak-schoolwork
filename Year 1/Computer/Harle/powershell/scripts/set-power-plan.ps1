# toitesuvadite muutmise automatiseering
echo "Seadistame toitesuvandeid"
echo "Valime toiteprofiili Suur jõudlus"
# @echo "Valime toiteprofiili Energiasäästja"
# @echo "Valime toiteprofiili Tasakaalustatud"
POWERCFG /SETACTIVE 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
# POWERCFG /SETACTIVE a1841308-3541-4fab-bc81-f71556f20b4a
# POWERCFG /SETACTIVE 381b4222-f694-41f0-9685-ff5bb260df2e
echo "Nüüd kehtib toiteprofiil:"
POWERCFG /GETACTIVESCHEME
timeout 10
# 381b4222-f694-41f0-9685-ff5bb260df2e  (Tasakaalustatud)
# 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c  (Suur jõudlus)
# a1841308-3541-4fab-bc81-f71556f20b4a  (Energiasäästja) 
