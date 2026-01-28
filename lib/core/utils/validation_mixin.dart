mixin ValidationMixin {
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return "L'e-mail est requis";
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegExp.hasMatch(value)) return "Veuillez entrer un e-mail valide";
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return "Le mot de passe est requis";
    if (value.length < 8) return "Minimum 8 caractères";
    return null;
  }
}