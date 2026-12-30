# PDF Editor

A document editor that runs in your browser. It works offline and does not upload your files.

## Use it
- **Online:** open the GitHub Pages link for this repository. This loads fast — it only fetches a feature (OCR, Word/Excel, PowerPoint, password removal) from the internet the first time you use it.
- **Offline:** download `pdf-editor-offline.html` and open it in Chrome or Edge. Everything is built in, so it needs the internet only once, to download the file.
- **Windows:** download and run `installer/PDF-Editor-Setup.exe`. It is not code-signed, so Windows may warn you.

## Features
- Edit existing text, find and replace, fill forms
- Add text, images, signatures, stamps (make your own from words or a picture), shapes, highlights and freehand drawing
- Geo tag with location, date and time
- Redact, watermark, page numbers, headers and footers
- Image tools: crop, brightness, contrast, black and white, resize, save as JPG, PNG or WebP
- Open `.docx`, Excel, CSV, text and `.pptx` files (as editable pages)
- Merge, split, reorder, rotate, duplicate and delete pages
- OCR for scanned pages in English, Hindi and Urdu
- Edit whole paragraphs with wrapping
- Add a password, find and redact private details, compress to a chosen size
- Clean up scans (straighten, whiten, trim) and compare two PDFs
- Install the website as an app
- Remove backgrounds from photos, signatures and logos, without uploading them
- Straighten a photographed page from its four corners
- Dark mode
- Scan paper to PDF with a phone camera or photos
- Add QR codes, including UPI payment codes
- Put 2 or 4 pages on one sheet
- Compress, watermark or password-protect many PDFs at once
- Put both sides of an ID card on one A4 page at real size
- Make a printable passport photo sheet with a white or light blue background
- Export to PDF, Word, Excel, text and PNG
- Remove a PDF's password when you know it (and encrypted PDFs can now be opened for editing — you're just asked for the password)
- Remembers unsaved work and offers to restore it if the page closes by accident
- Mobile-friendly layout, with Ctrl/Cmd + scroll-wheel zoom on desktop
- Keyboard shortcuts (press `?` for the list), with Tab / Shift+Tab between text boxes

## Limits
- Find and redact can miss items, so check every page.
- Photo background removal works best with one clear subject; fine hair and soft edges may be rough.
- Clean up scans does not correct perspective; use Straighten from four corners for that.
- Hindi and Urdu scans can be edited, but saved PDFs are searchable only for English text.
- Edited text uses the closest standard font.
- Word and Excel conversion keeps the text but loses much of the layout.
- PowerPoint (`.pptx`) opens with approximate layout: text, pictures and tables only.
- No old `.doc` or `.ppt` support. Password removal only works when you already know the password — it can't recover one you've forgotten.
- Text covered by an edit or whiteout can still be extracted unless you use Flatten. Use Redact for sensitive content.

## Third-party libraries
See `LICENSES.txt`.
