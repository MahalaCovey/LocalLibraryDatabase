# Local Library Database

## Description
A SQL database for a fictionalized library.

## ERD
![A color-coded ERD](/images/ERD.png)

## Tables 
- `Authors`
  - `Authors` of `Media`
- `Publishers`
  - `Publishers` of `Media`
- `Media`
- `Patrons`
- `Checkouts`
  - Data on which `Patron` borrowed which `Media` item
- `Librarians`
- `Shelving`
  - Data on which `Librarian` shelved which `Media` item
