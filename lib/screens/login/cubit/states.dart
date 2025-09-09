
abstract class LoginStates {}



class LoginInitialSatate extends LoginStates {}

class LoginLoadingSatate extends LoginStates {}

class LoginSuccessSatate extends LoginStates {}

class LoginErrorSatate extends LoginStates {
  final String error ;

  LoginErrorSatate(this.error);
}

class ChangePasswordVisibilitySatate extends LoginStates {}
