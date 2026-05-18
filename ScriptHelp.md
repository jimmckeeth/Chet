# Chet Post-Processing Script

Project: [Current](https://github.com/jimmckeeth/Chet) | [Upstream](https://github.com/neslib/Chet)

You can use scripts in the post-processing phase to "clean up" the translated
header so that the final output will be compilable in Delphi.

The clean-up process typically consists of adding, removing, or changing lines.
The following script commands assist in this process.

## Each script must

- Be on a single line.
- Start with a valid command.
- Have its parameters separated by commas and enclosed in parentheses.

## Example script

```pascal
RemoveLines(1, "PHYSFS_file = PHYSFS_File;", 0, 1)
ReplaceLine(1, "Bytef = Byte_;", "  Bytef = Byte;", 0)
InsertLine(1, "z_stream = z_stream_s;", 1, "  Pz_stream = ^z_stream;")
InsertTextFile(1, "unit Header;", 0, "UnitHeader.inc")
RemoveAllLines("///", 1)
RemoveLineRangeAll("(**", "*)")
RegEx("NK_COMMAND_\\w*", "_", "Append")
RegEx("(\\w+) = Pointer;", "%1:s_rec = record end; %1:s = ^%1:s_rec;", "Format")
SaveToFile("Header.pas")
LoadFromFile("Header.pas")
CreateDynamicImport(0)
```

## ReplaceLine

Replace an existing line with a new line.

**Syntax:** `ReplaceLine(Occurrence, OldLine, NewLine, Offset)`

| Parameters   |                                                               |
| ------------ | ------------------------------------------------------------- |
| `Occurrence` | The occurrence of `OldLine` to match (1-based).               |
| `OldLine`    | The existing line to replace.                                 |
| `NewLine`    | The new line that will replace the existing line.             |
| `Offset`     | The number of lines from the matched line to perform replace. |

## RemoveLines

Remove a specified number of lines.

**Syntax:** `RemoveLines(Occurrence, ReferenceLine, Offset, Count)`

| Parameters      |                                                             |
| --------------- | ----------------------------------------------------------- |
| `Occurrence`    | The occurrence of `ReferenceLine` to match (1-based).       |
| `ReferenceLine` | The line to start removing lines from.                      |
| `Offset`        | The number of lines from `ReferenceLine` to start removing. |
| `Count`         | The number of lines to remove.                              |

## InsertLine

Insert a new line.

**Syntax:** `InsertLine(Occurrence, ReferenceLine, Offset, NewLine)`

| Parameters      |                                                              |
| --------------- | ------------------------------------------------------------ |
| `Occurrence`    | The occurrence of `ReferenceLine` to match (1-based).        |
| `ReferenceLine` | The line to start inserting lines from.                      |
| `Offset`        | The number of lines from `ReferenceLine` to start inserting. |
| `NewLine`       | The line to insert.                                          |

## InsertTextFile

Insert the contents of a text file.

**Syntax:** `InsertTextFile(Occurrence, ReferenceLine, Offset, TextFilename)`

| Parameters      |                                                              |
| --------------- | ------------------------------------------------------------ |
| `Occurrence`    | The occurrence of `ReferenceLine` to match (1-based).        |
| `ReferenceLine` | The line to start inserting from.                            |
| `Offset`        | The number of lines from `ReferenceLine` to start inserting. |
| `TextFilename`  | The path to the text file to insert.                         |

## RemoveAllLines

Remove all lines that start with the specified text.

**Syntax:** `RemoveAllLines(StartText, Count)`

| Parameters  |                                                               |
| ----------- | ------------------------------------------------------------- |
| `StartText` | The starting text of the line to match.                       |
| `Count`     | The number of lines to remove starting from the matched line. |

## RemoveAllLinesThatHas

Remove all lines that contain the specified text.

**Syntax:** `RemoveAllLinesThatHas(Text, Count)`

| Parameters |                                                               |
| ---------- | ------------------------------------------------------------- |
| `Text`     | The text to search for within each line.                      |
| `Count`    | The number of lines to remove starting from the matched line. |

## RemoveLineRangeAll

Remove all line ranges between `StartLine` and `EndLine`.

**Syntax:** `RemoveLineRangeAll(StartLine, EndLine)`

| Parameter   |                                      |
| ----------- | ------------------------------------ |
| `StartLine` | The starting line text of the range. |
| `EndLine`   | The ending line text of the range.   |

## RegEx

Perform a regular expression operation on each line.

**Syntax:** `RegEx(Pattern, Value, Operation)`

| Parameters  |                                                              |
| ----------- | ------------------------------------------------------------ |
| `Pattern`   | A valid regular expression pattern.                          |
| `Value`     | A string value to replace, prepend, append, or use as a format string. |
| `Operation` | The operation to perform: "`Replace`", "`Prepend`", "`Append`", or "`Format`". |

**Description:**
For the "Format" operation, the `Value` is passed through a `Format()` call, and the arguments are the match groups from the regex result. The first argument is the value matching the entire pattern, and the subsequent arguments are the values of the individual match groups.

## SaveToFile

Save the current text to a file.

**Syntax:** `SaveToFile(Filename)`

| Parameter  |                               |
| ---------- | ----------------------------- |
| `Filename` | The name of the file to save. |

## LoadFromFile

Load text from a file.

**Syntax:** `LoadFromFile(Filename)`

| Parameter  |                               |
| ---------- | ----------------------------- |
| `Filename` | The name of the file to load. |

## CreateDynamicImport

Convert procedures and functions for dynamic loading from a DLL.

**Syntax:** `CreateDynamicImport(ImportType)`

The `ImportType` parameter specifies the type of dynamic import: 

- `0` for standard `LoadLibrary`/`GetProcAddress`
- `1` for [MemoryModule](https://github.com/Fr0sT-Brutal/Delphi_MemoryModule) API.

**Description:**
Finds all procedures and functions in the text and converts them so they can be dynamically loaded from a DLL at runtime.
