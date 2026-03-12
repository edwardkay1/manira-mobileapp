class AppInfo {
  static const name = 'Manira';
  static const bundleId = 'store.manira.app';
  static const domain = 'manira.store';
  static const country = 'Uganda';
  static const currency = 'UGX';
  static const supportPhone = '+256746838046';
  static const adminEmail = 'admin@manira.store';
}

class Cloudinary {
  static const cloudName = 'dxiqehmdz';
  static const uploadPreset = 'manira_products';
  static const uploadUrl =
      'https://api.cloudinary.com/v1_1/$cloudName/image/upload';
}

class MarzPay {
  static const baseUrl = 'https://api.marzpay.com/v1';
  static const apiKey = 'YOUR_MARZPAY_API_KEY';
  static const chargeEndpoint = '$baseUrl/charge';
  static const proMonthlyUGX = 50000.0;
}

class AppCategories {
  static const all = [
    'phones & tablets',
    'laptops & computers',
    'tvs & audio gear',
    'cameras & photography',
    'gaming & consoles',
    "men's fashion",
    "women's fashion",
    'watches & accessories',
    'beauty & personal care',
    'home appliances',
    'kitchenware',
    'furniture & decor',
    'auto parts & tools',
    'baby & kids',
    'sports & fitness',
    'solar & power backup',
    'other items',
  ];

  static const icons = <String, String>{
    'phones & tablets': '📱',
    'laptops & computers': '💻',
    'tvs & audio gear': '📺',
    'cameras & photography': '📷',
    'gaming & consoles': '🎮',
    "men's fashion": '👔',
    "women's fashion": '👗',
    'watches & accessories': '⌚',
    'beauty & personal care': '💄',
    'home appliances': '🏠',
    'kitchenware': '🍳',
    'furniture & decor': '🛋',
    'auto parts & tools': '🔧',
    'baby & kids': '🍼',
    'sports & fitness': '⚽',
    'solar & power backup': '☀',
    'other items': '📦',
  };
}
