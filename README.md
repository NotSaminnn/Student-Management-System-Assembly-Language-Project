# 📚 Student Management System (SLMS)

> A comprehensive Student Management System implemented in x86 Assembly Language for DOS environments.

[![Assembly](https://img.shields.io/badge/Language-Assembly-red.svg)](https://en.wikipedia.org/wiki/Assembly_language)
[![DOS](https://img.shields.io/badge/Platform-DOS-blue.svg)](https://en.wikipedia.org/wiki/DOS)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

A menu-driven console application that provides a complete solution for managing student information, academic records, and financial transactions. Built using x86 Assembly Language with the small memory model.

## 📋 Table of Contents

- [Features](#-features)
- [Screenshots](#-screenshots)
- [Prerequisites](#-prerequisites)
- [Installation](#-installation)
- [Usage](#-usage)
- [Project Structure](#-project-structure)
- [Technical Details](#-technical-details)
- [Contributing](#-contributing)
- [License](#-license)

## ✨ Features

### 🎓 Student Account Management
- ✅ Create new student accounts with name and ID
- ✅ Modify existing account details
- ✅ Reset/delete student accounts
- ✅ ID-based authentication for secure access

### 📊 Student Information Display
- ✅ View complete student profile
- ✅ Display student name and ID
- ✅ Show course grades
- ✅ Display added courses with names and codes
- ✅ View total fees paid
- ✅ Display current CGPA

### 💰 Fee Management
- ✅ Pay semester fees with predefined amounts:
  - 1st Semester: **PHP 10,000**
  - 2nd Semester: **PHP 20,000**
  - 3rd Semester: **PHP 30,000**
  - 4th Semester: **PHP 40,000**
- ✅ Track cumulative fee payments
- ✅ View total fees paid in account details

### 📝 Grade Management
- ✅ Enter and update grades for 4 predefined courses:
  - `EMB10`
  - `BNG101`
  - `HUM101`
  - `ENG103`
- ✅ Grade input range: 1-4 (GPA scale)
- ✅ Automatic CGPA calculation after grade entry

### 🧮 CGPA Calculation
- ✅ Automatic calculation based on entered grades
- ✅ Average of all 4 course grades
- ✅ Display current CGPA
- ✅ Handles cases where no grades are entered

### 📚 Course Management
- ✅ Add up to 5 custom courses
- ✅ Store course name (max 30 characters)
- ✅ Store course code (max 10 characters)
- ✅ View all added courses in student details
- ✅ Numbered course list display

## 📸 Screenshots

> **Note:** Screenshots will be added here. If you have screenshots of the application running, please add them to a `screenshots/` directory and link them here.

## 🔧 Prerequisites

Before you begin, ensure you have the following installed:

- **MASM** (Microsoft Macro Assembler) or compatible x86 assembler
- **DOS** or DOS-compatible environment
- **DOSBox** (recommended for modern systems)
- **Linker** (usually comes with MASM)

### Installing DOSBox (for Windows/Mac/Linux)

**Windows:**
```bash
# Download from: https://www.dosbox.com/download.php?main=1
# Or use chocolatey
choco install dosbox
```

**macOS:**
```bash
brew install dosbox
```

**Linux:**
```bash
sudo apt-get install dosbox  # Debian/Ubuntu
sudo yum install dosbox      # Fedora/RHEL
```

## 🚀 Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/Student-Management-System-Assembly-Language-Project.git
   cd Student-Management-System-Assembly-Language-Project
   ```

2. **Set up DOSBox**
   - Mount your project directory in DOSBox
   - Example: `mount c: C:\path\to\project`

3. **Assemble the source file**
   ```bash
   masm 341....asm;
   ```

4. **Link the object file**
   ```bash
   link 341....obj;
   ```

5. **Run the executable**
   ```bash
   341....exe
   ```

## 💻 Usage

### Main Menu Options

The system displays a main menu with the following options:

| Option | Description | Requires ID |
|--------|-------------|-------------|
| `1` | Create Student Account | ❌ |
| `2` | Print Student Details | ✅ |
| `3` | Pay Semester Fees | ✅ |
| `4` | Reset Account | ✅ |
| `5` | Modify Account Details | ✅ |
| `6` | Manage Grades | ✅ |
| `7` | Calculate CGPA | ✅ |
| `8` | Add Course | ✅ |
| `0` | Exit Program | ❌ |

### Quick Start Guide

#### 1. Create a Student Account
```
1. Select option 1 from main menu
2. Enter student name (press Enter when done)
3. Enter student ID (press Enter when done)
4. Account created successfully!
```

#### 2. Add Grades
```
1. Select option 6
2. Enter Student ID (characters masked with '*')
3. Enter GPA (1-4) for each course when prompted:
   - EMB10: [1-4]
   - BNG101: [1-4]
   - HUM101: [1-4]
   - ENG103: [1-4]
4. CGPA is automatically calculated and displayed
```

#### 3. Pay Fees
```
1. Select option 3
2. Enter Student ID for verification
3. Choose semester:
   - 1: PHP 10,000 (1st Semester)
   - 2: PHP 20,000 (2nd Semester)
   - 3: PHP 30,000 (3rd Semester)
   - 4: PHP 40,000 (4th Semester)
4. Fee is added to total
```

#### 4. View Student Details
```
1. Select option 2
2. Enter Student ID for verification
3. View complete information:
   - Student name and ID
   - Course grades
   - Added courses list
   - Current CGPA
   - Total fees paid
```

### Security Features

- 🔒 **ID Verification:** Most operations require entering the Student ID
- 🔐 **Masked Input:** ID input is masked with `*` characters for security
- ✅ **Account Validation:** System checks if account exists before allowing operations

## 📁 Project Structure

```
Student-Management-System-Assembly-Language-Project/
│
├── 341....asm          # Main source file
├── README.md           # Project documentation
└── ;Project Title Student Management S.txt  # Project notes
```

### Code Structure

#### Data Section
- **Display Messages:** ASCII art headers for menu options
- **Student Data:** Name, ID, fee tracking
- **Grade Storage:** Individual course grades
- **Course Management:** Arrays for course names and codes
- **Calculation Variables:** CGPA computation helpers

#### Procedures

**Utility Procedures:**
- `clearScreen` - Clears the display
- `newLine` - Prints a newline character
- `printString` - Macro for string output
- `printNumber` - Converts and displays numeric values
- `checkAccountCreated` - Validates account existence
- `getPinInput` - Secure ID input with masking

**Main Procedures:**
- `DisplayMenu` - Shows the main menu
- `GetInputMenuSystem` - Gets user menu selection
- `op1` - Create student account
- `op2` - Print student details
- `op3` - Pay semester fees
- `op5` - Reset account
- `op6` - Modify account details
- `op7` - Manage grades
- `op8` - Calculate CGPA
- `op9` - Add course

## 🔬 Technical Details

| Specification | Details |
|---------------|---------|
| **Language** | x86 Assembly Language |
| **Memory Model** | Small model (64KB for code and data) |
| **Stack Size** | 100h (256 bytes) |
| **Data Storage** | In-memory (volatile) |
| **Input Method** | Character-by-character via DOS interrupt 21h |
| **Output Method** | String and character output via DOS interrupt 21h |
| **Max Courses** | 5 custom courses |
| **Grade Range** | 1-4 (GPA scale) |
| **Course Name Limit** | 30 characters |
| **Course Code Limit** | 10 characters |

### Known Limitations

- ⚠️ Data is stored in memory only (not persistent)
- ⚠️ Maximum 5 custom courses can be added
- ⚠️ Grade input limited to single digits (1-4)
- ⚠️ Student name and ID have fixed buffer sizes
- ⚠️ No file I/O for data persistence

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Development Guidelines

- Follow existing code style and conventions
- Add comments for complex assembly operations
- Test thoroughly in DOSBox before submitting
- Update documentation for new features

## 📝 License

This project is provided as-is for educational purposes.

**Note:** This project was modified from a Bank Management System template.

## 🙏 Acknowledgments

- Original Bank Management System template
- DOSBox community for maintaining DOS emulation
- Assembly language community for resources and support

---

<div align="center">

**⭐ If you find this project helpful, please consider giving it a star! ⭐**

Made with ❤️ using x86 Assembly Language

</div>
