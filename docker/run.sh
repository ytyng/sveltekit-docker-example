#!/usr/bin/env zsh

cd $(dirname $0)
. ./config.sh
cd ..

# Stop and remove existing container if running
echo "🛑 Stopping existing container..."
docker stop sveltekit-app 2>/dev/null || true
docker rm sveltekit-app 2>/dev/null || true

# Run the Docker container
echo "🚀 Starting SvelteKit application..."
docker run -d \
    --name sveltekit-app \
    -p 3000:3000 \
    --restart unless-stopped \
    $image_name:$image_tag

# Check if container started successfully
if [ $? -eq 0 ]; then
    echo "✅ Container started successfully!"
    echo "🌐 Application available at: http://localhost:3000"
    echo "📋 Container name: sveltekit-app"
    
    # Show container status
    docker ps | grep sveltekit-app
    
    echo ""
    echo "📝 Useful commands:"
    echo "  - View logs: docker logs -f sveltekit-app"
    echo "  - Stop app: docker stop sveltekit-app"
    echo "  - Remove app: docker rm sveltekit-app"
else
    echo "❌ Failed to start container!"
    exit 1
fi
