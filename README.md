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
- English OCR for scanned pages
- Export to PDF, Word, Excel, text and PNG
- Remove a PDF's password when you know it (and encrypted PDFs can now be opened for editing — you're just asked for the password)
- Remembers unsaved work and offers to restore it if the page closes by accident
- Mobile-friendly layout, with Ctrl/Cmd + scroll-wheel zoom on desktop

## Limits
- Edited text uses the closest standard font.
- Word and Excel conversion keeps the text but loses much of the layout.
- PowerPoint (`.pptx`) opens with approximate layout: text, pictures and tables only.
- No old `.doc` or `.ppt` support. Password removal only works when you already know the password — it can't recover one you've forgotten.
- Text covered by an edit or whiteout can still be extracted unless you use Flatten. Use Redact for sensitive content.

## Third-party libraries
See `LICENSES.txt`.
