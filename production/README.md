# Production Management

This directory contains production-related files for project management.

## Structure

```
production/
├── session-state/
│   ├── active.md          # Current session state (update regularly)
│   └── checkpoints/       # Progress checkpoints
├── session-logs/          # Session history
└── releases/              # Release notes (optional)
```

## Usage

- **`active.md`**: Update this file as you work to track progress
- **`/checkpoint`**: Create a timestamped checkpoint
- **`/resume`**: Load previous checkpoint to continue work