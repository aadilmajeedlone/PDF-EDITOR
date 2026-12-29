# PDF Editor

A document editor that runs in your browser. It works offline and does not upload your files.

## Use it
- **Online:** open the GitHub Pages link for this repository (after Pages is turned on).
- **Offline:** download `index.html` and open it in Chrome or Edge.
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

## Limits
- Edited text uses the closest standard font.
- Word and Excel conversion keeps the text but loses much of the layout.
- PowerPoint (`.pptx`) opens with approximate layout: text, pictures and tables only.
- No password protection, and no old `.doc` or `.ppt` support.
- Text covered by an edit or whiteout can still be extracted unless you use Flatten. Use Redact for sensitive content.

## Third-party libraries
See `LICENSES.txt`.
