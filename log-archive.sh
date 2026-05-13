#!/bin/bash

logdir=$1

date=$(date +%F)
date="${date//-/}"

time=$(date +%T)
time="${time//:/}"

mkdir -p /var/backup

sudo tar -cvpzf /var/backup/logs_archive_${date}_${time}.tar.gz $logdir
