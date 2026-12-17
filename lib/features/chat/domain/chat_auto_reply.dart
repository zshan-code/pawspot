/// Scripted demo replies. This lives in the domain layer so the rules can be
/// unit tested with no database, timer or widget tree.
///
/// Only the seeded demo people reply: a real account created on the device is
/// never impersonated. The repository stays the single writer; this class only
/// chooses text and a delay.
abstract final class ChatAutoReply {
  static const Duration minDelay = Duration(milliseconds: 1500);
  static const Duration maxDelay = Duration(milliseconds: 3000);

  static final List<_Rule> _rules = [
    _Rule(
      RegExp(
        r'\b(price|cost|costs|pkr|rupees|budget|discount|negotiat\w*|rate|'
        r'how much|pay|payment)\b',
        caseSensitive: false,
      ),
      'Thanks for asking. I am open to a fair offer, and I would rather this '
      'go to the right home than hold out for the highest price. What did '
      'you have in mind?',
    ),
    _Rule(
      RegExp(
        r'\b(available|availability|when|time|timing|tomorrow|today|weekend|'
        r'morning|evening|afternoon|schedule|free)\b',
        caseSensitive: false,
      ),
      'I can usually make time in the evening after 6pm, and weekends are '
      'flexible. Tell me what suits you and I will work around it.',
    ),
    _Rule(
      RegExp(
        r'\b(where|location|meet|meeting|address|area|city|visit|come|pick|'
        r'collect|drop)\b',
        caseSensitive: false,
      ),
      'I am happy to meet somewhere nearby and public first. Share the area '
      'that works for you and we can pick a spot.',
    ),
    _Rule(
      RegExp(
        r'\b(care|dates?|days?|week|feed|feeding|walk|walks|look after|sit|'
        r'stay|holiday|travel|routine)\b',
        caseSensitive: false,
      ),
      'Those dates should work for me. I can follow the routine you '
      'described, and I will send a short update each day so you are not '
      'left wondering.',
    ),
    _Rule(
      RegExp(
        r'\b(thank|thanks|thank you|shukriya|appreciate)\b',
        caseSensitive: false,
      ),
      'You are very welcome. Message me whenever you need anything else.',
    ),
    _Rule(
      RegExp(r'\b(hi|hello|hey|salam|assalam|aoa)\b', caseSensitive: false),
      'Hello! Thanks for reaching out. Tell me a little more about what you '
      'need and I will help however I can.',
    ),
  ];

  static const String fallback =
      'Thanks for the message. I will get back to you shortly. If it helps, '
      'share the dates, your area or a budget and I can answer more directly.';

  /// Picks the first matching keyword rule, then a polite generic reply.
  static String replyFor(String incoming) {
    final text = incoming.trim();
    if (text.isEmpty) return fallback;
    for (final rule in _rules) {
      if (rule.pattern.hasMatch(text)) return rule.reply;
    }
    return fallback;
  }

  /// A stable delay between 1.5s and 3s, so the typing indicator feels human
  /// without any randomness that would make tests flaky.
  static Duration delayFor(String incoming) {
    final span = maxDelay.inMilliseconds - minDelay.inMilliseconds;
    final offset = incoming.trim().hashCode.abs() % (span + 1);
    return Duration(milliseconds: minDelay.inMilliseconds + offset);
  }
}

/// Test seam for the typing delay. Widget tests inject a zero-delay version so
/// the suite never actually waits.
abstract class AutoReplyScheduler {
  Future<void> wait(Duration duration);
}

class DelayedAutoReplyScheduler implements AutoReplyScheduler {
  const DelayedAutoReplyScheduler();

  @override
  Future<void> wait(Duration duration) => Future<void>.delayed(duration);
}

class _Rule {
  const _Rule(this.pattern, this.reply);

  final RegExp pattern;
  final String reply;
}
