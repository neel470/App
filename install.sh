#!/data/data/com.termux/files/usr/bin/bash

echo "🔧 Installing App Enumerator v2.0..."

# Update and install dependencies
pkg update -y && pkg upgrade -y
pkg install curl -y

echo "📦 Dependencies installed"

# Copy main script to home directory
cp app_enum.sh ~/
cp stealth_enum.sh ~/
chmod +x ~/app_enum.sh ~/stealth_enum.sh

# Create shortcuts
cat > ~/app-list << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
cd ~
./app_enum.sh
EOF

cat > ~/stealth-list << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
cd ~
./stealth_enum.sh &
echo "✅ Running in background..."
EOF

chmod +x ~/app-list ~/stealth-list

echo "✅ Installation Complete!"
echo ""
echo "Usage:"
echo "  ./app-list          # Normal mode (shows progress)"
echo "  ./stealth-list      # Stealth mode (silent)"
echo ""
echo "First run needs storage permission!"

