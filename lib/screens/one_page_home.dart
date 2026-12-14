import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/site_content.dart';
import '../theme/brand_theme.dart';
import '../widgets/section_heading.dart';

class OnePageHome extends StatefulWidget {
  const OnePageHome({super.key});
  @override
  State<OnePageHome> createState() => _OnePageHomeState();
}

class _OnePageHomeState extends State<OnePageHome> {
  final Map<String, GlobalKey> keys = {
    for (final s in ['Home', 'Services', 'About', 'Contact']) s: GlobalKey(),
  };
  bool mm = false;

  void go(String name) {
    final ctx = keys[name]?.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic, alignment: .04);
    }
  }

  Future<void> openUrl(String value) async {
    await launchUrl(Uri.parse(value), mode: LaunchMode.externalApplication);
  }

  Future<void> email() async {
    await launchUrl(Uri(scheme: 'mailto', path: SiteContent.email,
      queryParameters: {'subject': 'BoAungDin service enquiry'}));
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, c) {
    final wide = c.maxWidth >= 850;
    final pad = wide ? 64.0 : 22.0;
    return Scaffold(body: Column(children: [
      header(wide),
      Expanded(child: SingleChildScrollView(child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [hero(wide, pad), services(pad), about(pad), contact(pad), footer(pad)],
      ))),
    ]));
  });

  Widget header(bool wide) {
    final items = [
      ('Home', mm ? 'ပင်မ' : 'Home'),
      ('Services', mm ? 'ဝန်ဆောင်မှုများ' : 'Services'),
      ('About', mm ? 'အကြောင်း' : 'About'),
      ('Contact', mm ? 'ဆက်သွယ်ရန်' : 'Contact'),
    ];
    return Container(
      padding: EdgeInsets.symmetric(horizontal: wide ? 58 : 18, vertical: 14),
      decoration: BoxDecoration(color: BrandTheme.bg,
        border: Border(bottom: BorderSide(color: Colors.white.withOpacity(.07)))),
      child: Row(children: [
        Container(width: 42, height: 42,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(13),
            gradient: const LinearGradient(colors: [BrandTheme.purple, BrandTheme.cyan])),
          alignment: Alignment.center,
          child: const Text('B', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900))),
        const SizedBox(width: 10),
        const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('BoAungDin', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900)),
          Text('TECHNOLOGY • SOLAR', style: TextStyle(fontSize: 8, color: BrandTheme.cyan, letterSpacing: 1.4)),
        ]),
        const Spacer(),
        if (wide) ...items.map((e) => TextButton(
          onPressed: () => go(e.$1),
          child: Text(e.$2, style: const TextStyle(color: BrandTheme.muted)),
        )) else PopupMenuButton<String>(
          icon: const Icon(Icons.menu_rounded),
          onSelected: go,
          itemBuilder: (_) => items.map((e) => PopupMenuItem(value: e.$1, child: Text(e.$2))).toList(),
        ),
        const SizedBox(width: 7),
        OutlinedButton(onPressed: () => setState(() => mm = !mm),
          child: Text(mm ? 'EN' : 'မြန်မာ')),
      ]),
    );
  }

  Widget hero(bool wide, double pad) {
    final text = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
        decoration: BoxDecoration(color: BrandTheme.cyan.withOpacity(.1),
          borderRadius: BorderRadius.circular(30), border: Border.all(color: BrandTheme.cyan.withOpacity(.25))),
        child: Text(mm ? 'နည်းပညာ • ဆော့ဖ်ဝဲလ် • ဆိုလာ' : 'TECHNOLOGY • SOFTWARE • SOLAR',
          style: const TextStyle(color: BrandTheme.cyan, fontSize: 10, letterSpacing: 1.4, fontWeight: FontWeight.w800))),
      const SizedBox(height: 24),
      Text(mm ? 'နည်းပညာဖြင့်\nပိုမိုကောင်းမွန်သော\nအနာဂတ်ကို တည်ဆောက်မယ်။'
        : 'Building better\nsolutions through\ntechnology.',
        style: TextStyle(fontSize: wide ? 55 : 40, fontWeight: FontWeight.w900, height: 1.1, letterSpacing: -1.2)),
      const SizedBox(height: 18),
      Text(mm ? SiteContent.introMm : SiteContent.introEn,
        style: const TextStyle(color: BrandTheme.muted, fontSize: 16, height: 1.8)),
      const SizedBox(height: 26),
      Wrap(spacing: 12, runSpacing: 12, children: [
        FilledButton(onPressed: () => go('Services'),
          style: FilledButton.styleFrom(backgroundColor: BrandTheme.purple, padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 16)),
          child: Text(mm ? 'ဝန်ဆောင်မှုများကြည့်ရန်' : 'Explore Services')),
        OutlinedButton(onPressed: () => go('Contact'),
          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 16)),
          child: Text(mm ? 'ဆက်သွယ်ရန်' : 'Contact Us')),
      ]),
    ]);

    final photo = ClipRRect(borderRadius: BorderRadius.circular(26), child: Stack(children: [
      Image.network('https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=1200&q=85',
        height: 380, width: double.infinity, fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => imageFallback(Icons.business_rounded, 380)),
      Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [Colors.transparent, BrandTheme.bg.withOpacity(.85)])))),
      const Positioned(left: 22, bottom: 22,
        child: Text('Smart • Reliable • Practical', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800))),
    ]));

    return Container(key: keys['Home'],
      padding: EdgeInsets.fromLTRB(pad, 72, pad, 78),
      decoration: const BoxDecoration(gradient: LinearGradient(
        begin: Alignment.topRight, end: Alignment.bottomLeft,
        colors: [Color(0xFF172347), BrandTheme.bg, BrandTheme.bg])),
      child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1200),
        child: wide
          ? Row(children: [Expanded(flex: 6, child: text), const SizedBox(width: 46), Expanded(flex: 5, child: photo)])
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [text, const SizedBox(height: 35), photo]),
      )),
    );
  }

  Widget services(double pad) => Container(key: keys['Services'],
    padding: EdgeInsets.symmetric(horizontal: pad, vertical: 76),
    child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1200),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHeading(eyebrow: '01 / OUR SERVICES',
          title: mm ? 'ကျွန်ုပ်တို့၏ ဝန်ဆောင်မှုများ' : 'What We Do',
          subtitle: mm
            ? 'လုပ်ငန်းနှင့် နေအိမ်များအတွက် နည်းပညာနှင့် စွမ်းအင်ဆိုင်ရာ ဝန်ဆောင်မှုများကို တစ်နေရာတည်းတွင် ရယူနိုင်ပါသည်။'
            : 'Digital development and solar energy services for individuals, homes and businesses.'),
        const SizedBox(height: 28),
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth >= 900 ? 2 : 1;
          return Wrap(spacing: 18, runSpacing: 18,
            children: SiteContent.services.map((s) => SizedBox(
              width: (c.maxWidth - (cols - 1) * 18) / cols,
              child: serviceCard(s),
            )).toList());
        }),
      ]),
    )),
  );

  Widget serviceCard(ServiceItem s) {
    final title = mm ? s.titleMm : s.titleEn;
    final desc = mm ? s.descMm : s.descEn;
    final bullets = mm ? s.bulletsMm : s.bulletsEn;
    return Container(
      decoration: BoxDecoration(color: BrandTheme.surface, borderRadius: BorderRadius.circular(21),
        border: Border.all(color: Colors.white.withOpacity(.07))),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(height: 190, width: double.infinity,
          child: Image.network(s.image, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => imageFallback(
              s.id == 'solar' ? Icons.solar_power_rounded :
              s.id == 'mobile' ? Icons.phone_android_rounded :
              s.id == 'website' ? Icons.language_rounded : Icons.code_rounded, 190))),
        Padding(padding: const EdgeInsets.all(22), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          Text(desc, style: const TextStyle(color: BrandTheme.muted, height: 1.65)),
          const SizedBox(height: 14),
          ...bullets.map((b) => Padding(padding: const EdgeInsets.only(bottom: 8),
            child: Row(children: [
              const Icon(Icons.check_circle_rounded, color: BrandTheme.green, size: 16),
              const SizedBox(width: 9),
              Expanded(child: Text(b, style: const TextStyle(fontSize: 13))),
            ]))),
          const SizedBox(height: 8),
          TextButton.icon(onPressed: () => go('Contact'),
            icon: const Icon(Icons.arrow_forward_rounded, size: 17),
            label: Text(mm ? 'စုံစမ်းမေးမြန်းရန်' : 'Enquire Now')),
        ])),
      ]),
    );
  }

  Widget about(double pad) => Container(key: keys['About'], color: const Color(0xFF0D1526),
    padding: EdgeInsets.symmetric(horizontal: pad, vertical: 74),
    child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1200),
      child: LayoutBuilder(builder: (context, c) {
        final copy = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SectionHeading(eyebrow: '02 / WHY BOAUNGDIN',
            title: mm ? 'ယုံကြည်စိတ်ချရသော ဖြေရှင်းချက်များ' : 'A Practical Partner for Progress',
            subtitle: mm
              ? 'Customer တစ်ဦးချင်းစီ၏ လိုအပ်ချက်ကို နားလည်ပြီး လက်တွေ့အသုံးဝင်သော နည်းပညာနှင့် စွမ်းအင်ဖြေရှင်းချက်များ ပေးအပ်ရန် ရည်ရွယ်ပါသည်။'
              : 'We focus on understanding each customer’s needs and delivering useful, practical solutions.'),
          const SizedBox(height: 20),
          ...(mm ? SiteContent.reasonsMm : SiteContent.reasonsEn).map((r) => Padding(
            padding: const EdgeInsets.only(bottom: 13),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.verified_rounded, color: BrandTheme.cyan, size: 19),
              const SizedBox(width: 10),
              Expanded(child: Text(r, style: const TextStyle(height: 1.5))),
            ]))),
        ]);
        if (c.maxWidth < 760) return copy;
        return Row(children: [
          Expanded(flex: 6, child: copy), const SizedBox(width: 45),
          Expanded(flex: 5, child: ClipRRect(borderRadius: BorderRadius.circular(22),
            child: Image.network('https://images.unsplash.com/photo-1497366754035-f200968a6e72?w=1200&q=85',
              height: 300, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => imageFallback(Icons.handshake_rounded, 300)))),
        ]);
      }),
    )),
  );

  Widget contact(double pad) => Container(key: keys['Contact'],
    padding: EdgeInsets.symmetric(horizontal: pad, vertical: 76),
    child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1000),
      child: Container(padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(25),
          gradient: const LinearGradient(colors: [Color(0xFF25265B), Color(0xFF123344)]),
          border: Border.all(color: Colors.white.withOpacity(.1))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(mm ? 'သင့် Project အတွက် ဆွေးနွေးကြရအောင်။' : 'Let’s discuss your next project.',
            style: const TextStyle(fontSize: 29, fontWeight: FontWeight.w900, height: 1.2)),
          const SizedBox(height: 12),
          Text(mm
            ? 'Software၊ Mobile App၊ Website သို့မဟုတ် Solar System တပ်ဆင်မှုအတွက် အသေးစိတ်စုံစမ်းနိုင်ပါတယ်။'
            : 'Talk to us about software, mobile apps, websites or solar installation.',
            style: const TextStyle(color: BrandTheme.muted, height: 1.7)),
          const SizedBox(height: 22),
          Wrap(spacing: 10, runSpacing: 10, children: [
            FilledButton.icon(onPressed: email, icon: const Icon(Icons.mail_outline),
              label: Text(mm ? 'Email ပို့ရန်' : 'Email Us'),
              style: FilledButton.styleFrom(backgroundColor: BrandTheme.purple, padding: const EdgeInsets.all(15))),
            OutlinedButton.icon(onPressed: () => openUrl(SiteContent.facebookUrl),
              icon: const Icon(Icons.facebook), label: const Text('Facebook')),
            OutlinedButton.icon(onPressed: () => openUrl(SiteContent.telegramUrl),
              icon: const Icon(Icons.send_rounded), label: const Text('Telegram')),
          ]),
          const SizedBox(height: 18),
          Text('${SiteContent.email}  •  ${SiteContent.phone}',
            style: const TextStyle(color: BrandTheme.muted, fontSize: 12)),
        ]),
      ),
    )),
  );

  Widget footer(double pad) => Container(
    padding: EdgeInsets.fromLTRB(pad, 24, pad, 30),
    decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.white.withOpacity(.07)))),
    child: const Center(child: Text('© 2026 BoAungDin. Technology & Solar Solutions.',
      style: TextStyle(color: BrandTheme.muted, fontSize: 12))),
  );

  Widget imageFallback(IconData icon, double height) => Container(
    height: height, color: BrandTheme.surface2,
    alignment: Alignment.center, child: Icon(icon, size: 58, color: BrandTheme.cyan),
  );
}
