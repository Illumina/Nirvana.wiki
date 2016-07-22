# Purpose

Exit codes will be used by calling programs to quickly determine the nature of the error. By standardizing the error codes, we can provide UI feedback for common issues: out of disk space, etc.

# Exit Codes

**NOTE:** Exit codes with an asterisk indicate conditions that are not easily testable because they are dependent on the internal code rather than external command-line arguments or files.
 
| Exit Code | Constant      | Details                               | Example | Mapping to C# Exceptions |
|:---------:|---------------|---------------------------------------|---------|--------------------------|
| 0         | ERROR_SUCCESS | The operation completed successfully. |         | (Explicit) |
| 1         | ERROR_INVALID_FUNCTION | Incorrect function. || ApplicationException, Exception, InvalidOperationException |
| 2 | ERROR_FILE_NOT_FOUND | The system cannot find the file specified. | File does not exist. | FileNotFoundException, (Explicit) |
| 3 | ERROR_PATH_NOT_FOUND | The system cannot find the path specified. | Directory does not exist. | (Explicit) |
| 5 | ERROR_ACCESS_DENIED | Access is denied. | Reading a file w/o read access. | UnauthorizedAccessException |
| 11* | ERROR_BAD_FORMAT | An attempt was made to load a program with an incorrect format. | The exception that is thrown when the format of an argument is invalid, or when a composite format string is not well formed. | FormatException |
| 13 | ERROR_INVALID_DATA | The data is invalid. | No chromosome intervals available in the nirvana phylop database (npd) file. | InvalidDataException |
| 14* | ERROR_OUTOFMEMORY | Not enough storage is available to complete this operation. | Using up all the memory (beyond swap). | OutOfMemoryException |
| 32 | ERROR_SHARING_VIOLATION | The process cannot access the file because it is being used by another process. | Reading a file that is locked by Excel. | ProcessLockedFileException |
| 120 | ERROR_CALL_NOT_IMPLEMENTED | This function is not supported on this system. | Function was not implemented. | NotImplementedException |
| 160* | ERROR_BAD_ARGUMENTS | One or more arguments are not correct. | The exception that is thrown when a null reference is passed to a method that does not accept it as a valid argument. || ArgumentNullException, ArgumentOutOfRangeException |