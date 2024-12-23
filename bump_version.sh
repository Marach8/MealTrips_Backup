#!/bin/bash

FLAVOR=$1 # dev or prod

if [[ "$FLAVOR" == "dev" ]]; then
    VERSION_FILE="version_dev.txt"
elif [[ "$FLAVOR" == "prod" ]]; then
    VERSION_FILE="version_prod.txt"
else
    echo "Error: Flavor not specified or invalid. Use 'dev' or 'prod'."
    exit 1
fi

# Read current version
VERSION=$(cat $VERSION_FILE)
VERSION_NUMBER=$(echo $VERSION | cut -d '+' -f 1)
BUILD_NUMBER=$(echo $VERSION | cut -d '+' -f 2)

# Increment build number
BUILD_NUMBER=$((BUILD_NUMBER + 1))
NEW_VERSION="${VERSION_NUMBER}+${BUILD_NUMBER}"

# Update the version file
echo $NEW_VERSION > $VERSION_FILE
echo "Updated $FLAVOR version to $NEW_VERSION"

# Detect OS and use the appropriate sed syntax
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    sed -i '' "s/version: .*/version: ${NEW_VERSION}/" pubspec.yaml
else
    # Linux
    sed -i "s/version: .*/version: ${NEW_VERSION}/" pubspec.yaml
fi

# Stage, commit, and push changes
git add .
git commit -m "Bump version to ${NEW_VERSION}"
git push https://sam-shot:$GITHUB_TOKEN@github.com/Mealtrips-Food/mealtrips_vendor_v2.git dev