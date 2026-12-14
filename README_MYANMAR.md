# BoAungDin One Page Website

Domain: boaungdin.com
Brand: BoAungDin — Technology & Solar Solutions
Design: Modern Dark, Myanmar + English, responsive single page.

## Included sections
- Hero / Home
- Software Development
- Mobile App Development
- Website Development
- Solar Products & Installation
- About / Why BoAungDin
- Contact

## Run in VS Code
Install Flutter SDK and the Flutter/Dart VS Code extensions, then open this folder.

```bash
flutter pub get
flutter config --enable-web
flutter create . --platforms web
flutter run -d chrome
```

## Edit before publishing
In `lib/data/site_content.dart`, replace:
- Email address
- Phone number
- Facebook URL
- Telegram URL
- Service copy, if needed

Current contact details are placeholders. The photos are sample remote Unsplash images. Replace them with your own authorized service/product photos for production; optimize them as WebP and place them in `web/assets/images/` for reliable loading.

## Build
```bash
flutter build web --release
```
The deployable website is in `build/web`.

## Cloudflare Pages
For first deployment:
1. Build locally.
2. Cloudflare Dashboard -> Workers & Pages -> Create -> Pages -> Direct Upload.
3. Upload the `build/web` output.
4. Add `boaungdin.com` under Custom Domains.
5. Follow Cloudflare DNS instructions and wait for SSL activation.

For automatic deployment later, store source in GitHub and set up a build pipeline that installs Flutter, runs `flutter build web --release`, then deploys `build/web`. Flutter SDK is not guaranteed to be preinstalled in the default Pages build environment.

## Important
The contact buttons open email/social links. This starter does not yet save enquiry form submissions; add a backend or trusted form service if you need a working enquiry form.
