import 'dart:convert';
import 'dart:typed_data'; // PDF sathi
// import 'package:advanced_todo/enter/main.dart';
import 'package:educourse/company/company_login/views/screens/enter/explore_innovation.dart';
import 'package:flutter/material.dart';

// import 'package.flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw; // PDF widgets sathi
import 'package:printing/printing.dart';
// import 'package.printing/printing.dart'; // PDF preview/share sathi
// import 'package:ai_hub/main.dart'; // Aplya Colors, API Keys, ani Helper Widgets sathi

class InnovationReportScreen extends StatefulWidget {
  const InnovationReportScreen({super.key});

  @override
  State<InnovationReportScreen> createState() => _InnovationReportScreenState();
}

class _InnovationReportScreenState extends State<InnovationReportScreen> {
  // --- State Variables ---
  bool _isLoading = false;

  // -----------------------------------------------------------------
  // 1. MAIN PDF GENERATION FUNCTION
  // -----------------------------------------------------------------
  Future<void> _generateAndShowReport() async {
    setState(() => _isLoading = true);

    // API Key checks
    if (newsDataApiKey == "YOUR_NEWSDATA_API_KEY" ||
        huggingFaceToken == "YOUR_HUGGINGFACE_TOKEN") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("API Error: API Keys set kelele nahit."),
            backgroundColor: Colors.red),
      );
      setState(() => _isLoading = false);
      return;
    }

    try {
      // Step 1: PDF sathi dynamic data fetch karu
      // (Real app madhe ha data state management varun yeil)
      // Apan ithe sample data generate karu:
      
      final String aiSummary = await _fetchSampleNewsSummary();
      final String chartUrl = _fetchSampleChartUrl();
      
      // Step 2: QuickChart image la download karu (PDF madhe taknyasathi)
      final http.Response chartResponse = await http.get(Uri.parse(chartUrl));
      final Uint8List chartImageBytes = chartResponse.bodyBytes;

      // Step 3: PDF Document banava
      final pdfBytes = await _buildPdf(aiSummary, chartImageBytes);

      // Step 4: PDF la Preview Screen madhe dakhva
      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdfBytes,
      );

      if (mounted) setState(() => _isLoading = false);
    
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text("Failed to generate report: $e"),
            backgroundColor: Colors.red),
      );
    }
  }

  // -----------------------------------------------------------------
  // 2. API HELPER FUNCTIONS (Sample Data sathi)
  // -----------------------------------------------------------------

  /// NewsData + HuggingFace vaprun ek sample summary gheto
  Future<String> _fetchSampleNewsSummary() async {
    // 1. News fetch kara
    final query = Uri.encodeComponent('latest technology innovation');
    final newsUrl = Uri.parse('https://newsdata.io/api/1/news?apikey=$newsDataApiKey&q=$query&language=en&size=1');
    String newsDescription = "No news found to summarize.";

    try {
      final response = await http.get(newsUrl);
      if (response.statusCode == 200) {
        final results = (json.decode(response.body)['results'] ?? []) as List;
        if (results.isNotEmpty) {
          newsDescription = results[0]['description'] ?? results[0]['content'] ?? "No description.";
        }
      }
    } catch (e) { /* Fail */ }

    // 2. News la summarize kara
    try {
      final hfResponse = await http.post(
        Uri.parse('https://api-inference.huggingface.co/models/facebook/bart-large-cnn'),
        headers: { 'Authorization': 'Bearer $huggingFaceToken', 'Content-Type': 'application/json' },
        body: json.encode({
          'inputs': newsDescription,
          'parameters': {'min_length': 30, 'max_length': 100}
        }),
      );
      if (hfResponse.statusCode == 200) {
        return (json.decode(hfResponse.body)[0]['summary_text'] ?? "Could not summarize.");
      }
    } catch (e) { /* Fail */ }
    
    return "AI summary generation failed.";
  }

  /// QuickChart vaprun ek sample chart URL banavto
  String _fetchSampleChartUrl() {
    final chartConfig = """
    {
      type: 'bar',
      data: {
        labels: ['AI', 'Cloud', 'EdTech', 'FinTech'],
        datasets: [{
          label: 'Innovation Score',
          data: [85, 70, 55, 68],
          backgroundColor: ['$kPrimaryColor', '$kSecondaryColor', '$kAccentColor', '#FFCE56']
        }]
      },
      options: {
        title: { display: true, text: 'Overall Innovation Score by Industry', fontSize: 16, fontColor: '#333' }
      }
    }
    """;
    final encodedConfig = Uri.encodeComponent(chartConfig.replaceAll("\n", ""));
    return 'https://quickchart.io/chart?c=$encodedConfig&width=500&height=300&backgroundColor=transparent';
  }

  // -----------------------------------------------------------------
  // 3. PDF BUILDER (using 'pdf' package)
  // -----------------------------------------------------------------
  Future<Uint8List> _buildPdf(String aiSummary, Uint8List chartImageBytes) async {
    final pdf = pw.Document();
    
    // Poppins font (Google Fonts) PDF madhe load kara
    // Apan he manually karu (printing package madhe helper aahe)
    final font = await PdfGoogleFonts.poppinsRegular();
    final boldFont = await PdfGoogleFonts.poppinsBold();

    final chartImage = pw.MemoryImage(chartImageBytes);

    pdf.addPage(
      pw.Page(
        theme: pw.ThemeData.withFont(base: font, bold: boldFont),
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // --- 1. Title ---
              pw.Header(
                level: 0,
                child: pw.Text(
                  "AI Innovation Intelligence Report",
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColor.fromHex("#4B0082"), // kPrimaryColor
                  ),
                ),
              ),
              pw.Divider(thickness: 2),
              pw.SizedBox(height: 20),

              // --- 2. AI Summary Section ---
              pw.Text(
                "Executive AI Summary",
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColor.fromHex("#0073FF"), // kSecondaryColor
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Paragraph(
                text: aiSummary,
                style: const pw.TextStyle(fontSize: 12, lineSpacing: 2),
              ),
              pw.SizedBox(height: 30),

              // --- 3. Chart Section ---
              pw.Text(
                "Innovation Chart",
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColor.fromHex("#0073FF"), // kSecondaryColor
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey300, width: 1),
                  borderRadius: pw.BorderRadius.circular(5),
                ),
                child: pw.Image(chartImage),
              ),
              pw.SizedBox(height: 30),
              
              // --- 4. Footer ---
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Text(
                  "Generated on: ${DateTime.now().toIso8601String().split('T')[0]}",
                  style: const pw.TextStyle(
                    fontSize: 10,
                    color: PdfColors.grey,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    // PDF la save karun bytes return kara
    return pdf.save();
  }

  // -----------------------------------------------------------------
  // 4. BUILD METHOD (UI)
  // -----------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Research Report Generator")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.picture_as_pdf_outlined,
                  size: 100, color: kPrimaryColor),
              const SizedBox(height: 24),
              const Text(
                "AI Research Report",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Text(
                "Saglya modules (Trends, Gaps, Competitors) cha data ektra karun ek dynamic PDF report generate kara.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.grey.shade700),
              ),
              const SizedBox(height: 40),
              GradientButton(
                text: "Generate & View Report",
                icon: Icons.auto_stories_rounded,
                onPressed: _generateAndShowReport,
                isLoading: _isLoading,
              )
            ],
          ),
        ),
      ),
    );
  }
}