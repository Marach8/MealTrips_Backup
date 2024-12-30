#!/bin/bash

# Input: Pass 'dev' or 'prod' as an argument to the script
ENV=$1

# Validate the input
if [[ "$ENV" != "dev" && "$ENV" != "prod" ]]; then
  echo "Usage: $0 [dev|prod]"
  exit 1
fi

# Determine the version file based on the environment
if [[ "$ENV" == "dev" ]]; then
  VERSION_FILE="version_dev.txt"
else
  VERSION_FILE="version_prod.txt"
fi

# Check if the version file exists
if [[ ! -f $VERSION_FILE ]]; then
  echo "Error: $VERSION_FILE not found!"
  exit 1
fi

# Read the version from the file
VERSION=$(cat $VERSION_FILE)

# Detect OS and update pubspec.yaml with the appropriate sed syntax
echo "Updating pubspec.yaml to version $VERSION"
if [[ "$OSTYPE" == "darwin"* ]]; then
  # macOS
  sed -i '' "s/^version: .*/version: $VERSION/" pubspec.yaml
else
  # Linux
  sed -i "s/^version: .*/version: $VERSION/" pubspec.yaml
fi

# Confirmation
echo "pubspec.yaml updated successfully to version $VERSION"
