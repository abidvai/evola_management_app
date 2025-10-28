/// App EndPoints

class ApiEndPoints {
  ApiEndPoints._();

  // sign in
  static final String signIn = '/auth/sign-in';
  static final String verifyCodeForgotPass = '/auth/verify-reset-code';

  // Sign up
  static final String signup = '/auth/sign-up';
  static final String verifyEmailSignup = '/auth/verify-email';
  static final String resendCode = '/auth/resend-verification-code';

  // forgot password
  static final String enterEmail = '/auth/forgot-password';
  static final String resetPass = '/auth/reset-password';

  // profile
  static final fetchProfile = '/user/retrieve';
  static final uploadImage = '/user/upload-profile-photo';
}
