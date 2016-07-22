# Purpose

Exit codes will be used by calling programs to quickly determine the nature of the error. By standardizing the error codes, we can provide UI feedback for common issues: out of disk space, etc.

# Exit Codes

NOTE:
* Rows with a blue background indicate Illumina-specific error codes (i.e. 200 - 255)
* Exit codes with a yellow background indicate conditions that are not easily testable because they are dependent on the internal code rather than external command-line arguments or files.
 
| Exit Code | Constant      | Details                               | Example | Mapping to C# Exceptions |
|:---------:|---------------|---------------------------------------|---------|--------------------------|
| 0         | ERROR_SUCCESS | The operation completed successfully. |         | (Explicit) |