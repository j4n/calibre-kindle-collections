# Changelog

All notable changes to this project will be documented in this file.

## [1.8.0] - 2026-02-05

### Complete PyQt6 Migration for Calibre 8.6+ Compatibility

This release provides full Qt6/PyQt6 compatibility, addressing all issues that prevented the plugin from working with Calibre 6 and later versions.

#### Errors Fixed
- `AttributeError: type object 'Qt' has no attribute 'ItemFlags'`
- `AttributeError: type object 'QTableWidgetItem' has no attribute 'UserType'`
- `AttributeError: module 'PyQt6.QtGui' has no attribute 'QToolButton'`

#### Changes
- **Complete PyQt6 migration**: Removed all PyQt4/PyQt5 compatibility code and migrated to PyQt6-only imports
- **Qt6 enum updates**: Migrated to Qt6 nested enum patterns
  - `Qt.Checked` / `Qt.Unchecked` → `Qt.CheckState.Checked` / `Qt.CheckState.Unchecked`
  - `Qt.ItemFlags(flags)` → `Qt.ItemFlag.ItemIsSelectable | Qt.ItemFlag.ItemIsEnabled`
  - `QToolButton.InstantPopup` → `QToolButton.ToolButtonPopupMode.InstantPopup`
  - `QTableWidgetItem.UserType` → hardcoded constant `1000` (Qt6 value)
- **Module reorganization**: Properly split imports across QtCore, QtWidgets, and QtGui
  - Moved `QToolButton` and all widgets from QtGui to QtWidgets
  - Moved `QIcon`, `QPixmap` to QtGui
  - Moved core types to QtCore
- **QVariant removal**: Removed all QVariant handling code (Qt6 uses native Python types)
- **Version requirement**: Bumped minimum Calibre version to 8.6.0 (Qt6 required)

#### Compatibility
- Tested on Calibre 8.6 with Python 3.11
- Maintains full backward compatibility with Kindle 4 and other non-touch devices
- All features working including "Edit Collections manually"

---

## [1.7.29] - 2020-10-01

### Changed
- Final release by NiLuJe
- Python 3 compatibility fixes
- Fixed JSON data handling issues
- Fixed Topaz format support
- Minimum Calibre version: 3.42.0

---

## [1.7.28] - 2020-09

### Fixed
- Additional Python 3 fixes
- Fixed Kindlet handling
- Fixed bogus data embedding in JSON file

### Changed
- Users may need to manually delete `kindle_collections_path_cache.calibre` file to fix cached data issues

---

## [1.7.27] - 2020-06

### Added
- Python 3 support for Calibre 5

### Removed
- Python 2 compatibility (use version 1.7.26 for Calibre 4 with Python 2)

### Changed
- Debug logging improvements

---

## [1.7.26] - 2020-06-07

### Fixed
- Compatibility issue from 1.7.25
- Removed stray dependency on `future` package (replaced with `six`)

---

## [1.7.25] - 2020-06-07

### Added
- Initial Python 3 support (thanks to @ArcensLay)
- Minimum Calibre version now 3.42.0

### Changed
- Various compatibility shenanigans to support both Python 2 and 3

### Known Issues
- Mainly tested on Linux with Calibre 4.18 and 4.99.5
- May have issues on Windows or custom Python 3 Calibre builds

---

## Earlier Versions (2014-2020)

### Maintenance by NiLuJe
- PyQt5 migration (2014)
- Ongoing bug fixes and maintenance
- Support for newer Kindle devices with Collections Manager/LibrarianSync

### Original Development by meme
- Initial plugin creation
- Core functionality for Kindle 2/3/4/DX devices
- Collection management features

---

## Summary of Changes in This Fork

This fork addresses a critical gap in the plugin's lifecycle. After NiLuJe's final release in October 2020 (version 1.7.29), the plugin became incompatible with Calibre 6 when it migrated to Qt6/PyQt6. For over four years, users encountered crashes and errors when trying to use the "Edit Collections manually" feature and other GUI components.

The Qt6 migration introduced breaking changes to PyQt's API that affected multiple aspects of the plugin. Qt6 restructured its enum system, requiring all enum values to be accessed through nested classes rather than directly from the Qt namespace. Item flags changed from `Qt.ItemFlags(flags)` to direct flag combinations using `Qt.ItemFlag.FlagName`. Check states moved from `Qt.Checked` to `Qt.CheckState.Checked`. The QTableWidgetItem type system was reorganized, moving `UserType` into a nested enum structure. Additionally, Qt6 reorganized its module structure, moving widget classes like `QToolButton` from `QtGui` to `QtWidgets`, and eliminated QVariant in favor of native Python types.

While a community member (dmeyer0) posted an unofficial patch in January 2021 addressing some of these issues, it was never integrated into the official plugin, and some users reported it didn't fully resolve their problems. This fork implements comprehensive Qt6 compatibility fixes by completely removing PyQt4/PyQt5 compatibility code and migrating to PyQt6-only imports with proper module organization. All Qt6 enum patterns have been updated throughout the codebase, and QVariant handling has been removed in favor of native Python types.

The plugin has been tested on Calibre 8.6 with Python 3.11 and now works seamlessly with modern Calibre versions while maintaining full support for older Kindle devices like the Kindle 4, which can manage collections directly without requiring jailbreaking or third-party tools.
