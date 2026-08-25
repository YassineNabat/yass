library auth_service;

import 'dart:async';
import 'package:flutter/foundation.dart';
import 'dart:math';
import 'package:yass/models/user_model.dart';

/// Simple in-memory authentication service.
/// Replace with real backend / Firebase integration as needed.
class AuthService extends ChangeNotifier {
	User? _user;
	final Map<String, String> _credentials = {}; // email -> password (in-memory)

	User? get currentUser => _user;

	bool get isSignedIn => _user != null;

	/// Simulates sign up. Returns true on success, false if email already exists.
	Future<bool> signUp({
		required String name,
		required String email,
		required String password,
		String role = 'client',
	}) async {
		await Future.delayed(const Duration(milliseconds: 300));
		if (_credentials.containsKey(email)) return false;

		_credentials[email] = password;
		final id = _generateId();
		_user = User(id: id, name: name, email: email, role: role);
		notifyListeners();
		return true;
	}

	/// Simulates sign in. Returns true on success.
	Future<bool> signIn({required String email, required String password}) async {
		await Future.delayed(const Duration(milliseconds: 250));
		final stored = _credentials[email];
		if (stored == null) return false;
		if (stored != password) return false;

		// restore a simple user representation
		_user = User(id: _generateId(), name: email.split('@').first, email: email);
		notifyListeners();
		return true;
	}

	Future<void> signOut() async {
		await Future.delayed(const Duration(milliseconds: 100));
		_user = null;
		notifyListeners();
	}

	/// Update current user's profile locally.
	void updateProfile({String? name, String? avatarUrl}) {
		if (_user == null) return;
		_user = _user!.copyWith(name: name, avatarUrl: avatarUrl);
		notifyListeners();
	}

	/// Helper for tests or debug: seed a user and credentials.
	void seedUser({required String email, required String password, String? name}) {
		_credentials[email] = password;
		_user = User(id: _generateId(), name: name ?? email.split('@').first, email: email);
		notifyListeners();
	}

	String _generateId() {
		final rnd = Random();
		return DateTime.now().millisecondsSinceEpoch.toString() + '-' + (rnd.nextInt(1 << 32)).toString();
	}
}

