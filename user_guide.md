# Chameleon Ultra GUI - User Guide

## Overview

The Chameleon Ultra GUI is a cross-platform application for interacting with the **Chameleon Ultra** and **Chameleon Lite** RFID/NFC devices. This powerful tool allows you to read, write, clone, and emulate various types of RFID and NFC tags.

**⚠️ This is a fork of the original ChameleonUltraGUI project.**

The original project is maintained at: https://github.com/GameTec-live/ChameleonUltraGUI

This fork was created to enhance usability, add new features, and improve the user experience for RFID/NFC research and development.

## Device Connection

### Supported Connection Types

- **USB**: Direct connection via USB cable (Windows, macOS, Linux)
- **BLE (Bluetooth Low Energy)**: Wireless connection to mobile devices
- **Native Serial**: For desktop platforms

### How to Connect

1. Launch the application
2. Select your device type (Ultra or Lite)
3. Choose connection method:
   - **USB**: Ensure device is connected via USB cable
   - **BLE**: The app will scan for nearby Chameleon devices
4. Wait for connection - The status indicator will turn green when connected

### Color-Coded Slot Indicators

The slot manager uses meaningful colors to indicate tag types:

| Color | Meaning |
|-------|---------|
| 🟦 Blue | High Frequency (HF) - 13.56 MHz / NFC |
| 🟧 Orange | Low Frequency (LF) - 125 kHz |
| 🟪 Purple | Both HF and LF tags configured |
| ⚪ Grey | Slot disabled/empty |

## Reading RFID/NFC Tags

### Supported Tag Types

The device supports a wide variety of tag types:

#### High Frequency (HF, 13.56 MHz)
- **Mifare Classic**: 1K, 2K, 4K, Mini
- **Mifare Ultralight**: Ultralight, C, 11, 21
- **NTag**: 210, 212, 213, 215, 216
- **HID Prox**
- **IoProx**
- **Pac**
- **Viking**
- **Jablotron**
- **EdgelD**

#### Low Frequency (LF, 125 kHz)
- **EM4100/EM410X**: Standard and Electra versions
- **HID Prox** (various formats)
- **Viking**
- **IoProx**
- **Pac**
- **Jablotron**
- **Idteck**

### How to Read a Tag

1. Navigate to the "Read Card" page
2. Ensure device is connected
3. Select the appropriate frequency:
   - HF (13.56 MHz) for most credit cards, NFC tags
   - LF (125 kHz) for proximity cards, key fobs
4. Place the tag near the device
5. The app will automatically detect and display the tag information
6. View the details: UID, SAK, ATQA, ATSS, and tag type

## Writing/Cloning Tags

### Copying Car Keys and Door Entry Systems

The Chameleon Ultra can copy many types of car keys and door entry systems:

#### Supported Car Key Types

| System Type | Frequency | Tag Type | Example |
|-------------|-----------|----------|---------|
| **EM4100** | 125 kHz | LF | Basic proximity cards |
| **HID Prox** | 125 kHz | LF | HID proximity cards/fobs |
| **Viking** | 125 kHz | LF | Viking corporate access |
| **IoProx** | 125 kHz | LF | IOGUARD/IOProx systems |
| **Mifare Classic** | 13.56 MHz | HF | NFC-enabled car entries |
| **Mifure Ultralight** | 13.56 MHz | HF | Simple NFC clones |

#### Step-by-Step: Copying a Car Key

1. **Read the original tag** (see "Reading RFID/NFC Tags" section)
2. **Go to the "Slot Manager" page**
3. **Select an empty slot** (grey indicator)
4. **Choose "Write Card" from the main menu**
5. **Select the tag type** you just read
6. **Place the original tag near the device**
7. **Press "Read" to capture the tag data**
8. **Place a blank/empty tag near the device**
9. **Press "Write" to clone the tag**
10. **Test the cloned tag with the lock system**

### Writing to Specific Tag Types

#### Mifare Classic (HF)
1. Select slot and enable HF mode
2. Choose "Mifare Classic" as tag type
3. Read blocks or write data to specific blocks
4. Set security keys if needed

#### EM4100/EM410X (LF)
1. Select slot and enable LF mode
2. Choose "EM410X" as tag type
3. Write the UID and configure settings
4. Can write to T55xx compatible tags

#### HID Prox (LF)
1. Select slot and enable LF mode
2. Choose "HID Prox" as tag type
3. Configure facility code, device ID, etc.
4. Write the complete HID format

## Advanced Features

### Slot Management

The device has **8 configurable slots**, each capable of emulating different tag types:

- **Slot 1-8**: Independent configuration
- **Each slot can have**:
  - HF tag type configuration
  - LF tag type configuration
  - Enable/disable status
  - Custom tag names
  - Default data settings

### Emulator Modes

#### Reader Mode
- Device reads tags placed near it
- Useful for identifying unknown tags

#### Emulator Mode
- Device emulates a specific tag type
- The "field" is active and other devices can read the emulated tag
- Toggle via the "Reader/Emulator" button on home screen

### Slot Settings

Each slot has configurable settings:
- **Tag frequency**: HF (13.56 MHz) or LF (125 kHz)
- **Tag type**: Mifare Classic, EM4100, HID Prox, etc.
- **Anti-collision**: Enable/disable anti-collision
- **Write mode**: Normal, denied, deceive, or shadow mode
- **Tag name**: Custom name for easy identification

### Detection Modes

- **Mifare Classic detection**: Detect and analyze Mifare Classic tags
- **Darkside vulnerability**: Check if tags are vulnerable to darkside attacks
- **PRNG distance**: Measure PRNG distance for cryptanalysis
- **Field generator**: Generate NFC field for testing

## Device Settings

### Battery & Power

- **Battery level**: Shown on home screen (color-coded bars)
- **Low battery warning**: Alerts when battery is critically low
- **Auto-sleep**: Device goes to sleep after period of inactivity
- **Sleep timeout**: Configure how long before auto-sleep

### Button Configuration

Configure what the device buttons do:
- **Button A**: Disable, cycle forward, cycle backward, clone UID, charge status, NFC field generator
- **Button B**: Same options as Button A

### LED Animation

- Choose from: Full, Minimal, None, or Symmetric animations
- Control the device LED behavior

### BLE Connection Key

- Set/clear BLE pairing key
- Manage bonded devices
- Clear all bonded devices

## Sync & Backup

### Sync Service

The application can sync settings, saved cards, dictionaries, and plugins between devices:

- **End-to-end encrypted**: All sync data is encrypted
- **Public or self-hosted server**: Use the default server or host your own
- **Sync items**: Settings, saved cards, dictionaries, plugins

### Backup Saved Cards

- All read/written cards are saved locally
- Export/import card collections
- Organize cards into folders
- Search and filter cards

## Firmware Updates

### DFU Mode

The device supports Device Firmware Update (DFU):

1. **Enter DFU mode**: Settings → Enter DFU Mode
2. **Connect via USB**: Use the built-in DFU utility
3. **Flash new firmware**: Download latest firmware from releases
4. **Verify**: Check firmware version after update

### When to Update

- New tag types added
- Bug fixes
- Performance improvements
- New features

## Troubleshooting

### Common Issues

| Issue | Solution |
|-------|----------|
| **Device not connecting** | - Check USB cable/BLE connection<br>- Restart device and app<br>- Ensure correct device mode (Ultra/Lite) |
| **Tag not reading** | - Verify correct frequency (HF/LF)<br>- Check tag compatibility<br>- Ensure tag is within range |
| **Write fails** | - Ensure tag is writable<br>- Check if tag already has data<br>- Verify correct key settings |
| **Connection drops** | - BLE: Move device closer<br>- USB: Try different port<br>- Restart both devices |

### Permission Requirements

- **Android**: Location permission for BLE scanning
- **iOS**: Permission for Bluetooth access
- **Linux**: User must be in `dialout` or `uucp` group
- **macOS**: May need to grant permission in System Preferences

## Safety and Legal

### Important Notes

1. **Use responsibly**: Only read/write tags you own or have permission to access
2. **Respect privacy**: Do not clone tags without authorization
3. **Legal compliance**: Check local laws regarding RFID/NFC cloning
4. **Device limitations**: Some modern secure tags cannot be cloned

### Warranty

- Modifying firmware may void device warranty
- Always backup current settings before making major changes
- Use at your own risk for security research purposes

## Getting Help

- **Documentation**: This guide and inline help texts
- **Issues**: Report bugs at the GitHub repository
- **Community**: Join the discussion forum
- **Support**: Contact via the project's support channels

## Quick Reference Cheat Sheet

| Action | Page/Location |
|--------|--------------|
| **Read tag** | Read Card page |
| **Write/clone tag** | Write Card page + Slot Manager |
| **Manage slots** | Slot Manager page |
| **Change settings** | Settings page |
| **View battery** | Home page |
| **Sync data** | Sync page |
| **DFU firmware** | Settings → DFU Mode |
| **Reader/Emulator toggle** | Home page bottom right |

## Acknowledgments

- Original ChameleonUltraGUI project: https://github.com/GameTec-live/ChameleonUltraGUI
- Chameleon Ultra/Lite hardware developers
- RFID/NFC community for tag type information
- All contributors and testers