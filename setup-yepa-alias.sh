#!/bin/bash

# setup-yepa-alias.sh - Install YEPA command globally

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
YEPA_SCRIPT="$SCRIPT_DIR/yepa-enhanced.sh"
CCUSAGE_SCRIPT="$SCRIPT_DIR/ccusage"

install_alias() {
    echo "🔧 Installing YEPA alias..."
    
    # Determine which shell config file to use
    if [[ "$SHELL" == *"zsh"* ]]; then
        CONFIG_FILE="$HOME/.zshrc"
    elif [[ "$SHELL" == *"bash"* ]]; then
        CONFIG_FILE="$HOME/.bashrc"
    else
        CONFIG_FILE="$HOME/.bashrc"  # Default fallback
    fi
    
    # Create alias lines
    YEPA_ALIAS="alias yepa='$YEPA_SCRIPT'"
    CCUSAGE_ALIAS="alias ccusage='$CCUSAGE_SCRIPT'"
    
    # Check if aliases already exist
    if grep -q "alias yepa=" "$CONFIG_FILE" 2>/dev/null; then
        echo "⚠️  YEPA alias already exists in $CONFIG_FILE"
        echo "🔄 Updating existing aliases..."
        sed -i.bak "s|alias yepa=.*|$YEPA_ALIAS|" "$CONFIG_FILE"
    else
        echo "➕ Adding YEPA aliases to $CONFIG_FILE"
        echo "" >> "$CONFIG_FILE"
        echo "# YEPA - Your Enhanced Programming Assistant" >> "$CONFIG_FILE"
        echo "$YEPA_ALIAS" >> "$CONFIG_FILE"
    fi
    
    # Add ccusage alias
    if ! grep -q "alias ccusage=" "$CONFIG_FILE" 2>/dev/null; then
        echo "$CCUSAGE_ALIAS" >> "$CONFIG_FILE"
    fi
    
    echo "✅ Alias installed! Reload your shell or run:"
    echo "   source $CONFIG_FILE"
    echo ""
    echo "💡 Now you can type 'yepa' in any VSCode terminal to set up your AI assistants!"
    echo "💡 Use 'ccusage' to monitor Claude Code usage!"
}

# Alternative: Create a symlink in /usr/local/bin (requires sudo)
install_global() {
    echo "🌐 Installing YEPA globally (requires sudo)..."
    
    if command -v sudo >/dev/null 2>&1; then
        sudo ln -sf "$YEPA_SCRIPT" /usr/local/bin/yepa
        sudo ln -sf "$CCUSAGE_SCRIPT" /usr/local/bin/ccusage
        sudo chmod +x /usr/local/bin/yepa
        sudo chmod +x /usr/local/bin/ccusage
        echo "✅ YEPA installed globally! You can now use 'yepa' from anywhere."
        echo "✅ ccusage installed globally! You can now use 'ccusage' from anywhere."
    else
        echo "❌ sudo not available. Using alias method instead."
        install_alias
    fi
}

# Create a local bin directory method
install_local_bin() {
    echo "📁 Installing YEPA to local bin..."
    
    # Create ~/bin if it doesn't exist
    mkdir -p "$HOME/bin"
    
    # Copy scripts to ~/bin
    cp "$YEPA_SCRIPT" "$HOME/bin/yepa"
    cp "$CCUSAGE_SCRIPT" "$HOME/bin/ccusage"
    chmod +x "$HOME/bin/yepa"
    chmod +x "$HOME/bin/ccusage"
    
    # Add ~/bin to PATH if not already there
    SHELL_CONFIG="$HOME/.bashrc"
    if [[ "$SHELL" == *"zsh"* ]]; then
        SHELL_CONFIG="$HOME/.zshrc"
    fi
    
    if ! grep -q 'export PATH="$HOME/bin:$PATH"' "$SHELL_CONFIG" 2>/dev/null; then
        echo 'export PATH="$HOME/bin:$PATH"' >> "$SHELL_CONFIG"
        echo "📝 Added ~/bin to PATH in $SHELL_CONFIG"
    fi
    
    echo "✅ YEPA installed to ~/bin/yepa"
    echo "✅ ccusage installed to ~/bin/ccusage"
    echo "🔄 Reload your shell or run: source $SHELL_CONFIG"
}

main() {
    echo "🎯 YEPA Installation Script"
    echo "=========================="
    echo ""
    echo "Choose installation method:"
    echo "1) Shell alias (works in current shell)"
    echo "2) Local bin directory (~/bin/yepa)"
    echo "3) Global installation (/usr/local/bin/yepa - requires sudo)"
    echo ""
    read -p "Enter choice (1-3, or press Enter for option 2): " choice
    
    case ${choice:-2} in
        1)
            install_alias
            ;;
        2)
            install_local_bin
            ;;
        3)
            install_global
            ;;
        *)
            install_local_bin
            ;;
    esac
    
    echo ""
    echo "🎉 Setup complete! Try running 'yepa' in VSCode terminal."
    echo "📊 Use 'ccusage' to monitor your Claude Code usage!"
}

# Verify the scripts exist
if [[ ! -f "$YEPA_SCRIPT" ]]; then
    echo "❌ Error: yepa-enhanced.sh not found at $YEPA_SCRIPT"
    exit 1
fi

if [[ ! -f "$CCUSAGE_SCRIPT" ]]; then
    echo "❌ Error: ccusage not found at $CCUSAGE_SCRIPT"
    exit 1
fi

main "$@"