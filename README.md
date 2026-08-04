# Gitsave

A simple cross-agent PowerShell utility for automating your Git saves.

## What is this?
When you're working with multiple AI coding agents like Antigravity, Claude Code, OpenCode, or Cursor, you often need to save your session. **Gitsave** lets you type `gitsave` in any PowerShell terminal to instantly stage, commit, and push your changes to GitHub, including hidden files like `context.md` that AI agents use to keep track of their context.

## Features
- **Auto-initialize**: If you run it in a directory without a Git repository, it will ask if you want to create one and prompt for a remote URL.
- **Auto-commit**: It stages all files (including agent-specific contexts) and creates a commit with an automatic timestamp message.
- **Auto-push**: Pushes the changes automatically to your current branch. If no remote exists, it asks if you'd like to link one.
- **Customizable Messages**: Run `gitsave -Message "My custom commit message"` to override the automatic message.

## Installation

To make `gitsave` available in all your PowerShell sessions globally:

1. Copy the `gitsave.ps1` script to a permanent location (e.g., `C:\Scripts\gitsave.ps1`).
2. Open your PowerShell profile in a text editor. You can do this by running:
   ```powershell
   notepad $PROFILE
   ```
   *(If the file doesn't exist, PowerShell might ask if you want to create it. Click Yes.)*
3. Add the following line to the end of the profile file (adjust the path if you saved it elsewhere):
   ```powershell
   Set-Alias gitsave C:\Scripts\gitsave.ps1
   ```
   *Alternative: You can wrap it in a function if you prefer:*
   ```powershell
   function gitsave {
       & "C:\Scripts\gitsave.ps1" $args
   }
   ```
4. Save the file and restart your terminal.

## Usage

Simply run:
```powershell
gitsave
```

Or with a specific message:
```powershell
gitsave -Message "Refactored the database schema"
```

## Contributing
Feel free to fork this project and submit pull requests!

## License
Open Source - MIT License.
