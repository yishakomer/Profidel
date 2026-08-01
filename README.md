# Profidel
Amharic ASCII and UNICODE keyboard driver ( Historical Archive )
# ProfidelKey - Amharic Keyboard Driver for Windows

> A legacy Amharic keyboard driver for Microsoft Windows that brought Ethiopic text input to Windows before native Unicode support became widely available.

## Overview

**ProfidelKey** is a Windows keyboard driver developed to enable users to type **Amharic** on legacy versions of Microsoft Windows. At the time this software was created, Windows had limited or no built-in support for the Ethiopic (Ge'ez) script, and most applications relied on custom ASCII fonts instead of Unicode.

The project provides both **ASCII font-based typing** for legacy applications and **Unicode Ethiopic typing** for applications that support Unicode.

One of its most notable features is **Automatic Font Detection**, which intelligently detects the active font in supported applications and automatically switches between English, ASCII Amharic, and Unicode Amharic input modes without requiring manual intervention.

The application is written entirely in **Borland Delphi (Object Pascal)**.

---

## Historical Background

Amharic is the official working language of Ethiopia and is written using the **Ethiopic (Ge'ez) script**, one of the oldest continuously used writing systems in the world.

Unlike alphabetic writing systems, Ethiopic is an **abugida**, where consonants are modified to represent different vowel sounds.

The writing system includes:

- **33 Base Consonants**
- **7 Vowel Orders** for each consonant
- **231 Standard Character Forms** (33 × 7)
- Additional labialized ("wa") forms
- Ethiopic numerals
- Punctuation and extended Ethiopic letters

Depending on the implementation, complete Amharic support typically requires approximately **250–280 distinct characters**.

---

## Why This Project Was Created

When this software was originally developed:

- Windows 98 and Windows ME had virtually no practical Amharic support.
- Unicode adoption was still in its early stages.
- Most Windows applications only supported single-byte character sets.
- Amharic documents depended on proprietary ASCII fonts.

ProfidelKey was designed to bridge that gap by allowing users to type Amharic naturally across Windows applications while supporting both legacy ASCII fonts and emerging Unicode applications.

---

## Features

- ✅ System-wide Amharic keyboard driver
- ✅ Automatic font detection and keyboard mode switching
- ✅ Supports both ASCII and Unicode typing
- ✅ English ↔ Amharic automatic switching
- ✅ Custom keyboard mappings
- ✅ Lightweight native Win32 implementation
- ✅ Written entirely in Borland Delphi (Object Pascal)

---

## Supported Operating Systems

- Windows 98
- Windows ME
- Windows XP
- Windows 7

---

## Automatic Font Detection

One of ProfidelKey's unique features is its **Automatic Font Detection Engine**.

Instead of requiring users to manually switch between English and Amharic keyboard layouts, the driver monitors the font selected in the active application.

For example:

```
Times New Roman
        ↓
English Keyboard

Power Geez
        ↓
ASCII Amharic

Visual Geez Unicode
        ↓
Unicode Amharic

Nyala
        ↓
Unicode Amharic
```

When the font changes (for example in Microsoft Word), ProfidelKey automatically detects the new font and switches the keyboard mapping accordingly.

This provided a seamless multilingual typing experience years before similar features became common.

---

## ASCII Font Mode

Before Unicode became the universal standard, Amharic text was commonly displayed using custom fonts.

Instead of storing Ethiopic characters directly, applications stored ordinary ASCII characters while specially designed fonts displayed those bytes as Amharic glyphs.

Example:

```
Keyboard Input
        ↓
ASCII Character
        ↓
Custom Amharic Font
        ↓
Displayed Ethiopic Character
```

This allowed users to:

- Create Amharic documents
- Print Amharic text
- Exchange documents among users with the same fonts installed
- Use Amharic in applications that had no Unicode support

---

## Unicode Mode

For Unicode-aware applications, ProfidelKey generates proper Unicode Ethiopic characters, making documents portable without requiring custom fonts.

Unicode mode is automatically selected when a supported Unicode font is detected.

---

## Project Structure

```
KEY MAPPER CODE/
│
├── Profidel.dat                  Keyboard mapping database
├── ProfidelKey.dll               Keyboard driver DLL
├── ProfidelKey.dpr               Main Delphi project
├── ProfidelKey.dproj             Delphi project
├── ProfidelKey.cfg               Compiler configuration
├── ProfidelKey.res               Compiled resources
├── Profidel.rsm                  Mapping/resource data
├── ProfidelKey_icon.ico          Application icon
├── ProfidelProject.groupproj     RAD Studio project group
└── Other Delphi project files
```

---

## Architecture

The project consists of several logical components:

### Keyboard Engine

Processes keyboard input and converts keystrokes into Amharic characters.

### Font Detection Engine

Detects the currently selected font in the active Windows application.

### Mode Manager

Automatically switches between:

- English
- ASCII Amharic
- Unicode Amharic

### Mapping Database

Stores keyboard layouts, character mappings, and conversion rules.

### Driver DLL

Provides system-wide keyboard functionality across supported Windows applications.

---

## Technologies

- Borland Delphi (Object Pascal)
- Win32 API
- Windows Keyboard Hooks
- Custom ASCII Font Mapping
- Unicode (Ethiopic Block)

---

## Legacy Significance

ProfidelKey represents an important period in the history of Amharic computing.

Before widespread Unicode adoption, software like ProfidelKey made it possible for Ethiopian users to create, edit, and print Amharic documents on Microsoft Windows systems that otherwise had no practical support for the language.

Its automatic font detection and seamless switching between English, ASCII Amharic, and Unicode modes were innovative features for their time.

Today, the project serves as both a historical archive and a reference implementation of legacy multilingual input methods on Windows.

---

## Building

Open the Delphi project:

```
ProfidelKey.dpr
```

or the project group:

```
ProfidelProject.groupproj
```

using a compatible version of Borland Delphi / Embarcadero RAD Studio.

Compile the project to generate the keyboard driver DLL.

---

## License

This project is released under the license included in this repository.

---

## Author

Developed to advance Amharic computing on Microsoft Windows during the early years of Ethiopic language support.

If you use this project for research, preservation, or educational purposes, contributions and historical documentation are welcome.
