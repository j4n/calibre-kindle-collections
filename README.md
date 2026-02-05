# Kindle Collections Plugin for Calibre

**A Calibre plugin to manage your Kindle collections and settings**

This is a community-maintained fork updated for Qt6/PyQt6 compatibility for Calibre 6+, continuing the work originally started by meme and maintained by NiLuJe through October 2020.

**Note:** This is independent continued development without contact to the original authors.

---

## Features

This Calibre plugin allows you to manage your Kindle collections, and on select devices, margins and fonts.

### Main Features

- **Works on Kindle DX, 2, 3, and 4 non-touch devices** - Direct collection management without additional tools
- **Touch device support** - Works in tandem with [Collections Manager](https://www.mobileread.com/forums/showthread.php?t=220578) or [LibrarianSync](https://www.mobileread.com/forums/showthread.php?t=231165) on jailbroken Kindle Touch, PaperWhite, Voyage, Oasis, and Basic devices
- **Automatic collection creation** - Create collections automatically using Calibre Authors, Series, Tags, custom columns, or categories
- **Preview changes** - See what will be modified before saving to your device
- **Customizable collections** - Include or ignore specific collections, add prefixes for sorting, set minimum book counts, and rename collections
- **Import collections** - Import existing collections from your Kindle into a custom column in Calibre
- **GUI editor** - Edit collections on your Kindle with a simple interface without needing to store books in Calibre
- **Modify Kindle settings** - On older devices (Kindle 2/DX/3/4), adjust horizontal margin, justification, and fonts
- **Comprehensive reporting** - View collections sorted by most recent, by title, books per collection, collections per book, and identify duplicate, invalid, or uncollectable books
- **Non-destructive** - The plugin does not modify your Kindle books or Calibre metadata when creating or editing collections

---

## Installation

### From Calibre

1. Open Calibre
2. Go to **Preferences** → **Plugins** → **Get new plugins**
3. Search for "Kindle Collections"
4. Click **Install**
5. Restart Calibre

### Manual Installation

1. Download the latest release from the [Releases](../../releases) page
2. In Calibre, go to **Preferences** → **Plugins** → **Load plugin from file**
3. Select the downloaded `.zip` file
4. Restart Calibre

---

## Usage

### For Kindle 4 and Older Non-Touch Devices

These devices work directly with the plugin - no additional tools required.

1. Connect your Kindle to your computer
2. In Calibre, click the **Kindle Collections** icon in the toolbar
3. Choose one of the following options:
   - **Create/Update Collections** - Automatically generate collections based on Calibre metadata
   - **Edit Collections Manually** - Use the GUI editor to manage collections
   - **Modify Kindle Settings** - Adjust margins, justification, and fonts (Kindle 2/DX/3/4 only)
   - **View Collections Report** - See a detailed report of your collections

### For Touch Devices (Kindle Touch, PaperWhite, Voyage, Oasis, Basic)

**Important:** Touch devices require jailbreaking and installing either Collections Manager or LibrarianSync. The plugin cannot manage collections directly on these devices.

1. Jailbreak your Kindle (see [MobileRead Kindle Developer's Corner](https://www.mobileread.com/forums/forumdisplay.php?f=150))
2. Install [Collections Manager](https://www.mobileread.com/forums/showthread.php?t=220578) or [LibrarianSync](https://www.mobileread.com/forums/showthread.php?t=231165)
3. Use the plugin as described above
4. The third-party tool will sync the collections to your device

**Note:** If you have an older, non-touch device, you can safely ignore all references to Collections Manager and LibrarianSync.

---

## Device Compatibility

| Device | Direct Support | Requires Jailbreak + CM/LS |
|--------|----------------|----------------------------|
| Kindle DX | Yes | No |
| Kindle 2 | Yes | No |
| Kindle 3 (Keyboard) | Yes | No |
| Kindle 4 | Yes | No |
| Kindle Touch | No | Yes |
| Kindle PaperWhite (all) | No | Yes |
| Kindle Voyage | No | Yes |
| Kindle Oasis (all) | No | Yes |
| Kindle Basic (all) | No | Yes |

---

## Configuration

Access plugin configuration through **Preferences** → **Plugins** → **Kindle Collections** → **Customize plugin**.

### Collection Creation Options

- **Use Authors** - Create collections based on book authors
- **Use Series** - Create collections for book series
- **Use Tags** - Create collections from Calibre tags
- **Custom Columns** - Use any custom column as a collection source
- **Minimum Books** - Set minimum number of books required to create a collection
- **Collection Prefix** - Add a prefix to collection names for sorting
- **Ignore Collections** - Specify collections to exclude from automatic creation

---

## Troubleshooting

### Plugin icon not visible in toolbar

1. Go to **Preferences** → **Toolbars & menus**
2. Find "Kindle Collections" in the available actions
3. Add it to your main toolbar

### Collections not syncing to touch device

- Ensure your device is jailbroken
- Verify Collections Manager or LibrarianSync is properly installed
- Check the CM/LS threads on MobileRead for firmware compatibility
- For firmware 5.4.2+, LibrarianSync is recommended over Collections Manager

### Books not appearing in collections

- Try deleting the `kindle_collections_path_cache.calibre` file from the root of your Kindle
- Restart your Kindle after syncing collections
- Verify books are in a supported format (MOBI, AZW, etc.)

---

## Version History

See [CHANGELOG.md](CHANGELOG.md) for detailed version history.

### Latest Release: Version 1.8.0 (2026-02-05)

**Complete PyQt6 migration for Calibre 8.6+ compatibility**

This release provides full Qt6/PyQt6 compatibility, addressing all issues that prevented the plugin from working with Calibre 6 and later versions.

**Key improvements:**
- Fixed all Qt6-related AttributeErrors (Qt.ItemFlags, QTableWidgetItem.UserType, QtGui.QToolButton)
- Complete migration from PyQt4/PyQt5 to PyQt6-only codebase
- Updated all Qt6 enum patterns (CheckState, ItemFlag, ToolButtonPopupMode)
- Removed QVariant handling (Qt6 uses native Python types)
- Properly reorganized imports across QtCore, QtWidgets, and QtGui
- Tested on Calibre 8.6 with Python 3.11

**Previous releases:**
- Version 1.7.29 (2020-10-01) - Final release by NiLuJe with Python 3 support
- Versions 1.7.25-1.7.28 (2020) - Python 3 migration
- Earlier versions (2014-2020) - PyQt5 migration and maintenance by NiLuJe
- Original development by meme

---

## Requirements

- **Calibre**: 6.0 or later (for this Qt6-compatible fork)
- **Python**: 3.8+ (bundled with Calibre)
- **Kindle Device**: Any Kindle with USB connectivity
- **For Touch Devices**: Jailbreak + Collections Manager or LibrarianSync

---

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests.

### Reporting Issues

When reporting issues, please include:
- Calibre version
- Kindle device model
- Operating system
- Complete error message from Calibre's debug output
- Steps to reproduce the problem

### Development

The plugin is written in Python and uses PyQt6 for the GUI. Key files:
- `__init__.py` - Plugin initialization
- `ui.py` - User interface actions
- `kindle_edit_collections.py` - Collection editor
- `utilities.py` - Helper functions and custom widgets
- `customize.py` - Configuration dialog

---

## Credits

- **Original Author**: meme
- **PyQt5 Migration & Maintenance (2014-2020)**: NiLuJe
- **Python 3 Migration**: ArcensLay
- **Qt6 Compatibility (2026)**: Community fork
- **Collections Manager**: ixtab
- **LibrarianSync**: twobob

---

## License

Kindle Collections Plugin, licensed under the GNU General Public License version 3 (http://www.gnu.org/licenses/gpl.html).

---

## Support & Discussion

- **Original Thread**: [MobileRead Forums - Kindle Collections (Update)](https://www.mobileread.com/forums/showthread.php?t=244202) and [original version:](http://www.mobileread.com/forums/showthread.php?t=118635)
- **Issues**: Use the [GitHub Issues](../../issues) page for bug reports and feature requests
- **Collections Manager**: [MobileRead Thread](https://www.mobileread.com/forums/showthread.php?t=220578)
- **LibrarianSync**: [MobileRead Thread](https://www.mobileread.com/forums/showthread.php?t=231165)

---

## Donations

If you find this plugin useful, consider supporting the original developers:
- Original developer meme (PayPal link in original thread)
- NiLuJe for years of maintenance


