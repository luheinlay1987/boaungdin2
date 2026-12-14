class ServiceItem {
  final String id, titleEn, titleMm, descEn, descMm, image;
  final List<String> bulletsEn, bulletsMm;
  const ServiceItem({
    required this.id, required this.titleEn, required this.titleMm,
    required this.descEn, required this.descMm, required this.image,
    required this.bulletsEn, required this.bulletsMm,
  });
}

class SiteContent {
  static const introEn =
    'We build digital products and deliver practical solar solutions for homes and businesses.';
  static const introMm =
    'အိမ်သုံး၊ လုပ်ငန်းသုံးအတွက် Digital နည်းပညာဝန်ဆောင်မှုများနှင့် လက်တွေ့အသုံးဝင်သော ဆိုလာစနစ်များကို ဝန်ဆောင်မှုပေးပါသည်။';

  static const services = <ServiceItem>[
    ServiceItem(
      id: 'software',
      titleEn: 'Software Development',
      titleMm: 'ဆော့ဖ်ဝဲလ် ရေးဆွဲခြင်း',
      descEn: 'Custom software and business systems designed around your business needs.',
      descMm: 'လုပ်ငန်းလိုအပ်ချက်နှင့် ကိုက်ညီသော ကိုယ်ပိုင်ဆော့ဖ်ဝဲလ်နှင့် စီမံခန့်ခွဲမှုစနစ်များ။',
      image: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=1200&q=85',
      bulletsEn: ['Custom business software', 'Management systems', 'Workflow automation'],
      bulletsMm: ['လုပ်ငန်းသုံး Software', 'စီမံခန့်ခွဲမှုစနစ်', 'လုပ်ငန်းစဉ် အလိုအလျောက်စနစ်'],
    ),
    ServiceItem(
      id: 'mobile',
      titleEn: 'Mobile App Development',
      titleMm: 'Mobile App ရေးဆွဲခြင်း',
      descEn: 'Modern Android and cross-platform applications with user-friendly experiences.',
      descMm: 'အသုံးပြုရလွယ်ကူပြီး ခေတ်မီသော Android နှင့် Cross-platform Mobile Application များ။',
      image: 'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=1200&q=85',
      bulletsEn: ['Android applications', 'Flutter applications', 'Business & customer apps'],
      bulletsMm: ['Android Application', 'Flutter Application', 'လုပ်ငန်းသုံး App များ'],
    ),
    ServiceItem(
      id: 'website',
      titleEn: 'Website Development',
      titleMm: 'Website ရေးဆွဲခြင်း',
      descEn: 'Responsive websites and dashboards to help your business grow online.',
      descMm: 'လုပ်ငန်းတိုးတက်ရေးအတွက် ဖုန်း၊ Tablet၊ ကွန်ပျူတာနှင့် ကိုက်ညီသော Website များ။',
      image: 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=1200&q=85',
      bulletsEn: ['Business websites', 'E-commerce websites', 'Web dashboards'],
      bulletsMm: ['လုပ်ငန်း Website', 'Online အရောင်းဆိုင်', 'Web Dashboard'],
    ),
    ServiceItem(
      id: 'solar',
      titleEn: 'Solar Products & Installation',
      titleMm: 'ဆိုလာပစ္စည်း ရောင်းချတပ်ဆင်ခြင်း',
      descEn: 'Solar equipment supply, system planning and installation for homes and businesses.',
      descMm: 'အိမ်သုံး၊ လုပ်ငန်းသုံး ဆိုလာပစ္စည်းများ ရောင်းချခြင်း၊ စနစ်တွက်ချက်ခြင်းနှင့် တပ်ဆင်ပေးခြင်း။',
      image: 'https://images.unsplash.com/photo-1509391366360-2e959784a276?w=1200&q=85',
      bulletsEn: ['Solar panels & inverters', 'Battery systems', 'Installation & maintenance'],
      bulletsMm: ['Solar Panel နှင့် Inverter', 'Battery စနစ်များ', 'တပ်ဆင်ခြင်းနှင့် ပြုပြင်ထိန်းသိမ်းခြင်း'],
    ),
  ];

  static const reasonsEn = [
    'Practical solutions based on real requirements',
    'Clear communication from planning to delivery',
    'Technology and engineering under one roof',
  ];
  static const reasonsMm = [
    'အမှန်တကယ်လိုအပ်ချက်အပေါ် အခြေခံသော ဖြေရှင်းချက်များ',
    'အစီအစဉ်ရေးဆွဲခြင်းမှ အပ်နှံခြင်းအထိ ရှင်းလင်းသော ဆက်သွယ်မှု',
    'နည်းပညာနှင့် အင်ဂျင်နီယာဝန်ဆောင်မှု တစ်နေရာတည်းတွင်',
  ];

  // Replace these sample contact details before publishing.
  static const email = 'hello@boaungdin.com';
  static const phone = '+95 9 XXX XXX XXX';
  static const facebookUrl = 'https://www.facebook.com/';
  static const telegramUrl = 'https://t.me/';
}
