class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email manzilni kiriting";
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return "Noto'g'ri email shakli";
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Parolni kiriting";
    }
    if (value.length < 6) {
      return "Parol kamida 6 ta belgidan iborat bo'lishi kerak";
    }
    final hasUppercase = RegExp(r'[A-Z]');
    final hasDigits = RegExp(r'[0-9]');
    
    if (!hasUppercase.hasMatch(value)) {
      return "Parolda kamida 1 ta katta harf bo'lishi kerak (O'rtacha/Qiyin)";
    }
    if (!hasDigits.hasMatch(value)) {
      return "Parolda kamida 1 ta raqam bo'lishi kerak";
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return "Parolni tasdiqlang";
    }
    if (value != password) {
      return "Parollar bir xil emas";
    }
    return null;
  }

  static String translateAuthError(String errorCode) {
    switch (errorCode) {
      case 'user-not-found':
        return "Bunday email manziliga ega foydalanuvchi topilmadi";
      case 'wrong-password':
      case 'invalid-credential':
        return "Email yoki parol noto'g me'yorda kiritildi";
      case 'email-already-in-use':
        return "Ushbu email manzili allaqachon ro'yxatdan o'tgan";
      case 'weak-password':
        return "Parol judayam zaif";
      case 'invalid-email':
        return "Email Formati noto'g'ri";
      case 'network-request-failed':
        return "Internet aloqasi mavjud emas";
      default:
        return "Tizimda xatolik yuz berdi. Qayta urinib ko'ring";
    }
  }
}
