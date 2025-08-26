#!/bin/bash

# yepa - VSCode terminal setup script
# Sets up dual screen terminal configuration:
# Left: Claude Code
# Right Top: Qwen 
# Right Bottom: Gemini

# Function to create and configure terminals
setup_terminals() {
    echo "Setting up terminal configuration..."
    
    # Create first split (vertical) - this will be the right column
    code --command "workbench.action.terminal.split"
    sleep 1
    
    # Split the right terminal horizontally for qwen (top) and gemini (bottom)
    code --command "workbench.action.terminal.split"
    sleep 1
    
    # Navigate back to first terminal (left - for claude code)
    code --command "workbench.action.terminal.focusPrevious"
    code --command "workbench.action.terminal.focusPrevious"
    sleep 1
    
    # Start Claude Code in the left terminal
    echo "Starting Claude Code..."
    sleep 1
    
    # Move to right top terminal (qwen)
    code --command "workbench.action.terminal.focusNext"
    sleep 1
    
    # Start qwen in the top right terminal
    echo "Starting Qwen..."
    sleep 1
    
    # Move to bottom right terminal (gemini)
    code --command "workbench.action.terminal.focusNext"
    sleep 1
    
    # Start Gemini in the bottom right terminal
    echo "Starting Gemini..."
    sleep 1
    
    # Return focus to the first terminal (Claude Code)
    code --command "workbench.action.terminal.focusPrevious"
    code --command "workbench.action.terminal.focusPrevious"
}

# Enhanced version that actually runs the commands
setup_terminals_with_commands() {
    echo "🚀 Setting up your AI assistant terminals..."
    
    # Get current working directory to ensure commands run in project context
    PROJECT_DIR=$(pwd)
    
    # Create terminals and run commands using VSCode's sendText command
    # Terminal 1 (Left): Claude Code
    echo "📋 Setting up Claude Code terminal..."
    
    # Create right split
    code --command "workbench.action.terminal.split"
    sleep 0.5
    
    # Create bottom split on the right
    code --command "workbench.action.terminal.split" 
    sleep 0.5
    
    # Go back to left terminal and start Claude Code
    code --command "workbench.action.terminal.focusPrevious"
    code --command "workbench.action.terminal.focusPrevious"
    sleep 0.5
    
    # Send command to start Claude Code
    osascript -e "
    tell application \"Visual Studio Code\"
        activate
    end tell
    tell application \"System Events\"
        keystroke \"claude-code\"
        key code 36
    end tell" 2>/dev/null || {
        # Fallback for non-macOS systems
        code --command "workbench.action.terminal.sendSequence" --args '{"text":"claude-code\n"}'
    }
    
    sleep 1
    
    # Move to top right terminal (Qwen)
    echo "🧠 Setting up Qwen terminal..."
    code --command "workbench.action.terminal.focusNext"
    sleep 0.5
    
    # Start Qwen
    osascript -e "
    tell application \"System Events\"
        keystroke \"qwen\"
        key code 36
    end tell" 2>/dev/null || {
        code --command "workbench.action.terminal.sendSequence" --args '{"text":"qwen\n"}'
    }
    
    sleep 1
    
    # Move to bottom right terminal (Gemini)
    echo "💎 Setting up Gemini terminal..."
    code --command "workbench.action.terminal.focusNext"
    sleep 0.5
    
    # Start Gemini CLI
    osascript -e "
    tell application \"System Events\"
        keystroke \"gemini\"
        key code 36
    end tell" 2>/dev/null || {
        code --command "workbench.action.terminal.sendSequence" --args '{"text":"gemini\n"}'
    }
    
    sleep 1
    
    # Return to Claude Code terminal
    code --command "workbench.action.terminal.focusPrevious"
    code --command "workbench.action.terminal.focusPrevious"
    
    echo "✅ Terminal setup complete!"
    echo "   Left: Claude Code"
    echo "   Right Top: Qwen"
    echo "   Right Bottom: Gemini"
}

# Simple version using terminal sequences
setup_simple() {
    echo "🚀 YEPA! Setting up your AI assistant terminals..."
    
    # Method 1: Using VSCode command palette approach
    {
        # Split terminal vertically (creates right pane)
        printf '\033]0;Claude Code\007'
        echo "Starting Claude Code setup..."
        
        # Open new terminal to the right
        code --command "workbench.action.terminal.split" &
        sleep 1
        
        # Split the right terminal horizontally
        code --command "workbench.action.terminal.split" &
        sleep 1
        
        # Send commands to each terminal
        echo "Terminals created. Please manually run:"
        echo "1. Left terminal: claude-code"
        echo "2. Top right terminal: qwen"  
        echo "3. Bottom right terminal: gemini"
        
    } || {
        # Fallback method
        echo "Using fallback method..."
        echo "Please manually:"
        echo "1. Split terminal (Ctrl+Shift+5)"
        echo "2. Split right terminal again (Ctrl+Shift+5)"
        echo "3. Run 'claude-code' in left terminal"
        echo "4. Run 'qwen' in top right terminal"
        echo "5. Run 'gemini' in bottom right terminal"
    }
}

# Main execution
main() {
    # Check if we're in VSCode
    if [ -z "$VSCODE_PID" ] && [ -z "$TERM_PROGRAM" ]; then
        echo "⚠️  This script should be run from within VSCode terminal"
        echo "💡 Open VSCode, open your project folder, then run 'yepa' in the terminal"
        exit 1
    fi
    
    echo "🎯 YEPA! - Your Enhanced Programming Assistant setup"
    echo "Setting up dual-screen terminal configuration..."
    echo ""
    
    setup_simple
}

# Execute main function
main "$@"