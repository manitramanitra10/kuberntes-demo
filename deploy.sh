set -e

NAME="kubernetes-demo-api"
USERNAME="manitramanitra"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing Docker image to Docker Hub..."
docker push $IMAGE

echo "Deploying to Kubernetes..."
kubectl apply -f k8s/

echo "Getting pods and services..."
kubectl get pods
kubectl get services

echo "Deployment complete. You can check the status with 'kubectl get pods' and 'kubectl get services'."

# Get service URL for NodePort service
kubectl get service kubernetes-demo-service -o jsonpath='http://127.0.0.1:'{.spec.ports[0].nodePort}'' && echo ""
