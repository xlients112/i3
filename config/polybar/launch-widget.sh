#!/bin/bash
sleep 1
pkill -f "polybar widget-"

polybar widget-jam &
polybar widget-sistem &
polybar widget-tanggal &
polybar widget-musik &
