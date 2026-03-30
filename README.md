BCGAMING Admin Menu

BCGAMING Admin Menu is a powerful and user-friendly administrative tool for FiveM servers. Designed for server owners and staff, it provides essential admin commands and features in a clean, modern UI.

Features
🚗 Spawn Vehicles – Spawn any vehicle instantly near you.
💀 Revive Players – Bring dead players back to life.
💬 Bring / Goto Players – Teleport players to you or teleport to them.
🔊 Sound Effects – Menu actions include sounds for better feedback.
📊 Staff Activity Tracker – Track admin actions (kick, revive, teleport).
🔐 ACE Permissions Ready – Restrict access to admins using Steam, Discord, or License IDs.
🖥️ Clean NUI UI – Simple, modern interface that’s easy to use.
Installation
Place the folder in your server’s resources/ directory.

Add the following to your server.cfg:

ensure bcgaming_adminmenu
Open config.lua and replace Config.Admins with your Steam/Discord/License IDs.
Restart your server.
Usage
Press F10 to open the admin menu.
Enter the Player ID for actions like kick, revive, or bring.
Type the vehicle model to spawn a vehicle.
Configuration
Config.OpenKey = 'F10' -- Key to open the menu
Config.Admins = { "steam:110000000000000" } -- Add your admin identifiers
Config.Vehicles = { "adder", "zentorno", "police", "firetruk", "ambulance" }
Support

For issues or updates, contact BCGAMING staff or create a GitHub issue in this repository.
or join the discord  https://discord.gg/QZsAFkpcxY