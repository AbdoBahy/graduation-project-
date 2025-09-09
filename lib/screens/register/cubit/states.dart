abstract class RegisterStates {}

class RegisterInitialSatate extends RegisterStates {}

class RegisterLoadingSatate extends RegisterStates {}

class RegisterSuccessSatate extends RegisterStates {}

class RegisterErrorSatate extends RegisterStates {
  final String error;

  RegisterErrorSatate(this.error);
}

class ChangePasswordVisibilitySatate extends RegisterStates {}
