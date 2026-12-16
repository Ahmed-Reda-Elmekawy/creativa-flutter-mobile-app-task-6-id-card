import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

void main() => runApp(
      const MaterialApp(
        title: 'Creativa ID Card',
        debugShowCheckedModeBanner: false,
        home: IdCardPage(),
      ),
    );

const _dark = Color(0xFF404042);
const _teal = Color(0xFF7ACAC7);
const _value = Color(0xFF595959);

class IdCardPage extends StatelessWidget {
  const IdCardPage({super.key});

  static const _fields = <(String, String)>[
    ('ID', String.fromEnvironment('CARD_ID', defaultValue: '…')),
    ('DOB', String.fromEnvironment('CARD_DOB', defaultValue: '…')),
    ('Phone', String.fromEnvironment('CARD_PHONE', defaultValue: '…')),
    ('E-mail', String.fromEnvironment('CARD_EMAIL', defaultValue: '…')),
    ('Join', String.fromEnvironment('CARD_JOIN', defaultValue: '…')),
    ('Expire', String.fromEnvironment('CARD_EXPIRE', defaultValue: '…')),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Center(
            child: FittedBox(
              fit: BoxFit.contain,
              child: SizedBox(
                width: 414,
                height: 815,
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _Header(),
                        const SizedBox(
                          height: 108,
                          child: ColoredBox(color: _teal),
                        ),
                        Expanded(child: _details()),
                        const _Footer(),
                        const SizedBox(
                            height: 55, child: ColoredBox(color: _teal)),
                      ],
                    ),
                    const Positioned(
                      left: 0,
                      right: 0,
                      top: 131,
                      child: Center(child: _Portrait()),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );

  Widget _details() => Padding(
        padding: const EdgeInsets.fromLTRB(48, 48, 35, 0),
        child: Column(
          children: [
            const Text.rich(
              TextSpan(
                text:
                    '${String.fromEnvironment('CARD_GIVEN_NAME', defaultValue: 'Your')} ',
                style: TextStyle(fontSize: 29, letterSpacing: 1.5),
                children: [
                  TextSpan(
                    text: String.fromEnvironment(
                      'CARD_FAMILY_NAME',
                      defaultValue: 'Name',
                    ),
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            const Text(
              'Flutter Trainee',
              style: TextStyle(
                color: _teal,
                fontSize: 17,
                letterSpacing: 2,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 28),
            for (final (index, (label, value)) in _fields.indexed) ...[
              if (index == 4) const SizedBox(height: 10),
              _FieldRow(label, value),
            ],
          ],
        ),
      );
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) => const SizedBox(
        height: 172,
        child: ColoredBox(
          color: _dark,
          child: Padding(
            padding: EdgeInsets.only(top: 37),
            child: Column(
              children: [
                Text(
                  'Creativa',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    letterSpacing: 2,
                  ),
                ),
                SizedBox(height: 11),
                Text(
                  'CREATIVA MANSOURA',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    letterSpacing: 1.3,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}

class _Portrait extends StatelessWidget {
  const _Portrait();

  @override
  Widget build(BuildContext context) => Container(
        width: 186,
        height: 186,
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: ClipOval(child: _OptionalPortrait()),
      );
}

class _FieldRow extends StatelessWidget {
  const _FieldRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 33,
        child: Row(
          children: [
            SizedBox(
              width: 101,
              child: Text(
                label,
                style: const TextStyle(
                  color: _teal,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Text(':  ', style: TextStyle(color: _value, fontSize: 18)),
            Expanded(
              child: Text(
                value,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: _value, fontSize: 18),
              ),
            ),
          ],
        ),
      );
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) => Container(
        height: 57,
        padding: const EdgeInsets.symmetric(horizontal: 47),
        color: _dark,
        child: Row(
          children: [
            for (final icon in [
              Icons.alternate_email,
              Icons.facebook,
              Icons.camera_alt_outlined,
            ]) ...[
              CircleAvatar(
                radius: 16,
                backgroundColor: _teal,
                child: Icon(icon, color: Colors.white, size: 17),
              ),
              const SizedBox(width: 10),
            ],
            const SizedBox(width: 14),
            const Flexible(
                child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text('/ creativa',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            letterSpacing: 1)))),
          ],
        ),
      );
}

class _OptionalPortrait extends StatelessWidget {
  const _OptionalPortrait();

  Uint8List? _decode(String data) {
    if (data.isEmpty) return null;
    try {
      return base64Decode(data);
    } on FormatException {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    const placeholder = ColoredBox(
      color: Color(0xFFEAEDED),
      child: Center(
        child: Icon(
          Icons.person_outline,
          size: 90,
          color: Color(0xFF545959),
          semanticLabel: 'Portrait placeholder',
        ),
      ),
    );
    final bytes = _decode(const String.fromEnvironment('CARD_PHOTO_BASE64'));
    return bytes == null
        ? placeholder
        : Image.memory(
            bytes,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => placeholder,
            semanticLabel: 'ID-card portrait',
          );
  }
}
