import 'app_locale.dart';

class AppStrings {
  AppStrings._();

  // ─── Helper ─────────────────────────────────────────
  static String _get({
    required String en,
    required String uz,
    required String ru,
  }) {
    final lang = AppLocale.currentLocale.value.languageCode;
    switch (lang) {
      case 'uz':
        return uz;
      case 'ru':
        return ru;
      default:
        return en;
    }
  }

  // ─── App ────────────────────────────────────────────
  static String get appName => _get(
    en: 'Universal Shop',
    uz: 'Universal Do\'kon',
    ru: 'Универсальный Магазин',
  );

  // ─── Home ───────────────────────────────────────────
  static String get home => _get(
    en: 'Home',
    uz: 'Bosh sahifa',
    ru: 'Главная',
  );

  static String get featured => _get(
    en: 'Featured',
    uz: 'Tavsiya etilgan',
    ru: 'Рекомендуемые',
  );

  static String get mostPopular => _get(
    en: 'Most Popular',
    uz: 'Eng mashhur',
    ru: 'Популярные',
  );

  static String get seeAll => _get(
    en: 'See All',
    uz: 'Hammasini ko\'rish',
    ru: 'Смотреть все',
  );

  static String get searchHere => _get(
    en: 'Search here',
    uz: 'Qidirish...',
    ru: 'Поиск...',
  );

  static String get bannerTitle => _get(
    en: 'Get Winter Discount',
    uz: 'Qishki chegirma oling',
    ru: 'Получите зимнюю скидку',
  );

  static String get bannerSubtitle => _get(
    en: '20% Off',
    uz: '20% Chegirma',
    ru: '20% Скидка',
  );

  static String get bannerDesc => _get(
    en: 'For Children',
    uz: 'Bolalar uchun',
    ru: 'Для детей',
  );

  // ─── Products ───────────────────────────────────────
  static String get products => _get(
    en: 'Products',
    uz: 'Mahsulotlar',
    ru: 'Товары',
  );

  static String get description => _get(
    en: 'Description',
    uz: 'Tavsif',
    ru: 'Описание',
  );

  static String get size => _get(
    en: 'Size',
    uz: 'O\'lcham',
    ru: 'Размер',
  );

  static String get buyNow => _get(
    en: 'Buy Now',
    uz: 'Hozir sotib ol',
    ru: 'Купить сейчас',
  );

  static String get addToCart => _get(
    en: 'Add to Cart',
    uz: 'Savatga qo\'shish',
    ru: 'В корзину',
  );

  // ─── Search ─────────────────────────────────────────
  static String get search => _get(
    en: 'Search',
    uz: 'Qidirish',
    ru: 'Поиск',
  );

  static String get resultsFor => _get(
    en: 'Results for',
    uz: 'Natijalar:',
    ru: 'Результаты для',
  );

  static String get resultsFound => _get(
    en: 'Results Found',
    uz: 'ta natija topildi',
    ru: 'Результатов найдено',
  );

  static String get filter => _get(
    en: 'Filter',
    uz: 'Filtr',
    ru: 'Фильтр',
  );

  static String get applyFilter => _get(
    en: 'Apply Filter',
    uz: 'Filtrlash',
    ru: 'Применить фильтр',
  );

  static String get gender => _get(
    en: 'Gender',
    uz: 'Jinsi',
    ru: 'Пол',
  );

  static String get brand => _get(
    en: 'Brand',
    uz: 'Brend',
    ru: 'Бренд',
  );

  static String get priceRange => _get(
    en: 'Price Range',
    uz: 'Narx oralig\'i',
    ru: 'Диапазон цен',
  );

  static String get color => _get(
    en: 'Color',
    uz: 'Rang',
    ru: 'Цвет',
  );

  static String get all => _get(
    en: 'All',
    uz: 'Hammasi',
    ru: 'Все',
  );

  static String get men => _get(
    en: 'Men',
    uz: 'Erkaklar',
    ru: 'Мужчины',
  );

  static String get women => _get(
    en: 'Women',
    uz: 'Ayollar',
    ru: 'Женщины',
  );

  static String get anotherOption => _get(
    en: 'Another option',
    uz: 'Boshqa variant',
    ru: 'Другой вариант',
  );

  // ─── Cart ───────────────────────────────────────────
  static String get cart => _get(
    en: 'Cart',
    uz: 'Savat',
    ru: 'Корзина',
  );

  static String get orderSummary => _get(
    en: 'Order Summary',
    uz: 'Buyurtma xulosasi',
    ru: 'Итог заказа',
  );

  static String get items => _get(
    en: 'Items',
    uz: 'Mahsulotlar',
    ru: 'Товары',
  );

  static String get subtotal => _get(
    en: 'Subtotal',
    uz: 'Jami',
    ru: 'Итого',
  );

  static String get discount => _get(
    en: 'Discount',
    uz: 'Chegirma',
    ru: 'Скидка',
  );

  static String get deliveryCharges => _get(
    en: 'Delivery Charges',
    uz: 'Yetkazib berish',
    ru: 'Доставка',
  );

  static String get total => _get(
    en: 'Total',
    uz: 'Umumiy',
    ru: 'Всего',
  );

  static String get checkOut => _get(
    en: 'Check Out',
    uz: 'Buyurtma berish',
    ru: 'Оформить заказ',
  );

  // ─── Checkout ───────────────────────────────────────
  static String get choosePaymentMethod => _get(
    en: 'Choose payment method',
    uz: 'To\'lov usulini tanlang',
    ru: 'Выберите способ оплаты',
  );

  static String get paypal => 'Paypal';

  static String get creditCard => _get(
    en: 'Credit Card',
    uz: 'Kredit karta',
    ru: 'Кредитная карта',
  );

  static String get cash => _get(
    en: 'Cash',
    uz: 'Naqd pul',
    ru: 'Наличные',
  );

  static String get addNewPaymentMethod => _get(
    en: 'Add new payment method',
    uz: 'Yangi to\'lov usuli qo\'shish',
    ru: 'Добавить способ оплаты',
  );

  // ─── Orders ─────────────────────────────────────────
  static String get orders => _get(
    en: 'Orders',
    uz: 'Buyurtmalar',
    ru: 'Заказы',
  );

  static String get active => _get(
    en: 'Active',
    uz: 'Faol',
    ru: 'Активные',
  );

  static String get completed => _get(
    en: 'Completed',
    uz: 'Bajarilgan',
    ru: 'Завершённые',
  );

  static String get cancel => _get(
    en: 'Cancel',
    uz: 'Bekor qilingan',
    ru: 'Отменённые',
  );

  static String get trackOrder => _get(
    en: 'Track Order',
    uz: 'Kuzatish',
    ru: 'Отследить',
  );

  // ─── Profile ────────────────────────────────────────
  static String get profile => _get(
    en: 'Profile',
    uz: 'Profil',
    ru: 'Профиль',
  );

  static String get setting => _get(
    en: 'Setting',
    uz: 'Sozlamalar',
    ru: 'Настройки',
  );

  static String get contact => _get(
    en: 'Contact',
    uz: 'Aloqa',
    ru: 'Контакты',
  );

  static String get shareApp => _get(
    en: 'Share App',
    uz: 'Ilovani ulashish',
    ru: 'Поделиться',
  );

  static String get help => _get(
    en: 'Help',
    uz: 'Yordam',
    ru: 'Помощь',
  );

  static String get signOut => _get(
    en: 'Sign Out',
    uz: 'Chiqish',
    ru: 'Выйти',
  );

  // ─── Settings ───────────────────────────────────────
  static String get settings => _get(
    en: 'Settings',
    uz: 'Sozlamalar',
    ru: 'Настройки',
  );

  static String get account => _get(
    en: 'Account',
    uz: 'Hisob',
    ru: 'Аккаунт',
  );

  static String get notification => _get(
    en: 'Notification',
    uz: 'Bildirishnoma',
    ru: 'Уведомления',
  );

  static String get language => _get(
    en: 'Language',
    uz: 'Til',
    ru: 'Язык',
  );

  static String get privacy => _get(
    en: 'Privacy',
    uz: 'Maxfiylik',
    ru: 'Конфиденциальность',
  );

  static String get helpCenter => _get(
    en: 'Help Center',
    uz: 'Yordam markazi',
    ru: 'Центр помощи',
  );

  static String get aboutUs => _get(
    en: 'About us',
    uz: 'Biz haqimizda',
    ru: 'О нас',
  );

  static String get english => _get(
    en: 'English',
    uz: 'English',
    ru: 'English',
  );
}