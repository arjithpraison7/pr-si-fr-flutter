import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html;
import 'geistlicher_impuls_archiv.dart';
import '../../common/ui_components.dart';

class GeistlicherImpulsPage extends StatefulWidget {
  @override
  _GeistlicherImpulsPageState createState() => _GeistlicherImpulsPageState();
}

class _GeistlicherImpulsPageState extends State<GeistlicherImpulsPage> {
  String pastorImageUrl = "";
  String geistlicherImpulsText = "Lade Geistlicher Impuls...";
  String pastorSignature = "";
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchImpuls();
  }

  Future<void> fetchImpuls() async {
    final url = Uri.parse("https://pr-si-fr.de/geistlicher-impuls/");
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        var document = html.parse(response.body);

        // Extract pastor's image URL
        var imageElement = document.querySelector(".et_pb_image_0 img");
        if (imageElement != null) {
          pastorImageUrl = imageElement.attributes['src'] ?? "";
        }

        // Extract main text
        var textElement = document.querySelector(".et_pb_text_2");
        geistlicherImpulsText =
            textElement?.text.trim() ?? "Text nicht gefunden.";

        // Extract last instance of `.et_pb_text_3` (pastor's signature)
        var signatureElements = document.querySelectorAll(".et_pb_text_3");
        if (signatureElements.isNotEmpty) {
          pastorSignature = signatureElements.last.text.trim();
        }

        setState(() {
          isLoading = false;
        });
      } else {
        setState(() {
          geistlicherImpulsText = "Fehler beim Abrufen der Webseite.";
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        geistlicherImpulsText = "Fehler beim Laden: $e";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.teal.shade50, Colors.white],
          ),
        ),
        child: RefreshIndicator(
          onRefresh: () async {
            await fetchImpuls();
          },
          child: CustomScrollView(
            slivers: [
              ModernSliverAppBar(
                title: 'Geistlicher Impuls',
                color: Colors.teal.shade700,
              ),
              SliverPadding(
                padding: const EdgeInsets.all(16.0),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    if (isLoading) ...[
                      const SizedBox(height: 100),
                      const Center(child: CircularProgressIndicator()),
                      const SizedBox(height: 20),
                      const Center(
                        child: Text(
                          'Lade Geistlicher Impuls...',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ] else ...[
                    // Pastor Image
                    if (pastorImageUrl.isNotEmpty)
                      ModernCard(
                        elevation: 8,
                        padding: EdgeInsets.zero,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            pastorImageUrl,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                              height: 200,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.teal.shade300,
                                    Colors.teal.shade100
                                  ],
                                ),
                              ),
                              child: const Icon(
                                Icons.person,
                                size: 80,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 24),

                    // Main Content Card
                    ModernCard(
                      elevation: 6,
                      gradientColors: [Colors.white, Colors.teal.shade50],
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              IconWithBackground(
                                icon: Icons.auto_stories,
                                color: Colors.teal.shade700,
                                size: 28,
                                padding: 12,
                              ),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Text(
                                  'Aktuelle Botschaft',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Text(
                            geistlicherImpulsText,
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontSize: 16,
                              height: 1.6,
                              color: Colors.grey.shade800,
                            ),
                          ),
                          if (pastorSignature.isNotEmpty) ...[
                            const SizedBox(height: 24),
                            const Divider(),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.teal.shade50,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    pastorSignature,
                                    textAlign: TextAlign.right,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontStyle: FontStyle.italic,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.teal.shade900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Archive Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  GeistlicherImpulsArchivPage(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.archive, size: 24),
                        label: const Text(
                          'Archiv anzeigen',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal.shade700,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 4,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ]),
              ),
            ),
          ],
        ),
          ),
      ),
    );
  }
}
