#!/bin/bash

# yepa-enhanced.sh - Advanced VSCode terminal setup
# Creates customizable terminal layouts for your AI assistants
# 
# Usage: yepa [configuration] [flags]
# Configurations: fullequip (default), cleverteam, slowteam
# Flags: --usage, --help, --no-icons

# Configuration variables
SCRIPT_VERSION="2.0.0"
USE_ICONS=true
SHOW_USAGE=false
CONFIG="fullequip"

# Terminal configurations with icons and names
declare -A TERMINALS=(
    ["claude"]="🤖 Claude Code:claude-code"
    ["qwen"]="🧠 Qwen AI:qwen"  
    ["gemini"]="💎 Gemini CLI:gemini"
    ["usage"]="📊 CC Usage:ccusage"
)

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Function to print colored output
print_colored() {
    local color=$1
    local message=$2
    echo -e "${color}${message}${NC}"
}

# Function to show help
show_help() {
    cat << EOF
🎯 YEPA - Your Enhanced Programming Assistant v${SCRIPT_VERSION}

USAGE:
    yepa [configuration] [flags]

CONFIGURATIONS:
    fullequip    All three AI assistants (default)
                 Layout: Claude Code | Qwen AI
                         Usage (tab)  | Gemini CLI
                 
    cleverteam   Claude Code only with usage monitoring
                 Layout: Claude Code
                         CC Usage (tab)
                 
    slowteam     Qwen and Gemini only
                 Layout: Qwen AI | Gemini CLI

FLAGS:
    --usage      Include Claude Code usage monitoring terminal (tab)
    --no-icons   Disable terminal icons  
    --help, -h   Show this help message
    --version    Show version information

EXAMPLES:
    yepa                    # Full setup with all assistants
    yepa fullequip --usage  # Full setup with usage monitoring
    yepa cleverteam         # Only Claude Code with usage
    yepa slowteam           # Only Qwen and Gemini
    yepa --no-icons         # Setup without terminal icons

TERMINAL ICONS:
    🤖 Claude Code - Your primary AI coding assistant
    🧠 Qwen AI     - Alternative AI for different perspectives  
    💎 Gemini CLI  - Google's AI assistant
    📊 CC Usage    - Claude Code usage monitoring

For more information, visit: https://github.com/your-repo/yepa
EOF
}

# Function to show version
show_version() {
    print_colored "$BLUE" "YEPA v${SCRIPT_VERSION} - Your Enhanced Programming Assistant"
    echo "Built for VSCode terminal automation"
}

# Parse command line arguments
parse_args() {
    while [[ $# -gt 0 ]]; do
        case $1 in
            fullequip|cleverteam|slowteam)
                CONFIG="$1"
                shift
                ;;
            --usage)
                SHOW_USAGE=true
                shift
                ;;
            --no-icons)
                USE_ICONS=false
                shift
                ;;
            --help|-h)
                show_help
                exit 0
                ;;
            --version)
                show_version
                exit 0
                ;;
            *)
                print_colored "$RED" "❌ Unknown option: $1"
                echo "Use --help for usage information"
                exit 1
                ;;
        esac
    done
}

# Function to get terminal display name
get_terminal_name() {
    local terminal_key=$1
    local terminal_info=${TERMINALS[$terminal_key]}
    local icon_name=$(echo "$terminal_info" | cut -d: -f1)
    local name_only=$(echo "$icon_name" | sed 's/^[[:space:]]*[^[:space:]]*[[:space:]]*//')
    
    if [[ "$USE_ICONS" == true ]]; then
        echo "$icon_name"
    else
        echo "$name_only"
    fi
}

# Function to get terminal command
get_terminal_command() {
    local terminal_key=$1
    local terminal_info=${TERMINALS[$terminal_key]}
    echo "$terminal_info" | cut -d: -f2
}

# Function to set terminal title and icon
set_terminal_title() {
    local terminal_key=$1
    local display_name=$(get_terminal_name "$terminal_key")
    
    # Set terminal title using escape sequences
    printf '\033]0;%s\007' "$display_name"
    
    # Also try VSCode specific title setting
    if command -v code >/dev/null 2>&1; then
        # This is a workaround - VSCode doesn't have direct API for terminal titles
        echo "# Terminal: $display_name"
    fi
}

# Function to create usage monitoring tab
create_usage_tab() {
    local parent_terminal=$1
    
    print_colored "$CYAN" "📊 Creating usage monitoring tab..."
    
    # Create new tab in the current terminal group
    code --command "workbench.action.terminal.newInActiveWorkspace" 2>/dev/null
    sleep 0.5
    
    # Set title and start ccusage
    set_terminal_title "usage"
    
    local usage_command=$(get_terminal_command "usage")
    print_colored "$YELLOW" "Starting: $usage_command"
    
    # Check if ccusage command exists
    if command -v "$usage_command" >/dev/null 2>&1; then
        echo "$usage_command"
    else
        print_colored "$YELLOW" "⚠️  ccusage command not found. You can install it or create a custom usage monitor."
        echo "# Usage monitoring placeholder"
        echo "# Install ccusage or create your own monitoring script"
        echo "echo 'Usage monitoring not available - install ccusage command'"
    fi
    
    sleep 0.5
}

# Enhanced terminal setup with configurations
setup_terminals_enhanced() {
    local config=$1
    
    print_colored "$GREEN" "🚀 YEPA! Setting up '$config' configuration..."
    echo
    
    case $config in
        "fullequip")
            setup_fullequip_layout
            ;;
        "cleverteam") 
            setup_cleverteam_layout
            ;;
        "slowteam")
            setup_slowteam_layout
            ;;
        *)
            print_colored "$RED" "❌ Unknown configuration: $config"
            exit 1
            ;;
    esac
    
    print_colored "$GREEN" "✅ Setup complete!"
    show_layout_summary "$config"
}

# Full equipment layout: Claude | Qwen
#                        Usage  | Gemini  
setup_fullequip_layout() {
    print_colored "$BLUE" "📋 Creating full equipment layout..."
    
    # Split current terminal to create right column
    code --command "workbench.action.terminal.split" 2>/dev/null
    sleep 0.8
    
    # Split the right terminal horizontally
    code --command "workbench.action.terminal.split" 2>/dev/null
    sleep 0.8
    
    # Go back to left terminal (Claude)
    code --command "workbench.action.terminal.focusPrevious" 2>/dev/null
    code --command "workbench.action.terminal.focusPrevious" 2>/dev/null
    sleep 0.5
    
    # Setup Claude Code terminal
    setup_claude_terminal
    
    # Add usage tab if requested or if it's default for fullequip
    if [[ "$SHOW_USAGE" == true ]]; then
        create_usage_tab "claude"
        # Return to Claude terminal
        code --command "workbench.action.terminal.focusPrevious" 2>/dev/null
        sleep 0.5
    fi
    
    # Move to top-right terminal (Qwen)
    code --command "workbench.action.terminal.focusNext" 2>/dev/null
    sleep 0.5
    setup_qwen_terminal
    
    # Move to bottom-right terminal (Gemini)  
    code --command "workbench.action.terminal.focusNext" 2>/dev/null
    sleep 0.5
    setup_gemini_terminal
    
    # Return focus to Claude Code terminal
    code --command "workbench.action.terminal.focusPrevious" 2>/dev/null
    code --command "workbench.action.terminal.focusPrevious" 2>/dev/null
    if [[ "$SHOW_USAGE" == true ]]; then
        code --command "workbench.action.terminal.focusPrevious" 2>/dev/null
    fi
}

# Clever team layout: Claude Code only with usage monitoring
setup_cleverteam_layout() {
    print_colored "$BLUE" "📋 Creating clever team layout..."
    
    # Setup Claude Code terminal
    setup_claude_terminal
    
    # Always include usage for cleverteam
    create_usage_tab "claude"
    
    # Return to Claude terminal  
    code --command "workbench.action.terminal.focusPrevious" 2>/dev/null
}

# Slow team layout: Qwen | Gemini
setup_slowteam_layout() {
    print_colored "$BLUE" "📋 Creating slow team layout..."
    
    # Split terminal vertically
    code --command "workbench.action.terminal.split" 2>/dev/null
    sleep 0.8
    
    # Setup Qwen in left terminal
    setup_qwen_terminal
    
    # Move to right terminal for Gemini
    code --command "workbench.action.terminal.focusNext" 2>/dev/null  
    sleep 0.5
    setup_gemini_terminal
    
    # Return focus to Qwen
    code --command "workbench.action.terminal.focusPrevious" 2>/dev/null
}

# Individual terminal setup functions
setup_claude_terminal() {
    local display_name=$(get_terminal_name "claude")
    local command=$(get_terminal_command "claude")
    
    print_colored "$CYAN" "🤖 Setting up $display_name..."
    set_terminal_title "claude"
    
    if command -v "$command" >/dev/null 2>&1; then
        echo "$command"
    else
        print_colored "$YELLOW" "⚠️  $command not found in PATH"
        echo "# $display_name not available - check installation"
    fi
    sleep 0.5
}

setup_qwen_terminal() {
    local display_name=$(get_terminal_name "qwen")  
    local command=$(get_terminal_command "qwen")
    
    print_colored "$CYAN" "🧠 Setting up $display_name..."
    set_terminal_title "qwen"
    
    if command -v "$command" >/dev/null 2>&1; then
        echo "$command"
    else
        print_colored "$YELLOW" "⚠️  $command not found in PATH"
        echo "# $display_name not available - check installation"
    fi
    sleep 0.5
}

setup_gemini_terminal() {
    local display_name=$(get_terminal_name "gemini")
    local command=$(get_terminal_command "gemini")
    
    print_colored "$CYAN" "💎 Setting up $display_name..."
    set_terminal_title "gemini" 
    
    if command -v "$command" >/dev/null 2>&1; then
        echo "$command"
    else
        print_colored "$YELLOW" "⚠️  $command not found in PATH"  
        echo "# $display_name not available - check installation"
    fi
    sleep 0.5
}

# Function to show layout summary
show_layout_summary() {
    local config=$1
    echo
    print_colored "$GREEN" "📱 Your terminal layout ($config):"
    
    case $config in
        "fullequip")
            echo "   $(get_terminal_name "claude")  │  $(get_terminal_name "qwen")"
            if [[ "$SHOW_USAGE" == true ]]; then
                echo "   $(get_terminal_name "usage") (tab) │  $(get_terminal_name "gemini")"
            else
                echo "                    │  $(get_terminal_name "gemini")"
            fi
            ;;
        "cleverteam")
            echo "   $(get_terminal_name "claude")"
            echo "   $(get_terminal_name "usage") (tab)"
            ;;
        "slowteam")
            echo "   $(get_terminal_name "qwen")  │  $(get_terminal_name "gemini")"
            ;;
    esac
    
    echo
    print_colored "$PURPLE" "💡 Pro tips:"
    echo "   • Use Ctrl+\` to toggle terminal panel"
    echo "   • Use Ctrl+Shift+\` to create new terminal"
    echo "   • Use Ctrl+PageUp/PageDown to switch between tabs"
    echo "   • Run 'yepa --help' for more options"
}

# Check VSCode environment
check_environment() {
    # Check if we're in VSCode
    if [[ -z "$VSCODE_PID" ]] && [[ "$TERM_PROGRAM" != "vscode" ]] && [[ -z "$VSCODE_INJECTION" ]]; then
        print_colored "$YELLOW" "⚠️  This script works best in VSCode's integrated terminal"
        print_colored "$CYAN" "💡 Open VSCode, open your project folder, then run 'yepa' in the terminal"
        echo
        read -p "Continue anyway? (y/N): " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            exit 0
        fi
    fi
    
    # Check if we're in a project directory
    if [[ ! -f "package.json" ]] && [[ ! -f "requirements.txt" ]] && [[ ! -f "Cargo.toml" ]] && [[ ! -f "go.mod" ]] && [[ ! -d ".git" ]]; then
        print_colored "$YELLOW" "💡 Consider running this in a project directory for better context"
        echo
    fi
}

# Main function
main() {
    # Parse command line arguments
    parse_args "$@"
    
    # Show header
    print_colored "$BLUE" "🎯 YEPA - Your Enhanced Programming Assistant v${SCRIPT_VERSION}"
    print_colored "$BLUE" "================================================================"
    echo
    
    # Check environment
    check_environment
    
    # Setup terminals based on configuration
    setup_terminals_enhanced "$CONFIG"
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi