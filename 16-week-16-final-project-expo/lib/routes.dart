class AppRoutes {
  static const login = '/login';
  static const home = '/';
  static const announcement = '/pengumuman/:id';
  static const notes = '/notes';
  static const chat = '/chat';
  static const monitoring = '/monitoring';
  static const security = '/security';
  static const expo = '/expo';

  static String announcementDetail(String id) => '/pengumuman/$id';
}
