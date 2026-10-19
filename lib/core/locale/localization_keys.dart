class LocalizationKeys {
  const LocalizationKeys._();
  static const appName = 'app_name';
  static const welcomeMessage = 'welcome_message';
  static const currentLanguage = 'current_language';
  static const changeLanguage = 'change_language';
  static const english = 'english';
  static const arabic = 'arabic';
  static const changeTheme = 'change_theme';
  static const lightTheme = 'light_theme';
  static const darkTheme = 'dark_theme';

  // Api errors
  static const requestToApiServerWasCancelled = 'request_to_api_server_was_cancelled';
  static const connectionTimeoutWithApiServer = 'connection_timeout_with_api_server';
  static const receiveTimeoutInConnectionWithApiServer = 'receive_timeout_in_connection_with_api_server';
  static const sendTimeoutInConnectionWithApiServer = 'send_timeout_in_connection_with_api_server';
  static const badRequest = 'bad_request';
  static const unauthorized = 'unauthorized';
  static const forbidden = 'forbidden';
  static const notFound = 'not_found';
  static const internalServerError = 'internal_server_error';
  static const badGateway = 'bad_gateway';
  static const validationError = 'validation_error';
  static const tooManyRequests = 'too_many_requests';
  static const serviceUnavailable = 'service_unavailable';
  static const oopsSomethingWentWrong = 'oops_something_went_wrong';
  static const noInternet = 'no_internet';
  static const unexpectedErrorOccurred = 'unexpected_error_occurred';
  static const somethingWentWrong = 'something_went_wrong';
  static const unknownError = 'unknown_error';

  // Validation
  static const required = 'required';
  static const wrongFormat = 'wrong_format';
  static const enterNumberlessThan = 'enter_number_less_than';
  static const emailInvalid = 'email_invalid';
  static const phoneNumberInvalid = 'phone_number_invalid';
  static const passwordMatch = 'password_match';
  static const nameInvalid = 'name_invalid';
  static const checkOtpCode = 'check_otp_code';
}
