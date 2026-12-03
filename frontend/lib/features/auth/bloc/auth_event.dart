import 'package:equatable/equatable.dart';

sealed class AuthEvent extends Equatable {
const AuthEvent();

@override
List<Object?> get props => [];
 }

 final class AuthCheckRequested extends AuthEvent { 
    const AuthCheckRequested();
    }
 

final class AuthLoginRequested extends AuthEvent {

const AuthLoginRequested({
required this.mobileNumberOrEmail, required this.password
});
final String mobileNumberOrEmail;
final String password;

@override
List<Object?> get props => [mobileNumberOrEmail, password];
}

final class AuthRegisterRequested extends AuthEvent {

const AuthRegisterRequested({
required this.mobileNumber, required this.password
});
final String mobileNumber;
final String password;

@override
List<Object?> get props => [mobileNumber, password];
}

final class AuthLogoutRequested extends AuthEvent { 
const AuthLogoutRequested();
}

