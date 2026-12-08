alpha=0; bravo=0
while true; do
  if curl -s http://127.0.0.1/ | grep -q "ONLINE"; then
    king=$(cat /root/king.txt 2>/dev/null | tr -d '[:space:]')
    [[ "$king" == "TEAM_ALPHA" ]] && ((alpha+=10))
    [[ "$king" == "TEAM_BRAVO" ]] && ((bravo+=10))
    echo "[$(date +%H:%M:%S)] King: $king | ALPHA: $alpha pts | BRAVO: $bravo pts"
  else
    echo "[$(date +%H:%M:%S)] WARNING: Port 80 DOWN - Zero points awarded!"
  fi
  sleep 15
done
