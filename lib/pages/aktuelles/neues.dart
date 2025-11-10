import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html_parser;
import 'package:html/dom.dart' as dom;
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class NeuesPage extends StatefulWidget {
  const NeuesPage({super.key});

  @override
  State<NeuesPage> createState() => _NeuesPageState();
}

class _NeuesPageState extends State<NeuesPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  bool _isLoading = true;
  String _error = '';
  List<Widget> _contentWidgets = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );
    _controller.forward();
    _fetchContent();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _fetchContent() async {
    setState(() {
      _isLoading = true;
      _error = '';
    });

    try {
      final response = await http.get(
        Uri.parse('https://pr-si-fr.de/neues/'),
        headers: {
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
        },
      );

      if (response.statusCode == 200) {
        final document = html_parser.parse(response.body);
        _parseContent(document);
        setState(() {
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
          _error = 'Fehler beim Laden der Inhalte (Status: ${response.statusCode})';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _error = 'Fehler beim Laden der Inhalte: $e';
      });
    }
  }

  String _makeAbsoluteUrl(String url) {
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return url;
    } else if (url.startsWith('//')) {
      return 'https:$url';
    } else if (url.startsWith('/')) {
      return 'https://pr-si-fr.de$url';
    } else {
      return 'https://pr-si-fr.de/$url';
    }
  }

  void _parseContent(dom.Document document) {
    final widgets = <Widget>[];

    // Find the main content area - try multiple selectors
    var mainContent = document.querySelector('.content') ??
        document.querySelector('main') ??
        document.querySelector('article') ??
        document.querySelector('.main') ??
        document.querySelector('#content') ??
        document.body;

    if (mainContent != null) {
      // Parse all child elements recursively
      for (var element in mainContent.children) {
        _parseElement(element, widgets);
      }
    }

    _contentWidgets = widgets;
  }

  void _parseElement(dom.Element element, List<Widget> widgets, {int depth = 0}) {
    final tag = element.localName?.toLowerCase() ?? '';

    // Skip script, style, and other non-content tags
    if (['script', 'style', 'noscript', 'iframe'].contains(tag)) {
      return;
    }

    switch (tag) {
      case 'h1':
        final text = element.text.trim();
        if (text.isNotEmpty) {
          widgets.add(Padding(
            padding: const EdgeInsets.only(top: 24.0, bottom: 12.0),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.indigo.shade800,
              ),
            ),
          ));
        }
        break;

      case 'h2':
        final text = element.text.trim();
        if (text.isNotEmpty) {
          widgets.add(Padding(
            padding: const EdgeInsets.only(top: 20.0, bottom: 10.0),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.indigo.shade700,
              ),
            ),
          ));
        }
        break;

      case 'h3':
        final text = element.text.trim();
        if (text.isNotEmpty) {
          widgets.add(Padding(
            padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.indigo.shade600,
              ),
            ),
          ));
        }
        break;

      case 'h4':
      case 'h5':
      case 'h6':
        final text = element.text.trim();
        if (text.isNotEmpty) {
          widgets.add(Padding(
            padding: const EdgeInsets.only(top: 12.0, bottom: 6.0),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.indigo.shade600,
              ),
            ),
          ));
        }
        break;

      case 'p':
        final text = element.text.trim();
        if (text.isNotEmpty) {
          widgets.add(Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Colors.grey.shade800,
              ),
            ),
          ));
        }
        break;

      case 'img':
        final src = element.attributes['src'];
        final alt = element.attributes['alt'] ?? '';
        if (src != null && src.isNotEmpty) {
          final imageUrl = _makeAbsoluteUrl(src);
          widgets.add(Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 200,
                    alignment: Alignment.center,
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                          : null,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.broken_image_rounded,
                          size: 48,
                          color: Colors.grey.shade600,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Bild konnte nicht geladen werden',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                        if (alt.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              alt,
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ));
        }
        break;

      case 'a':
        final href = element.attributes['href'];
        final text = element.text.trim();
        if (href != null && text.isNotEmpty) {
          final url = _makeAbsoluteUrl(href);
          widgets.add(Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: InkWell(
              onTap: () async {
                final uri = Uri.parse(url);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              },
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.indigo.shade700,
                  decoration: TextDecoration.underline,
                  height: 1.6,
                ),
              ),
            ),
          ));
        }
        break;

      case 'ul':
      case 'ol':
        final items = element.querySelectorAll('li');
        if (items.isNotEmpty) {
          widgets.add(Padding(
            padding: const EdgeInsets.only(left: 16.0, bottom: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final text = item.text.trim();
                final bullet = tag == 'ol' ? '${index + 1}. ' : '• ';
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6.0),
                  child: Text(
                    '$bullet$text',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.6,
                      color: Colors.grey.shade800,
                    ),
                  ),
                );
              }).toList(),
            ),
          ));
        }
        break;

      case 'blockquote':
        final text = element.text.trim();
        if (text.isNotEmpty) {
          widgets.add(Container(
            margin: const EdgeInsets.symmetric(vertical: 12.0),
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border(
                left: BorderSide(
                  color: Colors.indigo.shade400,
                  width: 4,
                ),
              ),
            ),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                height: 1.6,
                color: Colors.grey.shade800,
              ),
            ),
          ));
        }
        break;

      case 'hr':
        widgets.add(Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Divider(
            color: Colors.indigo.shade200,
            thickness: 2,
          ),
        ));
        break;

      case 'div':
      case 'section':
      case 'article':
        // Check if this div has a class that suggests it's a content card
        final className = element.attributes['class'] ?? '';
        if (className.contains('post') || 
            className.contains('article') || 
            className.contains('news') ||
            className.contains('entry')) {
          // Wrap in a card
          final cardWidgets = <Widget>[];
          for (var child in element.children) {
            _parseElement(child, cardWidgets, depth: depth + 1);
          }
          if (cardWidgets.isNotEmpty) {
            widgets.add(ModernCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: cardWidgets,
              ),
            ));
          }
        } else {
          // Parse children directly
          for (var child in element.children) {
            _parseElement(child, widgets, depth: depth);
          }
        }
        break;

      default:
        // For unknown tags, parse children
        for (var child in element.children) {
          _parseElement(child, widgets, depth: depth);
        }
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.indigo.shade50,
            Colors.blue.shade50,
            Colors.lightBlue.shade50,
          ],
        ),
      ),
      child: CustomScrollView(
        slivers: [
          ModernSliverAppBar(
            title: 'Neues',
            color: Colors.indigo,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton.icon(
                    onPressed: _fetchContent,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Aktualisieren'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: _buildContent(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 100),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo),
            ),
            const SizedBox(height: 20),
            Text(
              'Lade Inhalte...',
              style: TextStyle(
                fontSize: 16,
                color: Colors.indigo.shade700,
              ),
            ),
          ],
        ),
      );
    }

    if (_error.isNotEmpty) {
      return ModernCard(
        child: Column(
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 64,
              color: Colors.red.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'Fehler',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.red.shade700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _error,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _fetchContent,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Erneut versuchen'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      );
    }

    if (_contentWidgets.isEmpty) {
      return ModernCard(
        child: Column(
          children: [
            Icon(
              Icons.info_outline_rounded,
              size: 64,
              color: Colors.indigo.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'Keine Inhalte gefunden',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.indigo.shade700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Momentan sind keine neuen Inhalte verfuegbar.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      );
    }

    return ModernCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: _contentWidgets,
      ),
    );
  }
}
