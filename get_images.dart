import 'dart:io';

const images = {
  'login_bg': 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=1200&q=80&fm=jpg',
  'paneer_tikka': 'https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=500&q=80&fm=jpg',
  'veg_biryani': 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=500&q=80&fm=jpg',
  'dal_makhani': 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=500&q=80&fm=jpg',
  'butter_chicken': 'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?w=500&q=80&fm=jpg',
  'chole_bhature': 'https://images.unsplash.com/photo-1626132647523-66f5bf380027?w=500&q=80&fm=jpg',
  'veg_burger': 'https://images.unsplash.com/photo-1550547660-d9450f859349?w=500&q=80&fm=jpg',
  'chicken_burger': 'https://images.unsplash.com/photo-1606131731446-5568d87113aa?w=500&q=80&fm=jpg',
  'cheese_burger': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500&q=80&fm=jpg',
  'spicy_paneer': 'https://images.unsplash.com/photo-1520072959219-c595dc870360?w=500&q=80&fm=jpg',
  'double_patty': 'https://images.unsplash.com/photo-1586816001966-79b736744398?w=500&q=80&fm=jpg',
  'french_fries': 'https://images.unsplash.com/photo-1576107232684-1279f390859f?w=500&q=80&fm=jpg',
  'peri_peri_fries': 'https://images.unsplash.com/photo-1541592106381-b31e9677c0e5?w=500&q=80&fm=jpg',
  'garlic_bread': 'https://images.unsplash.com/photo-1761344788266-5f6957aeea33?w=500&q=80&fm=jpg',
  'onion_rings': 'https://images.unsplash.com/photo-1639024471283-03518883512d?w=500&q=80&fm=jpg',
  'chicken_nuggets': 'https://images.unsplash.com/photo-1562967914-608f82629710?w=500&q=80&fm=jpg',
  'loaded_nachos': 'https://images.unsplash.com/photo-1513456852971-30c0b8199d4d?w=500&q=80&fm=jpg',
  'fresh_lime_soda': 'https://images.unsplash.com/photo-1634976245495-443328555f70?w=500&q=80&fm=jpg',
  'virgin_mojito': 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=500&q=80&fm=jpg',
};

Future<void> main() async {
  Directory('assets/images').createSync(recursive: true);
  final client = HttpClient();
  Directory('assets/fonts').createSync(recursive: true);
  const base = 'https://raw.githubusercontent.com/google/fonts/main/ofl';
  const fonts = {'DMSans': '$base/dmsans/DMSans%5Bopsz,wght%5D.ttf', 'Playfair': '$base/playfairdisplay/PlayfairDisplay%5Bwght%5D.ttf'};
  for (final f in fonts.entries) {
    try {
      final res = await (await client.getUrl(Uri.parse(f.value))).close();
      if (res.statusCode != 200) throw 'status ${res.statusCode}';
      await res.pipe(File('assets/fonts/${f.key}.ttf').openWrite());
      print('Saved ${f.key}.ttf');
    } catch (error) {
      print('FAILED ${f.key}: $error');
    }
  }
  for (final e in images.entries) {
    try {
      final res = await (await client.getUrl(Uri.parse(e.value))).close();
      if (res.statusCode != 200) throw 'status ${res.statusCode}';
      await res.pipe(File('assets/images/${e.key}.jpg').openWrite());
      print('Saved ${e.key}.jpg');
    } catch (error) {
      print('FAILED ${e.key}: $error');
    }
  }
  client.close();
}