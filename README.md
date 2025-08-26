# YEPA - Your Enhanced Programming Assistant v2.0

🚀 **Automated terminal setup for your AI coding workflow in VSCode**

## What is YEPA?

YEPA automatically configures your VSCode terminal layout for optimal AI-assisted development with multiple configurations, custom icons, and usage monitoring:

### 🎯 **Configurations Available**

#### 📱 **fullequip** (default) - All AI assistants
```
🤖 Claude Code  │  🧠 Qwen AI
📊 CC Usage (tab) │  💎 Gemini CLI
```

#### 🧠 **cleverteam** - Claude Code focus  
```
🤖 Claude Code
📊 CC Usage (tab)
```

#### 🐌 **slowteam** - Alternative AIs only
```
🧠 Qwen AI  │  💎 Gemini CLI
```

### 🖥️ **Terminal Icons & Names**
- **🤖 Claude Code** - Your primary AI coding assistant
- **🧠 Qwen AI** - Alternative AI for different perspectives
- **💎 Gemini CLI** - Google's AI assistant  
- **📊 CC Usage** - Claude Code usage monitoring (optional)

Perfect for dual-screen setups where you want quick access to all your AI assistants!

## Quick Start

1. **Install YEPA:**
   ```bash
   ./setup-yepa-alias.sh
   ```

2. **Reload your shell:**
   ```bash
   source ~/.bashrc  # or ~/.zshrc
   ```

3. **Use YEPA in any VSCode project:**
   ```bash
   yepa                    # Full setup
   yepa cleverteam         # Claude only
   yepa slowteam           # Qwen + Gemini only
   yepa --usage            # Include usage monitoring
   ```

## Usage Examples

```bash
# Default full setup with all assistants
yepa

# Full setup with usage monitoring  
yepa fullequip --usage

# Claude Code only with built-in usage monitoring
yepa cleverteam

# Qwen and Gemini only (no Claude)
yepa slowteam

# Setup without terminal icons
yepa --no-icons

# Show help
yepa --help

# Monitor Claude Code usage separately  
ccusage
```

## Files Included

- `yepa-enhanced.sh` - Main enhanced script with configurations and icons
- `yepa-advanced.sh` - Previous version (still functional)
- `yepa.sh` - Basic version
- `ccusage` - Claude Code usage monitoring script
- `setup-yepa-alias.sh` - Installation script for global access
- `README.md` - This documentation

## Installation Methods

### Method 1: Local Bin (Recommended)
Installs to `~/bin/yepa` and `~/bin/ccusage`, adds to your PATH:
```bash
./setup-yepa-alias.sh
# Choose option 2
```

### Method 2: Shell Alias
Creates aliases in your `.bashrc` or `.zshrc`:
```bash
./setup-yepa-alias.sh  
# Choose option 1
```

### Method 3: Global Installation
Installs system-wide (requires sudo):
```bash
./setup-yepa-alias.sh
# Choose option 3
```

## Configuration Features

### 🎨 **Visual Features**
- **Custom Icons**: Each terminal has a unique emoji icon
- **Color-coded Output**: Beautiful colored terminal output
- **Terminal Titles**: Proper terminal naming with icons
- **Layout Summaries**: Visual confirmation of your setup

### ⚙️ **Configuration Flags**
- `--usage`: Add Claude Code usage monitoring tab
- `--no-icons`: Disable terminal icons for minimal setup
- `--help`: Show comprehensive help information
- `--version`: Display version information

### 📊 **Usage Monitoring**
The included `ccusage` script provides:
- **Real-time Monitoring**: Live usage statistics
- **Memory Usage**: RAM usage and percentage
- **Session Duration**: How long Claude Code has been running
- **Process Count**: Number of active Claude Code processes
- **Network Activity**: Connection monitoring
- **API Call Estimation**: Approximate API usage

## Usage Monitoring

Start the usage monitor:
```bash
ccusage              # Real-time monitoring
ccusage --monitor    # Real-time monitoring (explicit)
ccusage --snapshot   # Single usage snapshot
ccusage --help       # Show usage monitor help
```

The monitor displays:
```
📊 Claude Code Usage Monitor
=================================

⏰ Time:           14:32:15
🔄 Status:         Active (2 processes)
💾 Memory:         156.2 MB (2.1%)
⏱️  Session:        02:34
🌐 Connections:    3
📡 API Calls:      ~47

💡 Press Ctrl+C to exit
```

## Features

- 🎯 **Smart Detection**: Automatically detects VSCode environment
- 🔧 **Multiple Configurations**: Choose your preferred AI setup
- 🖥️ **Custom Terminal Icons**: Beautiful visual identification
- 📊 **Usage Monitoring**: Track your Claude Code usage
- 🚀 **Fast Execution**: Quick terminal splits with proper timing
- 💡 **User-Friendly**: Clear instructions and progress indicators
- 🔄 **Cross-Shell Support**: Works with bash and zsh
- 🎨 **Colored Output**: Beautiful terminal output with emojis

## Requirements

- VSCode with integrated terminal
- Command-line access to your AI tools:
  - `claude-code` (for Claude Code)
  - `qwen` (for Qwen AI)
  - `gemini` (for Gemini CLI)

## Troubleshooting

### Terminal splits not working?
- Make sure you're running the script from within VSCode's integrated terminal
- Try running `code --version` to verify VSCode CLI is available

### Commands not found?
- Verify your AI tools are installed and in your PATH:
  ```bash
  which claude-code
  which qwen
  which gemini
  ```

### YEPA command not found?
- Make sure you've reloaded your shell: `source ~/.bashrc` or `source ~/.zshrc`
- Check your PATH includes `~/bin`: `echo $PATH`

### ccusage not working?
- Ensure ccusage is executable: `chmod +x ~/bin/ccusage`
- Check if it's in your PATH: `which ccusage`

### Terminal icons not showing?
- Your terminal may not support emojis
- Use `yepa --no-icons` to disable icons
- Consider updating your terminal or using a different one

## Customization

### Modifying Configurations
Edit `yepa-enhanced.sh` to:
- Add new AI assistant configurations
- Change terminal icons and names
- Modify the commands executed
- Adjust timing delays
- Add additional setup steps

### Adding New AI Tools
To add a new AI assistant:
1. Add entry to `TERMINALS` array in `yepa-enhanced.sh`
2. Create setup function (e.g., `setup_newai_terminal()`)
3. Update configuration layouts
4. Test the new setup

### Custom Usage Monitoring
The `ccusage` script can be customized to:
- Monitor additional processes
- Track different metrics
- Change update intervals
- Add API integration for real usage data

## Advanced Usage

### Environment Variables
You can set these environment variables:
```bash
export YEPA_DEFAULT_CONFIG="cleverteam"  # Change default configuration
export YEPA_USE_ICONS="false"           # Disable icons by default
export YEPA_SHOW_USAGE="true"           # Always include usage monitoring
```

### Integration with Other Tools
YEPA works well with:
- **tmux**: Can be used inside tmux sessions
- **screen**: Compatible with GNU screen
- **Zellij**: Works with Zellij terminal multiplexer
- **VSCode Extensions**: Complements other AI coding extensions

## Contributing

Feel free to:
- Add new AI assistant integrations
- Improve terminal layouts
- Enhance usage monitoring
- Add new configuration options
- Submit bug fixes and improvements

---

## Version History

- **v2.0.0**: Added configurations, icons, usage monitoring, enhanced features
- **v1.0.0**: Basic terminal splitting functionality

**Happy coding with your AI assistants! 🤖✨**