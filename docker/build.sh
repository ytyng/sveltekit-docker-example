#!/usr/bin/env zsh

cd $(dirname $0)
. ./config.sh
cd ..

# Build Docker image
echo "🏗️  Building Docker image: $image_name:$image_tag"
docker build -t $image_name:$image_tag -f docker/Dockerfile .

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ Docker image built successfully!"
    echo "📋 Image: $image_name:$image_tag"
    
    # Show image information
    docker images | grep $image_name
else
    echo "❌ Docker build failed!"
    exit 1
fi