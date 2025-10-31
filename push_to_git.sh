#!/bin/bash

# -----------------------------
# Basic Configuration
# -----------------------------
FOLDER_NAME="sample-website"
FILE_NAME="index.html"
GIT_REPO="https://gitlab.com/devops5543833/automation.git"
BRANCH_NAME="main"

# -----------------------------
# Step 1: Create Folder and HTML File
# -----------------------------
mkdir -p "$FOLDER_NAME"
cd "$FOLDER_NAME" || exit

# Create a simple portfolio HTML page
echo "<!DOCTYPE html>
<html>
<head>
  <title>My Portfolio</title>
  <style>
    body { font-family: Arial, sans-serif; background: #f5f5f5; text-align: center; padding: 50px; }
    h1 { color: #2c3e50; }
    p { font-size: 18px; color: #555; }
    button { padding: 10px 20px; font-size: 16px; border: none; border-radius: 5px; background-color: #3498db; color: white; cursor: pointer; }
    button:hover { background-color: #2980b9; }
  </style>
</head>
<body>
  <h1>Hi, I'm AMARNATH 👋</h1>
  <p>Welcome to my website — created automatically on $(date)</p>
  <button onclick=\"alert('Thanks for visiting!')\">Click Me</button>
</body>
</html>" > "$FILE_NAME"

echo "✅ Created folder '$FOLDER_NAME' and file '$FILE_NAME'"

# -----------------------------
# Step 2: Create .gitignore File
# -----------------------------
echo "# Ignore unnecessary files
*.log
*.tmp
*.bak
*.swp
node_modules/
__pycache__/
*.pyc
terraform.tfstate
terraform.tfstate.backup
.DS_Store
.env
.idea/
.vscode/
" > .gitignore

echo "✅ .gitignore file created"

# -----------------------------
# Step 3: Initialize Git
# -----------------------------
git init

# -----------------------------
# Step 4: Commit and Push
# -----------------------------
git add .
git commit -m "Add portfolio website file"
git branch -M "$BRANCH_NAME"
git remote add origin "$GIT_REPO" 2>/dev/null || true
git pull origin "$BRANCH_NAME" --allow-unrelated-histories
git push -u origin "$BRANCH_NAME"

# -----------------------------
# Step 5: Done
# -----------------------------
echo "🚀 Sample website pushed successfully to $GIT_REPO"

