import 'package:flutter/material.dart';
import '../../common/ui_components.dart';

class SakramentePage extends StatefulWidget {
  @override
  _SakramentePageState createState() => _SakramentePageState();
}

class _SakramentePageState extends State<SakramentePage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.deepPurple.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(
              title: 'Sakramente',
              color: Colors.deepPurple.shade700,
              expandedHeight: 140,
            ),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/images/PRSF_Sakramente.jpg',
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.deepPurple.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(Icons.church, size: 80, color: Colors.deepPurple.shade300),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      ModernCard(
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            children: [
                              Text(
                                "In der katholischen Kirche gibt es sieben Sakramente. Durch diese heiligen Zeichen schenkt uns Gott seine besondere Naehe. Von ihm empfangen wir in den Sakramenten seine Gnade, das geschenkte goettliche Leben.",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                "Die katholische Kirche kennt sieben Sakramente: die Taufe, das Sakrament der Versoehnung, die Eucharistie, die Firmung, die Ehe, die Priesterweihe und die Krankensalbung.",
                                style: TextStyle(fontSize: 15, height: 1.5),
                                textAlign: TextAlign.justify,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildSacramentTile(
                        "Taufe",
                        "In der Taufe werden wir aufgenommen in die Gemeinschaft der Christen.\n\nGott tritt in der Taufe mit uns in Beziehung. Du bist mein geliebter Sohn. (Mk 1,11)\n\nDiese Zusage Gottes an seinen Sohn Jesus bei seiner Taufe im Jordan gilt auch uns, allen Soehnen und Toechtern, allen Kindern und Erwachsenen, die getauft werden.\n\nBei Taufwunsch wenden Sie sich bitte an das Pfarrbuero zwecks Terminabsprache. Dort erhalten Sie alle notwendigen Informationen zu den Anmeldeformalitaeten und Bescheinigungen.\n\nZur Vorbereitung laden wir Eltern und Paten von Kleinkindern zu einem Gespraechsnachmittag ein. Ausserdem besucht Sie der taufende Priester oder Diakon. Auch Jugendliche oder Erwachsene, die getauft werden moechten, wenden sich an das Pfarrbuero."
                      ),
                      _buildSacramentTile(
                        "Das Sakrament der Versoehnung",
                        "Im Sakrament der Versoehnung schenkt uns Gott seine ganze Liebe. In der Beichte koennen wir bekennen, was wir falsch gemacht haben und der Priester spricht uns im Auftrag Gottes Versoehnung zu.\n\nGott schenkt uns immer wieder einen neuen Anfang.\n\nWir laden ein, das Sakrament der Beichte zu empfangen: samstags, 15.00 Uhr in St. Joseph, Weidenau und 16.00 Uhr in St. Peter-und-Paul, Siegen. Ausserdem stehen die Priester jederzeit nach Absprache zum Beichtgespraech zur Verfuegung."
                      ),
                      _buildSacramentTile(
                        "Eucharistie",
                        "Eucharistie heisst Danksagung. In der Feier der Heiligen Messe, der Eucharistie, danken wir fuer das grosse Geschenk, das Jesus uns gemacht hat. Wir denken an seinen Tod und seine Auferstehung und halten gemeinsam das Mahl, wie Jesus es mit seinen Juengern getan hat. Tut dies zu meinem Gedaechtnis! (1 Kor 11,24)\n\nEr gibt sich selbst in den Gaben von Brot und Wein. Sie sind Zeichen fuer Jesus selbst, sie werden zu Leib und Blut Christi. In der Mitfeier der Heiligen Messe sind wir eingeladen, dieses Geschenk anzunehmen.\n\nKinder im Grundschulalter bereiten sich in der Regel im 8. oder 9. Lebensjahr auf die feierliche Erstkommunion vor. Eltern wenden sich bitte an das Pfarrbuero, um ihr Kind fuer die Vorbereitung anzumelden."
                      ),
                      _buildSacramentTile(
                        "Firmung",
                        "Sei besiegelt durch die Gabe Gottes, den Heiligen Geist.\n\nGott schenkt in der Firmung seinen Heiligen Geist. Er besiegelt den Weg mit Jesus, der in der Taufe seinen Anfang genommen hat. Besiegelt, bekraeftigt, ermutigt, beschenkt mit den Gaben des Heiligen Geistes: Weisheit, Einsicht, Rat, Staerke, Erkenntnis, Froemmigkeit und Gottesfurcht.\n\nIn der Firmung sagt der Firmbewerber, die Firmbewerberin ganz bewusst: Ja, ich will den Weg mit Gott weiter gehen."
                      ),
                      _buildSacramentTile(
                        "Ehe",
                        "Gott moechte mit uns Menschen auf dem Weg sein, mit uns unser Leben teilen. Wenn zwei Menschen sich fuereinander entscheiden, dann schenkt ihnen Gott im Sakrament der Ehe seine Zusage: Ich teile das Leben mit euch. Ich segne euch und euren Bund.\n\nVor Gottes Angesicht schliessen die Brautleute den Bund fuers Leben und versprechen sich die Treue in guten, wie in schlechten Tagen.\n\nWenn zwei Menschen das Sakrament der Ehe eingehen wollen, wenden sie sich an das Pfarrbuero, um den Trautermin zu reservieren. Anschliessend bereitet das Brautpaar in zwei bis drei Treffen mit dem Priester oder Diakon den Traugottesdienst vor. Hier wird auch das sogenannte Ehevorbereitungsprotokoll ausgefuellt."
                      ),
                      _buildSacramentTile(
                        "Priesterweihe",
                        "Das Weihesakrament der roemisch-katholischen Kirche ist in drei Stufen gegliedert. Die erste Weihestufe ist die Diakonenweihe, es folgt die Priesterweihe und fuer Bischoefe die Bischofsweihe. Die Kandidaten werden in einem mehrjaehrigen Theologie- und Philosophiestudium, Ausbildungszeiten im Priesterseminar und in Gemeinden auf ihre Aufgabe vorbereitet."
                      ),
                      _buildSacramentTile(
                        "Krankensalbung",
                        "Ist einer unter euch krank, dann rufe er die Aeltesten der Gemeinde zu sich; sie sollen Gebete ueber ihn sprechen und ihn im Namen des Herrn mit Oel salben. Das glaeubige Gebet wird den Kranken retten und der Herr wird ihn aufrichten; und wenn er Suenden begangen hat, werden sie ihm vergeben. (Jak 5,14f)\n\nSchon der Jakobusbrief spricht von der besonderen Sorge um die Kranken, die Jesus selber immer ein Anliegen war. Seine besondere Sorge galt den kranken Menschen, die Evangelien erzaehlen von vielen Beispielen."
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSacramentTile(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ModernCard(
        elevation: 4,
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            title: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  content,
                  style: const TextStyle(fontSize: 15, height: 1.5),
                  textAlign: TextAlign.justify,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
