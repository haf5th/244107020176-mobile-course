class AppRoutes {
  static const login = '/login';
  static const home = '/';
  static const announcement = '/pengumuman/:id';
  static const notes = '/notes';
  static const chat = '/chat';
  static const security = '/security';

  static String announcementDetail(String id) => '/pengumuman/$id';
}
