import 'dart:convert';
import 'dart:typed_data';
import 'package:archive/archive.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:xml/xml.dart';

/// Extracts plain text from PDF (syncfusion) and DOCX (archive + xml) bytes.
class FileExtractor {
  static String extract(String fileName, Uint8List bytes) {
    final ext = fileName.split('.').last.toLowerCase();
    if (ext == 'pdf') return _pdf(bytes);
    if (ext == 'docx') return _docx(bytes);
    throw Exception('Unsupported file type. Please upload a PDF or DOCX file.');
  }

  static String _pdf(Uint8List bytes) {
    final doc = PdfDocument(inputBytes: bytes);
    try {
      return PdfTextExtractor(doc).extractText();
    } finally {
      doc.dispose();
    }
  }

  static String _docx(Uint8List bytes) {
    final archive = ZipDecoder().decodeBytes(bytes);
    final entry = archive.files.firstWhere(
      (f) => f.name == 'word/document.xml',
      orElse: () => throw Exception('Invalid DOCX file.'),
    );
    final xml = XmlDocument.parse(utf8.decode(entry.content as List<int>));
    final buf = StringBuffer();
    for (final p in xml.findAllElements('w:p')) {
      for (final n in p.descendants) {
        if (n is XmlElement) {
          final tag = n.name.qualified;
          if (tag == 'w:t') {
            buf.write(n.innerText);
          } else if (tag == 'w:tab') {
            buf.write(' ');
          }
        }
      }
      buf.writeln();
    }
    return buf.toString();
  }
}
