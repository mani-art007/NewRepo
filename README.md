# 💀 ASP.NET Practical Lab

**9 practical programs · C# · ASP.NET Web Forms · .NET Framework 4.7.2**

A colorful, neatly indented collection based on the supplied ASP.NET lab PDF. Each experiment has a separate `Default.aspx` and `Default.aspx.cs` file, with a shared responsive CSS theme.

## 📚 Programs

| No. | Experiment | Source files |
| --- | --- | --- |
| 01 | Simple ASP.NET Web Application | [ASPX](ASP.NET-Practicals/01-Web-Applications/Default.aspx) · [C#](ASP.NET-Practicals/01-Web-Applications/Default.aspx.cs) |
| 02 | Enter Your Details | [ASPX](ASP.NET-Practicals/02-HTML-Controls/Default.aspx) · [C#](ASP.NET-Practicals/02-HTML-Controls/Default.aspx.cs) |
| 03 | Student Registration | [ASPX](ASP.NET-Practicals/03-Server-Controls/Default.aspx) · [C#](ASP.NET-Practicals/03-Server-Controls/Default.aspx.cs) |
| 04 | Registration Form | [ASPX](ASP.NET-Practicals/04-Web-Controls/Default.aspx) · [C#](ASP.NET-Practicals/04-Web-Controls/Default.aspx.cs) |
| 05 | List Controls Example | [ASPX](ASP.NET-Practicals/05-List-Controls/Default.aspx) · [C#](ASP.NET-Practicals/05-List-Controls/Default.aspx.cs) |
| 06 | Registration | [ASPX](ASP.NET-Practicals/06-Rich-Validation-Controls/Default.aspx) · [C#](ASP.NET-Practicals/06-Rich-Validation-Controls/Default.aspx.cs) |
| 07 | Student Data Management | [ASPX](ASP.NET-Practicals/07-Data-Controls/Default.aspx) · [C#](ASP.NET-Practicals/07-Data-Controls/Default.aspx.cs) |
| 11 | Add Student | [ASPX](ASP.NET-Practicals/11-XML-Classes/Default.aspx) · [C#](ASP.NET-Practicals/11-XML-Classes/Default.aspx.cs) |
| 12 | Online Examination | [ASPX](ASP.NET-Practicals/12-Online-Examination/Default.aspx) · [C#](ASP.NET-Practicals/12-Online-Examination/Default.aspx.cs) |

The original PDF skips experiments 8, 9 and 10.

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
