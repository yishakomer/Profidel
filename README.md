# Profidel
Amharic ASCII and UNICODE keyboard driver ( Historical Archive )

# ProfidelKey – Professional Fidel Keyboard Driver

> A legacy Amharic keyboard driver for Microsoft Windows, originally developed more than 22 years ago to bring Ethiopic text input to Windows before Unicode became widely supported.

---

## About the Name

**Profidel** is derived from two words:

- **Pro** – Professional
- **Fidel (ፊደል)** – The Amharic word for the Ethiopic characters or alphabet.

Together, **Profidel** represents **Professional Ethiopic Text Input**.

---

# Overview

ProfidelKey is a Windows keyboard driver developed in the early 2000s to enable users to type **Amharic** on Microsoft Windows during a time when the operating system provided little or no practical support for the Ethiopic script.

The driver supports both:

- **ASCII font-based typing** for legacy Windows applications.
- **Unicode Ethiopic typing** for applications that support Unicode.

One of the application's most distinctive features is **Automatic Font Detection**, which intelligently detects the active font in supported applications and automatically switches between **English**, **ASCII Amharic**, and **Unicode Amharic** typing modes.

The application was written in **Borland Delphi (Object Pascal)** using the Win32 API.

Today, more than two decades later, the project is being released as open source to preserve an important piece of Ethiopian software history and to serve as an educational resource for developers interested in legacy Windows programming, keyboard drivers, and multilingual computing.

---

# Historical Background

Amharic is the official working language of Ethiopia and is written using the **Ethiopic (Ge'ez) script**, one of the world's oldest continuously used writing systems.

Unlike alphabetic writing systems such as Latin, the Ethiopic script is an **abugida**, where each consonant changes form to represent different vowel sounds.

The writing system consists of:

- **33 Base Consonants**
- **7 Vowel Orders** for each consonant
- **231 Standard Character Forms** (33 × 7)
- Additional labialized ("wa") character forms
- Ethiopic numerals
- Traditional punctuation and extended Ethiopic letters

Depending on the implementation, complete support for Amharic requires approximately **250–280 characters**.

---

# Why This Project Was Created

When ProfidelKey was originally developed:

- Windows 98 and Windows ME had no practical Amharic support.
- Unicode adoption was still in its early stages.
- Many Windows applications only supported single-byte character sets.
- Most Amharic documents depended on proprietary ASCII fonts.

ProfidelKey was created to bridge this gap by providing a system-wide keyboard driver that allowed users to type Amharic naturally while supporting both legacy ASCII fonts and the emerging Unicode standard.

---

# Features

- System-wide Amharic keyboard driver
- Automatic font detection
- Automatic English ↔ Amharic keyboard switching
- ASCII font support for legacy applications
- Unicode Ethiopic support
- Custom keyboard mappings
- Lightweight native Win32 implementation
- Written entirely in Borland Delphi (Object Pascal)

---

# Supported Operating Systems

- Windows 98
- Windows ME
- Windows XP
- Windows 7

---

# Automatic Font Detection

One of ProfidelKey's most innovative features is its **Automatic Font Detection Engine**.

Instead of requiring users to manually switch keyboard layouts, the driver monitors the currently selected font in supported applications (such as Microsoft Word) and automatically selects the appropriate typing mode.

For example:

```
Times New Roman
        ↓
English Mode

Power Geez
        ↓
ASCII Amharic Mode

Nyala
        ↓
Unicode Amharic Mode
```

This provided a seamless multilingual typing experience years before similar features became common.

---

# ASCII Font Mode

Before Unicode became the universal standard, Amharic text was commonly represented using custom ASCII fonts.

Rather than storing Ethiopic characters directly, applications stored standard ASCII characters while specially designed fonts displayed those bytes as Amharic glyphs.

This approach allowed users to:

- Type Amharic in legacy Windows applications
- Print Amharic documents
- Exchange documents among users with the same fonts installed
- Use Amharic in software that had no Unicode support

---

# Unicode Mode

When Unicode-compatible applications and fonts are detected, ProfidelKey generates proper Unicode Ethiopic characters.

This allows documents to be exchanged without requiring proprietary fonts and provides compatibility with modern software.

---

# Repository Structure

```text
Profidel Application/
│
├── KEY MAPPER CODE/
│   ├── Units/                     Delphi source units
│   ├── (additional source files)
│   └── ...
│
├── Profidel.dat                   Keyboard mapping database
├── ProfidelKey.dpr                Main Delphi project
├── ProfidelKey.dproj              Delphi project
├── ProfidelKey.cfg                Compiler configuration
├── ProfidelKey.res                Application resources
├── Profidel.rsm                   Keyboard mapping/resource data
├── ProfidelKey_icon.ico           Application icon
├── ProfidelProject.groupproj      RAD Studio project group
├── README.md
└── Other Delphi project files
```

> **Note:** The main Delphi project is `ProfidelKey.dpr`. Most of the implementation is located under the `KEY MAPPER CODE` directory, with the Delphi source units organized in the `Units` folder.

---

# Technologies

- Borland Delphi (Object Pascal)
- Win32 API
- Windows Keyboard Hooks
- ASCII font mapping
- Unicode Ethiopic (when supported)

---

# Educational Purpose

This project was written more than **22 years ago** and reflects the techniques used to support complex writing systems before Unicode became the universal standard.

Although modern versions of Windows now provide native Unicode support for the Ethiopic script, the software demonstrates how multilingual input methods were implemented during an important period in the evolution of personal computing.

The source code is being released as open source to:

- Preserve an important part of the history of Amharic computing.
- Serve as an educational resource for Delphi and Win32 developers.
- Demonstrate keyboard driver development techniques.
- Illustrate legacy ASCII font mapping strategies.
- Provide insight into the transition from proprietary encodings to Unicode.

The code has intentionally been preserved in much the same form as it was originally written, allowing future developers to study the design decisions, implementation techniques, and programming practices of that era.

---

# Building

Open either of the following projects using a compatible version of Borland Delphi or Embarcadero RAD Studio:

```
ProfidelProject.groupproj
```

or

```
ProfidelKey.dpr
```

Compile the project using the appropriate Delphi compiler for your environment.

---

# Author's Note

I developed ProfidelKey more than twenty-two years ago, during a time when Amharic computing on Microsoft Windows was still in its infancy. Supporting the Ethiopic script required creative solutions because Windows and many applications had little or no native support for the language.

One of the goals of this project was to make typing Amharic feel as natural as possible. The automatic font detection feature was designed to reduce manual switching between English and Amharic input, allowing the keyboard driver to adapt automatically as users changed fonts within their applications.

Today, Unicode has largely solved many of the challenges that inspired this project. Rather than allowing the code to become lost over time, I have decided to release it as open source.

My hope is that this project will serve as:

- A historical record of early Amharic computing on Windows.
- An educational resource for students and developers learning Delphi and Win32 programming.
- A reference implementation for keyboard drivers and multilingual input methods.
- A source of inspiration for those interested in the history of Ethiopian software development.

If this project helps preserve a small part of that history or inspires someone to learn from it, then sharing it has been worthwhile.

---

# License

This project is released under the license included in this repository.

---

## Acknowledgements

To everyone who contributed to the advancement of Amharic computing and the adoption of the Ethiopic script in the digital world, thank you for helping make technology more accessible to millions of users.

