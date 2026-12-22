(
set -e
if [ "$(basename -- "$0")" = "run.sh" ] && [ -f "$0" ]; then
  cd "$(dirname -- "$0")"
elif [ "$(basename "$PWD")" != "devops-pg3" ]; then
  [ -d devops-pg3 ] || git clone https://github.com/Pranav-Hathwar/devops-pg3.git
  cd devops-pg3
fi
docker build -t my-flask-app .
docker rm -f devops-pg3 >/dev/null 2>&1 || true
port=5000
while ss -ltn | grep -q ":$port "; do port=$((port+1)); done
docker run -d --name devops-pg3 -p "$port:5000" my-flask-app
docker ps --filter name=devops-pg3
echo
curl -sS --retry 20 --retry-delay 1 --retry-all-errors "http://localhost:$port" 2>/dev/null
echo
echo "Program 3 is running at http://localhost:$port"
echo "Stop it with: docker rm -f devops-pg3"
)
