function stop --description 'Suspend the machine after a delay (default 5m)'
    set -l delay 5m
    test -n "$argv[1]"; and set delay $argv[1]
    nohup bash -c "sleep $delay && systemctl suspend" >/dev/null 2>&1 &
    echo "System will suspend in $delay"
end
