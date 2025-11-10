import 'package:flutter/material.dart';

/// Modern Card with gradient background
class ModernCard extends StatelessWidget {
  final Widget child;
  final List<Color>? gradientColors;
  final double elevation;
  final EdgeInsets? padding;

  const ModernCard({
    Key? key,
    required this.child,
    this.gradientColors,
    this.elevation = 4,
    this.padding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors ?? [Colors.white, Colors.grey.shade50],
          ),
        ),
        padding: padding ?? const EdgeInsets.all(16),
        child: child,
      ),
    );
  }
}

/// Icon with colored background
class IconWithBackground extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final double padding;

  const IconWithBackground({
    Key? key,
    required this.icon,
    required this.color,
    this.size = 24,
    this.padding = 8,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: color, size: size),
    );
  }
}

/// Modern App Bar with gradient
class ModernSliverAppBar extends StatelessWidget {
  final String title;
  final Color color;
  final double expandedHeight;

  const ModernSliverAppBar({
    Key? key,
    required this.title,
    required this.color,
    this.expandedHeight = 120.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: expandedHeight,
      floating: false,
      pinned: true,
      backgroundColor: color,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
    );
  }
}

/// Info Card with icon and title
class InfoCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String content;
  final List<Color>? gradientColors;

  const InfoCard({
    Key? key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.content,
    this.gradientColors,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ModernCard(
      gradientColors: gradientColors,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconWithBackground(icon: icon, color: iconColor),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// Section Header with icon
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final Color color;

  const SectionHeader({
    Key? key,
    required this.title,
    this.subtitle,
    required this.icon,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color, color.withOpacity(0.8)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Circular Icon Header (for page headers)
class CircularIconHeader extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;

  const CircularIconHeader({
    Key? key,
    required this.icon,
    required this.color,
    this.size = 80,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: size * 0.5,
          color: color,
        ),
      ),
    );
  }
}

/// Contact Row (email/phone)
class ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;
  final Color? iconColor;

  const ContactRow({
    Key? key,
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
    this.iconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: [
            Icon(icon, size: 20, color: iconColor ?? Colors.grey.shade600),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: onTap != null ? Colors.blue.shade700 : Colors.grey.shade800,
                      decoration: onTap != null ? TextDecoration.underline : null,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}

/// Person Card for team members
class PersonCard extends StatelessWidget {
  final String name;
  final String role;
  final String? phone;
  final String? email;
  final String? imageUrl;
  final Color? accentColor;

  const PersonCard({
    Key? key,
    required this.name,
    required this.role,
    this.phone,
    this.email,
    this.imageUrl,
    this.accentColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = accentColor ?? Colors.blue;
    
    return ModernCard(
      elevation: 6,
      gradientColors: [Colors.white, color.withOpacity(0.05)],
      child: Column(
        children: [
          // Image or Avatar
          if (imageUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imageUrl!,
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _buildAvatarPlaceholder(color),
              ),
            )
          else
            _buildAvatarPlaceholder(color),
          
          const SizedBox(height: 16),
          
          // Name
          Text(
            name,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          
          // Role
          Text(
            role,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
          
          if (phone != null || email != null) ...[
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
          ],
          
          // Contact Info
          if (phone != null)
            ContactRow(
              icon: Icons.phone,
              label: 'Telefon',
              value: phone!,
              iconColor: Colors.green,
              onTap: () {
                // TODO: Add phone call functionality
              },
            ),
          
          if (email != null)
            ContactRow(
              icon: Icons.email,
              label: 'E-Mail',
              value: email!,
              iconColor: Colors.blue,
              onTap: () {
                // TODO: Add email functionality
              },
            ),
        ],
      ),
    );
  }

  Widget _buildAvatarPlaceholder(Color color) {
    return Container(
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.withOpacity(0.3), color.withOpacity(0.1)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        Icons.person,
        size: 80,
        color: color.withOpacity(0.5),
      ),
    );
  }
}
