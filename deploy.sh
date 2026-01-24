set -e

NAME="kubernetes-demo-api"
USERNAME="colorblind57"
IMAGE="$USERNAME/$NAME:latest"

echo "Building docker image"

docker build -t $IMAGE .

echo "Pushing image to docker hub"

docker push $IMAGE

echo "Applying Kubernetes manifests..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting Pods..."

kubectl get pods

echo "Getting Services..."
kubectl get services

echo "fetching the main service"
kubectl get service $NAME-service