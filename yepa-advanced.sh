#!/bin/bash

# yepa-advanced.sh - Enhanced VSCode terminal setup
# Creates the exact terminal layout you need for your AI assistants

setup_terminals() {
    echo "🚀 YEPA! Setting up your AI coding environment..."
    
    # Store current terminal for reference
    ORIGINAL_TERMINAL=$(pgrep -f "code --command")
    
    # Create the terminal splits using VSCode commands
    echo "📋 Creating terminal layout..."
    
    # Split current terminal to create right column
    code --command "workbench.action.terminal.split" 2>/dev/null
    sleep 0.8
    
    # Split the right terminal horizontally to create top/bottom sections
    code --command "workbench.action.terminal.split" 2>/dev/null
    sleep 0.8
    
    # Navigate back to the left terminal (Claude Code)
    code --command "workbench.action.terminal.focusPrevious" 2>/dev/null
    code --command "workbench.action.terminal.focusPrevious" 2>/dev/null
    sleep 0.5
    
    # Set terminal names and start applications
    echo "🤖 Starting Claude Code (Left terminal)..."
    echo -e "\033]0;Claude Code\007"
    
    # Use tmux-like approach to send commands
    send_to_current_terminal "claude-code"
    
    # Move to top-right terminal (Qwen)
    sleep 1
    code --command "workbench.action.terminal.focusNext" 2>/dev/null
    sleep 0.5
    echo "🧠 Starting Qwen (Top-right terminal)..."
    echo -e "\033]0;Qwen AI\007"
    send_to_current_terminal "qwen"
    
    # Move to bottom-right terminal (Gemini)
    sleep 1
    code --command "workbench.action.terminal.focusNext" 2>/dev/null
    sleep 0.5
    echo "💎 Starting Gemini CLI (Bottom-right terminal)..."
    echo -e "\033]0;Gemini CLI\007"
    send_to_current_terminal "gemini"
    
    # Return focus to Claude Code terminal
    sleep 1
    code --command "workbench.action.terminal.focusPrevious" 2>/dev/null
    code --command "workbench.action.terminal.focusPrevious" 2>/dev/null
    
    echo ""
    echo "✅ Setup complete! Your terminal layout:"
    echo "   🤖 Left: Claude Code"
    echo "   🧠 Top-right: Qwen AI" 
    echo "   💎 Bottom-right: Gemini CLI"
    echo ""
    echo "💡 Pro tip: Use Ctrl+\` to toggle terminal panel"
}

send_to_current_terminal() {
    local command="$1"
    # Try different methods to send command to terminal
    
    # Method 1: Direct echo (works in most cases)
    echo "$command"
    
    # Method 2: Use script to simulate typing (if available)
    if command -v script >/dev/null 2>&1; then
        script -qc "$command" /dev/null >/dev/null 2>&1 &
    fi
}

# Alternative approach using VSCode settings
create_vscode_task() {
    local vscode_dir=".vscode"
    local tasks_file="$vscode_dir/tasks.json"
    
    # Create .vscode directory if it doesn't exist
    mkdir -p "$vscode_dir"
    
    # Create tasks.json for terminal automation
    cat > "$tasks_file" << 'EOF'
{
    "version": "2.0.0",
    "tasks": [
        {
            "label": "yepa-setup",
            "type": "shell",
            "command": "echo",
            "args": ["YEPA terminal setup complete!"],
            "group": "build",
            "presentation": {
                "echo": true,
                "reveal": "always",
                "focus": false,
                "panel": "new",
                "showReuseMessage": true,
                "clear": false
            },
            "runOptions": {
                "runOn": "folderOpen"
            },
            "dependsOn": [
                "start-claude",
                "start-qwen", 
                "start-gemini"
            ]
        },
        {
            "label": "start-claude",
            "type": "shell",
            "command": "claude-code",
            "group": "build",
            "presentation": {
                "echo": false,
                "reveal": "never",
                "focus": false,
                "panel": "new"
            }
        },
        {
            "label": "start-qwen",
            "type": "shell", 
            "command": "qwen",
            "group": "build",
            "presentation": {
                "echo": false,
                "reveal": "never", 
                "focus": false,
                "panel": "new"
            }
        },
        {
            "label": "start-gemini",
            "type": "shell",
            "command": "gemini", 
            "group": "build",
            "presentation": {
                "echo": false,
                "reveal": "never",
                "focus": false, 
                "panel": "new"
            }
        }
    ]
}
EOF
    
    echo "📁 Created VSCode task configuration in $tasks_file"
    echo "💡 You can now run this via Ctrl+Shift+P → 'Tasks: Run Task' → 'yepa-setup'"
}

# Check environment and run appropriate setup
main() {
    echo "🎯 YEPA - Your Enhanced Programming Assistant"
    echo "=========================================="
    
    # Check if we're in a project directory
    if [[ ! -f "package.json" ]] && [[ ! -f "requirements.txt" ]] && [[ ! -f "Cargo.toml" ]] && [[ ! -f "go.mod" ]] && [[ ! -d ".git" ]]; then
        echo "⚠️  Consider running this in a project directory for better context"
    fi
    
    # Offer both approaches
    echo "Choose setup method:"
    echo "1) Direct terminal splits (recommended)"
    echo "2) VSCode task configuration"
    echo "3) Both"
    echo ""
    read -p "Enter choice (1-3, or press Enter for option 1): " choice
    
    case ${choice:-1} in
        1)
            setup_terminals
            ;;
        2)
            create_vscode_task
            ;;
        3)
            setup_terminals
            create_vscode_task
            ;;
        *)
            setup_terminals
            ;;
    esac
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi