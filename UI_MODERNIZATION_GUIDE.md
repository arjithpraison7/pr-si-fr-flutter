# UI Modernization Template Guide

This guide shows how to apply the modern UI design to all remaining pages in the app.

## Pattern to Follow

### 1. Import the UI Components
```dart
import '../../common/ui_components.dart';
```

### 2. Replace Standard Scaffold with Modern Layout

**Before:**
```dart
return Scaffold(
  appBar: AppBar(title: Text("Page Title")),
  body: SingleChildScrollView(
    child: Padding(
      padding: EdgeInsets.all(16),
      child: Column(children: [...]),
    ),
  ),
);
```

**After:**
```dart
return Scaffold(
  body: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.blue.shade50, Colors.white], // Choose your color
      ),
    ),
    child: CustomScrollView(
      slivers: [
        ModernSliverAppBar(
          title: 'Page Title',
          color: Colors.blue.shade700, // Match your theme
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16.0),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // Your content here
            ]),
          ),
        ),
      ],
    ),
  ),
);
```

### 3. Use Modern Components

#### For Information Cards:
```dart
InfoCard(
  icon: Icons.info_outline,
  iconColor: Colors.blue.shade700,
  title: 'Card Title',
  content: 'Card content goes here...',
)
```

#### For Section Headers:
```dart
SectionHeader(
  title: 'Section Title',
  subtitle: 'Optional subtitle',
  icon: Icons.category,
  color: Colors.blue.shade600,
)
```

#### For Circular Icon Headers:
```dart
CircularIconHeader(
  icon: Icons.church,
  color: Colors.purple.shade700,
)
```

#### For Contact Information:
```dart
ContactRow(
  icon: Icons.phone,
  label: 'Telefon',
  value: '0271 123456',
  iconColor: Colors.green.shade600,
  onTap: () => _launchPhone('0271 123456'),
)
```

#### For Person/Team Cards:
```dart
PersonCard(
  name: 'John Doe',
  role: 'Position Title',
  phone: '0271 123456',
  email: 'john@example.com',
  imageUrl: 'assets/images/team/person.jpg',
  accentColor: Colors.blue,
)
```

## Color Schemes by Section

Use these color schemes to maintain visual consistency:

- **Aktuelles**: Amber/Orange tones
  - `Colors.amber.shade50` (background)
  - `Colors.amber.shade700` (primary)

- **Glaube**: Teal/Purple tones
  - `Colors.teal.shade50` (background)
  - `Colors.teal.shade700` (primary)

- **Menschen**: Blue tones
  - `Colors.blue.shade50` (background)
  - `Colors.blue.shade700` (primary)

- **Begegnung**: Green tones
  - `Colors.green.shade50` (background)
  - `Colors.green.shade700` (primary)

- **Pfarrheim**: Brown/Indigo tones
  - `Colors.indigo.shade50` (background)
  - `Colors.indigo.shade700` (primary)

## Quick Conversion Checklist

For each page:
1. ✅ Add import for ui_components.dart
2. ✅ Replace AppBar with ModernSliverAppBar
3. ✅ Add gradient Container background
4. ✅ Convert to CustomScrollView with SliverList
5. ✅ Replace plain Cards with ModernCard
6. ✅ Add CircularIconHeader at top if appropriate
7. ✅ Use SectionHeader for major sections
8. ✅ Use InfoCard for informational blocks
9. ✅ Replace contact info with ContactRow components
10. ✅ Test on emulator to verify appearance

## Example: Converting a Simple Page

### Before:
```dart
class SimplePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Simple Page')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Welcome to this page'),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('Some content'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

### After:
```dart
import '../../common/ui_components.dart';

class SimplePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(
              title: 'Simple Page',
              color: Colors.blue.shade700,
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16.0),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  CircularIconHeader(
                    icon: Icons.info,
                    color: Colors.blue.shade700,
                  ),
                  const SizedBox(height: 24),
                  InfoCard(
                    icon: Icons.star,
                    iconColor: Colors.blue.shade700,
                    title: 'Welcome',
                    content: 'Welcome to this page with modern UI!',
                  ),
                  const SizedBox(height: 16),
                  ModernCard(
                    child: Text(
                      'Some content',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Pages Already Updated

✅ Veranstaltungen (Aktuelles) - Custom design with event cards
✅ Krankennotdienst (Aktuelles) - Phone cards with emergency info
✅ Gottesdienst (Aktuelles) - Day sections with service times
✅ Pfarrnachrichten (Aktuelles) - Document download cards
✅ Geistlicher Impuls (Glaube) - Text content with archive button
✅ Seelsorgeteam (Menschen) - Team member cards with photos

## Pages Needing Update

### Glaube Section:
- Sakramente
- Tod & Trauer
- Ökumene
- Konversion & Wiederaufnahme
- Geistlicher Impuls Archiv

### Menschen Section:
- Pfarrbüro
- Prävention
- Ehrenamt
- Pfarrheime

### Begegnung Section:
- All subsections (Familie, Kinder und Jugendliche, Erwachsene, etc.)

### Pfarrheim Section:
- Main Pfarrheim page

## Tips

1. **Keep it consistent**: Use the same color scheme within each major section
2. **Use elevation wisely**: Primary content gets elevation 6-8, secondary content 2-4
3. **Add spacing**: Use `SizedBox(height: 16-24)` between major elements
4. **Icons matter**: Choose appropriate icons that match the content
5. **Test on device**: Always check how it looks on the actual device/emulator

## Need Help?

If a page has special requirements (forms, complex layouts, etc.), you can always extend the components in `ui_components.dart` or create custom widgets following the same design patterns.
