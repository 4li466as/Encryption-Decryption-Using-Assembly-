<div align="center">
  <h1>🕵️‍♂️ Cyber-Locker 4.0: Intelligence-Grade File Encryption</h1>
  <p>A high-performance, in-place file encryption utility written purely in x86 Assembly (MASM) for educational and tactical intelligence scenarios.</p>

  [![Language: Assembly](https://img.shields.io/badge/Language-x86_Assembly-red.svg)]()
  [![Platform: Windows](https://img.shields.io/badge/Platform-Windows-blue.svg)]()
  [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
</div>

---

> [!CAUTION]
> **Tactical Disclaimer**
> This tool is strictly developed for **educational purposes, cryptography research, and simulated intelligence (spy) missions**. It utilizes an XOR cipher for in-place file encryption. Do not use this tool for illegal activities or actual malicious deployment.

## 📖 Table of Contents
- [About the Project](#about-the-project)
- [Core Architecture](#core-architecture)
- [Key Features](#key-features)
- [How to Build](#how-to-build)
- [Usage Guide](#usage-guide)
- [License](#license)

## 🏢 About the Project

**Cyber-Locker 4.0** is an incredibly fast, lightweight file encrypter built directly on top of the Windows API via the Irvine32 Assembly Library. It is designed to be used in low-level environments where secure communication is paramount. 

Whether you are an intelligence operative attempting to obfuscate a payload in the field, or a computer science student learning how assembly language interacts with the file system, Cyber-Locker provides a flawless, unbloated solution to encrypt or decrypt messages in-place.

## 🏗️ Core Architecture

This project is written in **x86 Assembly language** (Microsoft Macro Assembler - MASM). 
The architecture relies on the following mechanisms:
- **In-Place File Modification**: The target file is read entirely into an allocated memory buffer (up to 50KB), encrypted in RAM, and then written back out to the exact same file handle, securely truncating the original plaintext.
- **Symmetric Key Cryptography**: A multi-byte bitwise XOR cipher loop (`05Ah, 01Eh, 0C3h, 0FFh`) is utilized. This ensures that the exact same algorithm handles both encryption and decryption.
- **Admin Authentication Gate**: The program acts as a secure locker, verifying the operative's password (`secure123`) via `repe cmpsb` string comparison before releasing the encryption suite.

## ✨ Key Features

- **Blazing Fast**: Directly uses CPU registers and optimized loops for lightning-speed encryption.
- **Zero-Trace Footprint**: Does not spawn temporary files on the disk, making forensic recovery of plaintext extremely difficult.
- **Symmetric Cipher**: You don't need a separate script to decrypt. Run the exact same tool over the file again to decode the message.

## 🛠️ How to Build

To compile this tool, you must have [MASM](https://docs.microsoft.com/en-us/cpp/assembler/masm/masm-for-x64-ml64-exe) and the **Irvine32 Library** installed on your Windows machine.

1. Ensure the Irvine32 library is located at `C:\Users\4li46\Downloads\Irvine32-master\Irvine32-master`.
2. Run the provided build script:
   ```cmd
   build.bat
   ```
3. This will assemble `cyber_locker.asm` into `cyber_locker.exe`.

## 🚀 Usage Guide

1. Run `cyber_locker.exe`.
2. Authenticate using the intelligence password: `secure123`.
3. The Menu will appear:
   ```text
   === CYBER-LOCKER v4.0 (IN-PLACE MODE) ===
   1. Encrypt File (Overwrite)
   2. Decrypt File (Overwrite)
   3. Exit
   ```
4. Enter the name of the intelligence dossier (e.g., `target.txt`).
5. The file will be encrypted/decrypted instantly!

## 📝 License

Distributed under the MIT License. See `LICENSE` for more information.
