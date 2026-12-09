<div align="center">https://chatgpt.com/share/6b196b1f-9398-83e8-8c90-cd9728346295

### 🤖 ASP.NET Practical Guide — Created by Mani

[![Open ChatGPT Guide](https://img.shields.io/badge/ChatGPT-Open%20Practical%20Guide-10A37F?style=for-the-badge&logo=openai&logoColor=white)](https://chatgpt.com/share/6b196b1f-9398-83e8-8c90-cd9728346295)

[**Open ChatGPT for easier learning and step-by-step code explanations**](https://chatgpt.com/c/6b196119-11cc-83ee-89fe-f5fc04ab9bfc)

![ASP.NET Practical Lab created by Mani](assets/readme/hero.svg)

**💀 ASP.NET Practical Lab created by Manii🎖️ — by mani-art007**

Nine neatly indented experiments, colorful interfaces and separate ASPX / C# source files.

[**Browse source code**](ASP.NET-Practicals) · [**Dashboard source**](ASP.NET-Practicals/index.html) · [**Run instructions**](#-run-in-visual-studio-2019-windows)

</div>

## 🎨 Practical program gallery

| | | |
| :---: | :---: | :---: |
| [![Program 01: WEB APPLICATIONS](assets/readme/program-01.svg)](ASP.NET-Practicals/01-Web-Applications)<br/>[ASPX](ASP.NET-Practicals/01-Web-Applications/Default.aspx) · [C#](ASP.NET-Practicals/01-Web-Applications/Default.aspx.cs) | [![Program 02: HTML CONTROLS](assets/readme/program-02.svg)](ASP.NET-Practicals/02-HTML-Controls)<br/>[ASPX](ASP.NET-Practicals/02-HTML-Controls/Default.aspx) · [C#](ASP.NET-Practicals/02-HTML-Controls/Default.aspx.cs) | [![Program 03: SERVER CONTROLS](assets/readme/program-03.svg)](ASP.NET-Practicals/03-Server-Controls)<br/>[ASPX](ASP.NET-Practicals/03-Server-Controls/Default.aspx) · [C#](ASP.NET-Practicals/03-Server-Controls/Default.aspx.cs) |
| [![Program 04: WEB CONTROLS](assets/readme/program-04.svg)](ASP.NET-Practicals/04-Web-Controls)<br/>[ASPX](ASP.NET-Practicals/04-Web-Controls/Default.aspx) · [C#](ASP.NET-Practicals/04-Web-Controls/Default.aspx.cs) | [![Program 05: LIST CONTROLS](assets/readme/program-05.svg)](ASP.NET-Practicals/05-List-Controls)<br/>[ASPX](ASP.NET-Practicals/05-List-Controls/Default.aspx) · [C#](ASP.NET-Practicals/05-List-Controls/Default.aspx.cs) | [![Program 06: VALIDATION](assets/readme/program-06.svg)](ASP.NET-Practicals/06-Rich-Validation-Controls)<br/>[ASPX](ASP.NET-Practicals/06-Rich-Validation-Controls/Default.aspx) · [C#](ASP.NET-Practicals/06-Rich-Validation-Controls/Default.aspx.cs) |
| [![Program 07: DATA CONTROLS](assets/readme/program-07.svg)](ASP.NET-Practicals/07-Data-Controls)<br/>[ASPX](ASP.NET-Practicals/07-Data-Controls/Default.aspx) · [C#](ASP.NET-Practicals/07-Data-Controls/Default.aspx.cs) | [![Program 11: XML CLASSES](assets/readme/program-11.svg)](ASP.NET-Practicals/11-XML-Classes)<br/>[ASPX](ASP.NET-Practicals/11-XML-Classes/Default.aspx) · [C#](ASP.NET-Practicals/11-XML-Classes/Default.aspx.cs) | [![Program 12: ONLINE EXAM](assets/readme/program-12.svg)](ASP.NET-Practicals/12-Online-Examination)<br/>[ASPX](ASP.NET-Practicals/12-Online-Examination/Default.aspx) · [C#](ASP.NET-Practicals/12-Online-Examination/Default.aspx.cs) |

> Select a colorful card to open its program folder, or use the ASPX / C# links below each card. The original PDF skips experiments 8, 9 and 10.

## 🚀 Run in Visual Studio 2019 (Windows)

1. Clone this repository.
2. Install the **ASP.NET and web development** workload and .NET Framework 4.7.2 targeting pack.
3. Open Visual Studio 2019 → **File → Open → Web Site** (if the option is unavailable, ensure Web Forms tooling is installed).
4. Select the `ASP.NET-Practicals` folder as the file-system website.
5. Right-click `index.html` and choose **View in Browser** (or set it as the start page and run with IIS Express).
6. Click a practical card to open its ASP.NET page. Do not open the .aspx files directly from Windows Explorer.

## 🎨 Theme and implementation notes

- [Dashboard](ASP.NET-Practicals/index.html) and [shared CSS](ASP.NET-Practicals/styles.css) provide a different accent for every practical.
- Website-style `CodeFile` directives and unique namespaces avoid generated designer-file dependencies. The original lab logic is retained, with older C# syntax for compatibility.
- User text is HTML-encoded before displaying; independent list-control buttons no longer trigger the country validator.
- XML records are created in `App_Data/students.xml`, which is excluded from Git. The hosting process needs write permission.
- Program 2 retains the original Gmail suffix check and uses ASP.NET server controls, as in the source PDF.
- Source was reviewed for structure, but not compiled or executed in Windows/IIS Express here. GitHub itself cannot execute ASP.NET Web Forms.
