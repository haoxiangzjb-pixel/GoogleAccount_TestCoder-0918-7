# Memory Usage Report - Sat Oct 18 19:16:09 UTC 2025
# Generated on c-68f3e750-010ec5a6-e21068d67c1a

## Memory Information:
               total        used        free      shared  buff/cache   available
Mem:           534Mi       286Mi        42Mi        36Ki       216Mi       247Mi
Swap:             0B          0B          0B

## Detailed Memory Information:
MemTotal:         546884 kB
MemFree:           42768 kB
MemAvailable:     253144 kB
Buffers:            1156 kB
Cached:           197784 kB
SwapCached:            0 kB
SwapTotal:             0 kB
SwapFree:              0 kB

## Top 10 Memory-Consuming Processes:
USER       PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root         3 12.7 58.2 822532 318320 pts/0   Sl+  19:15   0:05 python openhands/action_execution_server.py --no-enable-browser --working-dir /workspace 35123
root       243  0.0  0.7   8532  4276 pts/2    R+   19:16   0:00 ps aux --sort=-%mem
root        28  0.2  0.7   6208  4048 ?        Ss   19:15   0:00 /usr/bin/tmux new-session -P -F#{session_id} -sopenhands-qwencoder-afc25785-70b2-418f-8cdf-4b049308ab15 -d -c /workspace -x 1000 -y 1000
root        37  0.0  0.6   4612  3764 pts/2    Ss   19:15   0:00 /bin/bash
root         1  0.0  0.6   6016  3436 ?        Ss+  19:15   0:00 sudo python openhands/action_execution_server.py --no-enable-browser --working-dir /workspace 35123
root       232  0.0  0.5   4348  3200 pts/2    S+   19:16   0:00 /bin/bash ./check_memory.sh
root       244  0.0  0.1   2916   876 pts/2    S+   19:16   0:00 head -11
root         2  0.0  0.0   6016   380 pts/0    Ss   19:15   0:00 sudo python openhands/action_execution_server.py --no-enable-browser --working-dir /workspace 35123
