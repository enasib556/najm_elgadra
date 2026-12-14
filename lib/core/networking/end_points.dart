/// Najm HR mobile API (`/api/v1`). Every route answers
/// `{success, message, code?, data | errors}`.
abstract final class EndPoints {
  static const String baseUrl = 'https://nejm-live.cusmohub.store/api/v1/';

  // session
  static const String login = 'auth/login';
  static const String me = 'auth/me';
  static const String changePassword = 'auth/change-password';
  static const String forgotPassword = 'auth/forgot-password';
  static const String resetPassword = 'auth/reset-password';
  static const String logout = 'auth/logout';

  // home & profile
  static const String home = 'me/home';
  static const String profile = 'me/profile';
  static const String avatar = 'me/avatar';
  static const String projects = 'me/projects';
  static const String schedule = 'me/schedule';

  // punching
  static const String punchContext = 'me/punch/context';
  static const String punchIn = 'me/punch/in';
  static const String punchOut = 'me/punch/out';
  static const String attendance = 'me/attendance';

  // requests
  static const String requests = 'me/requests';
  static String request(String id) => 'me/requests/$id';
  static String cancelRequest(String id) => 'me/requests/$id/cancel';
  static const String leave = 'me/requests/leave';
  static const String correction = 'me/requests/correction';
  static const String device = 'me/requests/device';
  static const String other = 'me/requests/other';
  static const String manual = 'me/requests/manual';
  static const String extras = 'me/requests/extras';
  static const String safety = 'me/requests/safety';

  // field work
  static const String safetyCatalog = 'me/safety/catalog';
  static const String rentals = 'me/rentals';
  static const String rentalAttendance = 'me/rentals/attendance';
  static String stopRental(String id) => 'me/rentals/$id/stop';
  static const String equipment = 'me/equipment';
  static const String assignEquipment = 'me/equipment/assign';
  static String equipmentStatus(String id) => 'me/equipment/$id/status';
  static String releaseEquipment(String id) => 'me/equipment/$id/release';

  // team, inbox, custody, notifications
  static const String team = 'me/team';
  static const String inbox = 'me/inbox';
  static const String sentMessages = 'me/messages';
  static String sentReply(String id) => 'me/messages/$id/reply';
  static String message(String id) => 'me/inbox/$id';
  static String reply(String id) => 'me/inbox/$id/reply';
  static const String custody = 'me/custody';
  static const String documents = 'me/documents';
  static const String notifications = 'me/notifications';
  static String readNotification(String id) => 'me/notifications/$id/read';
  static const String readAllNotifications = 'me/notifications/read-all';
  static const String pushToken = 'me/device/push-token';
  static const String uploads = 'uploads';
}
