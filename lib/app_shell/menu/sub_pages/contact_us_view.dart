import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islam786/Config/Colors/app_colors.dart';
import 'package:zi_core/zi_core_io.dart';

const _contactEmail = 'muhammadhassanappconsole@gmail.com';
const _contactPhone = '+923204660490';
const _whatsAppPhone = '923204660490';

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ZiScaffoldB(
      backgroundColor: ZiColors.background,
      appBar: ZiAppBarB(title: 'Contact Us', centerTitle: true,),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: ZiColors.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                  child: const Icon(
                    Icons.support_agent_rounded,
                    color: AppColors.primary,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 14),
                Text('How can we help?', style: ZiTypoStyles.titleLg),
                const SizedBox(height: 6),
                Text(
                  'Get in touch with the Islam101 app team.',
                  style: ZiTypoStyles.bodyMd,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _ContactOption(
            icon: Icons.email_outlined,
            title: 'Email us',
            subtitle: _contactEmail,
            onTap: () => _openContact(
              context,
              Uri(
                scheme: 'mailto',
                path: _contactEmail,
                queryParameters: {'subject': 'Islam101 App Support'},
              ),
            ),
          ),
          const SizedBox(height: 12),
          _ContactOption(
            icon: Icons.phone_outlined,
            title: 'Call us',
            subtitle: _contactPhone,
            onTap: () =>
                _openContact(context, Uri(scheme: 'tel', path: _contactPhone)),
          ),
          const SizedBox(height: 12),
          _ContactOption(
            icon: Icons.chat_outlined,
            title: 'WhatsApp',
            subtitle: _contactPhone,
            onTap: () => _openContact(
              context,
              Uri.https('wa.me', '/$_whatsAppPhone', {
                'text': 'Assalamu alaikum, I need help with the Islam101 app.',
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactOption extends StatelessWidget {
  const _ContactOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ZiColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 26),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: ZiTypoStyles.titleSm),
                    const SizedBox(height: 4),
                    Text(subtitle, style: ZiTypoStyles.bodyMd),
                  ],
                ),
              ),
              const Icon(Icons.open_in_new_rounded, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> _openContact(BuildContext context, Uri uri) async {
  try {
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No app is available to open this link.')),
      );
    }
  } on PlatformException catch (error) {
    debugPrint('Unable to open contact link $uri: $error');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open this contact option.')),
      );
    }
  }
}
