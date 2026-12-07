import 'dart:math';

import 'package:flutter/material.dart';

void main() => runApp(const QuoteApp());

// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

class Quote {
  final String text;
  final String author;

  const Quote(this.text, this.author);

  /// True when the quote is written in Arabic (used for RTL layout and sizing).
  bool get isArabic => RegExp(r'[؀-ۿ]').hasMatch(text);
}

const List<Quote> quotes = [
  // ----- English quotes (15) -----
  Quote('The only way to do great work is to love what you do.', 'Steve Jobs'),
  Quote('Believe you can and you\'re halfway there.', 'Theodore Roosevelt'),
  Quote('It always seems impossible until it\'s done.', 'Nelson Mandela'),
  Quote('The future belongs to those who believe in the beauty of their dreams.',
      'Eleanor Roosevelt'),
  Quote('The best way to predict the future is to create it.', 'Peter Drucker'),
  Quote('Do what you can, with what you have, where you are.',
      'Theodore Roosevelt'),
  Quote('In the middle of difficulty lies opportunity.', 'Albert Einstein'),
  Quote('Act as if what you do makes a difference. It does.', 'William James'),
  Quote('Start where you are. Use what you have. Do what you can.',
      'Arthur Ashe'),
  Quote('A journey of a thousand miles begins with a single step.', 'Lao Tzu'),
  Quote('Keep your face always toward the sunshine, and shadows will fall behind you.',
      'Walt Whitman'),
  Quote('Our greatest glory is not in never falling, but in rising every time we fall.',
      'Confucius'),
  Quote('The secret of getting ahead is getting started.', 'Mark Twain'),
  Quote('Don\'t watch the clock; do what it does. Keep going.', 'Sam Levenson'),
  Quote('The only limit to our realization of tomorrow is our doubts of today.',
      'Franklin D. Roosevelt'),

  // ----- Arabic quotes (15) -----
  Quote('على قدر أهل العزم تأتي العزائم، وتأتي على قدر الكرام المكارم.',
      'المتنبي'),
  Quote('إذا غامرت في شرف مروم، فلا تقنع بما دون النجوم.', 'المتنبي'),
  Quote('وإذا كانت النفوس كباراً، تعبت في مرادها الأجسام.', 'المتنبي'),
  Quote('ومن يتهيب صعود الجبال، يعش أبد الدهر بين الحفر.',
      'أبو القاسم الشابي'),
  Quote('إذا الشعب يوماً أراد الحياة، فلا بد أن يستجيب القدر.',
      'أبو القاسم الشابي'),
  Quote('وما نيل المطالب بالتمني، ولكن تؤخذ الدنيا غلابا.', 'أحمد شوقي'),
  Quote('كن جميلاً ترى الوجود جميلاً.', 'إيليا أبو ماضي'),
  Quote('قيمة كل امرئ ما يحسنه.', 'علي بن أبي طالب'),
  Quote('الصبر صبران: صبر على ما تكره، وصبر عما تحب.', 'علي بن أبي طالب'),
  Quote('حاسبوا أنفسكم قبل أن تحاسبوا.', 'عمر بن الخطاب'),
  Quote('دع الأيام تفعل ما تشاء، وطب نفساً إذا حكم القضاء.',
      'الإمام الشافعي'),
  Quote('الخوف لا يمنع الموت، لكنه يمنع الحياة.', 'نجيب محفوظ'),
  Quote('أنا أقرأ لأن حياة واحدة لا تكفيني.', 'عباس محمود العقاد'),
  Quote('على هذه الأرض ما يستحق الحياة.', 'محمود درويش'),
  Quote('لا تمت قبل أن تكون نداً.', 'غسان كنفاني'),
];

// ---------------------------------------------------------------------------
// App
// ---------------------------------------------------------------------------

class QuoteApp extends StatelessWidget {
  const QuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Random Quote Generator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5B4B8A)),
      ),
      home: const QuoteScreen(),
    );
  }
}

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  final Random _random = Random();
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    // Show a random quote as soon as the app opens.
    _currentIndex = _random.nextInt(quotes.length);
  }

  /// Picks a new index that is guaranteed to differ from the current one.
  void _showNewQuote() {
    final offset = 1 + _random.nextInt(quotes.length - 1);
    setState(() {
      _currentIndex = (_currentIndex + offset) % quotes.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final quote = quotes[_currentIndex];

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF3F3470), Color(0xFF7B5EA7), Color(0xFFE8A6C8)],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Scale typography with the available width.
              final width = constraints.maxWidth;
              final quoteSize = (width * 0.06).clamp(22.0, 36.0);
              final authorSize = (width * 0.04).clamp(15.0, 22.0);

              return Center(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 640),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _QuoteCard(
                          quote: quote,
                          quoteSize: quoteSize,
                          authorSize: authorSize,
                        ),
                        const SizedBox(height: 32),
                        _NewQuoteButton(onPressed: _showNewQuote),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Widgets
// ---------------------------------------------------------------------------

class _QuoteCard extends StatelessWidget {
  const _QuoteCard({
    required this.quote,
    required this.quoteSize,
    required this.authorSize,
  });

  final Quote quote;
  final double quoteSize;
  final double authorSize;

  @override
  Widget build(BuildContext context) {
    final isArabic = quote.isArabic;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 30,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        switchInCurve: Curves.easeIn,
        switchOutCurve: Curves.easeOut,
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
        child: Directionality(
          // Arabic quotes are laid out right-to-left, English left-to-right.
          textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
          // The key tells AnimatedSwitcher that the content has changed.
          key: ValueKey<String>(quote.text),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.format_quote_rounded,
                  size: 44, color: Color(0xFF7B5EA7)),
              const SizedBox(height: 12),
              Text(
                quote.text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isArabic ? quoteSize + 2 : quoteSize,
                  height: isArabic ? 1.7 : 1.4,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF2B2540),
                  // Serif fallback applies to English text only.
                  fontFamilyFallback:
                      isArabic ? null : const ['Georgia', 'serif'],
                ),
              ),
              const SizedBox(height: 24),
              Container(
                width: 48,
                height: 3,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8A6C8),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '— ${quote.author}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isArabic ? authorSize + 1 : authorSize,
                  // Italic and letter spacing are skipped for Arabic because
                  // they break the connected letter shapes.
                  fontStyle: isArabic ? FontStyle.normal : FontStyle.italic,
                  letterSpacing: isArabic ? 0 : 0.5,
                  color: const Color(0xFF6B6485),
                  fontFamilyFallback:
                      isArabic ? null : const ['Georgia', 'serif'],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NewQuoteButton extends StatelessWidget {
  const _NewQuoteButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.refresh_rounded),
      label: const Text('New Quote'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF3F3470),
        elevation: 8,
        shadowColor: Colors.black45,
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
        ),
        textStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
