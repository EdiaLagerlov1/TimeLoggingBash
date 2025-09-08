# Time Logger System 🕒

A lightweight Unix/Linux timestamp logging and monitoring solution built with pure Bash scripts. Perfect for system monitoring, debugging, and process coordination.

## 📋 Overview

The Time Logger System consists of two complementary shell scripts:
- **`time_logger.sh`** - Continuous timestamp logging daemon
- **`time_reader.sh`** - Real-time log monitoring utility

## ✨ Features

- ⏰ **Automated Logging**: Writes timestamps every 10 seconds
- 👁️ **Real-time Monitoring**: Displays latest timestamps every 7 seconds
- 🛡️ **Graceful Shutdown**: Clean exit with Ctrl+C (SIGINT handling)
- 🔒 **Safe Concurrent Operations**: Multiple readers supported
- 📁 **Auto File Management**: Creates log files with proper permissions
- 🌐 **Multi-language Support**: Hebrew and English status messages
- ⚡ **Minimal Resources**: <0.1% CPU, <2MB memory per process

## 🚀 Quick Start

### Prerequisites
- Unix/Linux operating system
- Bash shell (version 3.0+)
- Standard utilities: `date`, `tail`, `sed`, `touch`, `chmod`

### Installation
```bash
# Clone the repository
git clone https://github.com/yourusername/TimeLoggingBash.git
cd TimeLoggingBash

# Make scripts executable
chmod +x time_logger.sh time_reader.sh
```

### Basic Usage
```bash
# Start the logger in background
./time_logger.sh &

# Start the reader in foreground
./time_reader.sh

# Stop both with Ctrl+C
# For background logger: kill %1 or fg %1 then Ctrl+C
```

## 📖 Detailed Usage

### Starting the Logger
```bash
./time_logger.sh
```
- Creates `time.log` file automatically
- Writes timestamps every 10 seconds
- Shows status messages in Hebrew
- Runs until stopped with Ctrl+C

### Monitoring with Reader
```bash
./time_reader.sh
```
- Reads latest timestamp every 7 seconds
- Handles missing or empty log files gracefully
- Shows real-time updates
- Runs until stopped with Ctrl+C

### Running Both Scripts
```bash
# Method 1: Background process (recommended)
./time_logger.sh &
./time_reader.sh

# Method 2: Using screen/tmux
screen -S logger ./time_logger.sh
# Press Ctrl+A then D to detach
./time_reader.sh
```

## ⚙️ Configuration

### Customizable Parameters

**In `time_logger.sh`:**
```bash
LOG_FILE="time.log"    # Log file path
INTERVAL=10           # Write interval in seconds
```

**In `time_reader.sh`:**
```bash
LOG_FILE="time.log"    # Log file path (must match logger)
INTERVAL=7            # Read interval in seconds
```

### Example Customization
```bash
# Edit the scripts to change intervals
sed -i 's/INTERVAL=10/INTERVAL=5/' time_logger.sh  # Log every 5 seconds
sed -i 's/INTERVAL=7/INTERVAL=3/' time_reader.sh   # Read every 3 seconds
```

## 📁 File Structure
```
TimeLoggingBash/
├── time_logger.sh     # Main logging daemon
├── time_reader.sh     # Log monitoring utility
├── time.log          # Generated log file (created automatically)
└── README.md         # This file
```

## 🔧 Advanced Usage

### Process Management
```bash
# Check running jobs
jobs

# Bring background job to foreground
fg %1

# Send job to background
bg %1

# Kill specific job
kill %1

# Kill by process name
pkill -f time_logger.sh
```

### Log File Operations
```bash
# View entire log
cat time.log

# View last 10 entries
tail -10 time.log

# Follow log in real-time
tail -f time.log

# Clear log file
> time.log
```

## 🛠️ Troubleshooting

### Common Issues

**Permission Denied:**
```bash
chmod +x time_logger.sh time_reader.sh
```

**Cannot Write to Directory:**
```bash
# Check permissions
ls -la
# Ensure you have write permissions in current directory
```

**Script Not Found:**
```bash
# Use full path or ensure you're in correct directory
./time_logger.sh  # Not just time_logger.sh
```

**Log File Not Created:**
- Ensure write permissions in current directory
- Check disk space availability

## 📊 Performance

- **CPU Usage**: <0.1% during normal operation
- **Memory Usage**: <2MB per process
- **Disk I/O**: ~20 bytes per log entry
- **Scalability**: Supports multiple concurrent readers

## 🔍 Use Cases

- **System Monitoring**: Track server uptime and activity
- **Application Debugging**: Correlate events with timestamps
- **Process Coordination**: Synchronize multiple processes
- **Performance Testing**: Monitor execution timing
- **Log Auditing**: Create timestamp trails

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines
- Follow existing code style and structure
- Test on multiple Unix/Linux distributions
- Ensure backward compatibility
- Add appropriate error handling
- Update documentation for new features

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 🙏 Acknowledgments

- Inspired by Unix philosophy of simple, composable tools
- Thanks to the open source community for bash scripting best practices


**⭐ If this project helped you, please give it a star!**
