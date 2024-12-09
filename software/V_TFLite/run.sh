#!/bin/bash
echo "il file è partito" >> /home/pi/flag.txt
# Imposta i parametri della HiFiBerry
sudo amixer sset "ADC Left Input" "VINL1[SE]"
sudo amixer sset "ADC Right Input" "VINR1[SE]"
sudo amixer sset "ADC" 40dB

# Get hw_id HiFiBerry
hw_id=$(aplay -l | grep hifiberry | cut -b 6)

# starting jackd
nohup sudo /usr/bin/jackd -r -dalsa -dhw:$hw_id -p512 -r192000 -n7 &
printf "Jackd started \n"
sleep 5s

# starting jack-ring-socket-server
nohup sudo /home/pi/V_TFLite/start_jack_ring_server.sh &
printf "Jack-ring-socket-server started \n"

sleep 10s

# Run Task_1, Task_2, Task_3 and Detector
printf "Run Tasks \n"
nohup /usr/bin/python3 /home/pi/V_TFLite/task1_v3.py &
nohup /usr/bin/python3 /home/pi/V_TFLite/task2_v3.py &
nohup /usr/bin/python3 /home/pi/V_TFLite/task3_v3.py &
sleep 20s
printf "Run detector\n"
#nohup /usr/bin/python3 /home/pi/V_TFLite/detector_v3.py &
nohup sudo /home/pi/V_TFLite/det.sh &

# Risposta finale
echo "Tutti i processi sono stati avviati con successo."
#exit 0
