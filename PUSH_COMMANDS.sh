#!/bin/bash

# Commands to push GraphRAG Project to GitHub
# Update the repository URL below with your GitHub repo

echo "🚀 Setting up and pushing to GitHub..."
echo ""

# Step 1: Initialize Git
echo "📦 Step 1: Initializing Git..."
git init

# Step 2: Add all files
echo ""
echo "📝 Step 2: Adding files..."
git add .

# Step 3: Check what will be committed
echo ""
echo "📋 Step 3: Files to be committed:"
git status --short

# Step 4: Create initial commit
echo ""
echo "💾 Step 4: Creating initial commit..."
git commit -m "Initial commit: GraphRAG Pipeline - Knowledge Graph-Based Retrieval

- Build knowledge graphs from text using LLM extraction
- Multi-hop reasoning with NetworkX graph traversal
- Enables finding hidden connections between entities
- Complete Jupyter notebook with implementation"

# Step 5: Add remote
echo ""
echo "🔗 Step 5: Adding GitHub remote..."
git remote add origin https://github.com/vbhargava25/Graphrragh.git

# Step 6: Set branch to main
echo ""
echo "🌿 Step 6: Setting branch to main..."
git branch -M main

# Step 7: Push to GitHub
echo ""
echo "⬆️  Step 7: Pushing to GitHub..."
echo "   (You may be prompted for GitHub credentials)"
git push -u origin main

echo ""
echo "✅ Done! Your project is now on GitHub!"
