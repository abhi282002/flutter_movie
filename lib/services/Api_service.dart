// lib/services/api_service.dart

import 'dart:convert';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:http/http.dart' as http;
import 'package:mycard/models/booking_model.dart';
import 'package:mycard/models/booking_with_movie.dart';
import 'package:mycard/models/movie_model.dart';
import 'package:mycard/models/slot_model.dart';
import 'package:mycard/storage/storage_services.dart';
import '../models/user_model.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final _storage = StorageService();

  // Replace with your Node.js backend URL
  static const String baseUrl = 'http://192.168.1.243:3000';

  // Get headers with authentication token
  Future<Map<String, String>> _getHeaders({bool includeAuth = true}) async {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (includeAuth) {
      final token = _storage.getToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }

  // Handle API response
  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      final errorBody = jsonDecode(response.body);
      throw ApiException(
        statusCode: response.statusCode,
        message: errorBody['message'] ?? 'An error occurred',
      );
    }
  }

  Future<List<BookingWithMovie>> getBookingHistory() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/booking/all'),
        headers: await _getHeaders(includeAuth: true),
      );

      final data = jsonDecode(response.body);

      print(data);

      return (data['bookings'] as List)
          .map((e) => BookingWithMovie.fromJson(e))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<BookingWithMovie> getSingleBooking(String bookingId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/booking/$bookingId'),
        headers: await _getHeaders(includeAuth: true),
      );

      final data = jsonDecode(response.body);

      print(data);

      return BookingWithMovie.fromJson(data['booking']);
    } catch (e) {
      rethrow;
    }
  }

  Future<ApiResponse> cancelBooking(String bookingId) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/booking/cancel/$bookingId'),
        headers: await _getHeaders(includeAuth: true),
      );

      final data = _handleResponse(response);

      return ApiResponse(success: data['success'], message: data['message']);
    } catch (e) {
      rethrow;
    }
  }

  // Sign Up
  Future<AuthResponse> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/users/register'),
        headers: await _getHeaders(includeAuth: false),
        body: jsonEncode({'name': name, 'email': email, 'password': password}),
      );

      final data = _handleResponse(response);
      return AuthResponse.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }

  // Sign In
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/users/login'),
        headers: await _getHeaders(includeAuth: false),
        body: jsonEncode({'email': email, 'password': password}),
      );

      final data = _handleResponse(response);
      return AuthResponse.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Movie>> getAllMovies() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/movies/all'),
        headers: await _getHeaders(includeAuth: false),
      );

      final data = _handleResponse(response);
      return (data['movies'] as List).map((e) => Movie.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  // Forgot Password
  Future<Map<String, dynamic>> forgotPassword({required String email}) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/forgot-password'),
        headers: await _getHeaders(includeAuth: false),
        body: jsonEncode({'email': email}),
      );

      return _handleResponse(response);
    } catch (e) {
      rethrow;
    }
  }

  Future<User> getUserProfile() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users/me'),
        headers: await _getHeaders(includeAuth: true),
      );

      final data = _handleResponse(response);
      return User.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }

  // Reset Password
  Future<Map<String, dynamic>> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/reset-password'),
        headers: await _getHeaders(includeAuth: false),
        body: jsonEncode({'token': token, 'newPassword': newPassword}),
      );

      return _handleResponse(response);
    } catch (e) {
      rethrow;
    }
  }

  // Update User Profile
  Future<Map<String, dynamic>> updateProfile({
    String? firstName,
    String? lastName,
    String? profileImage,
  }) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/user/profile'),
        headers: await _getHeaders(),
        body: jsonEncode({
          if (firstName != null) 'firstName': firstName,
          if (lastName != null) 'lastName': lastName,
          if (profileImage != null) 'profileImage': profileImage,
        }),
      );

      return _handleResponse(response);
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, List<SlotModel>>> getSlots(int movieId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/slot/details/$movieId'),
        headers: await _getHeaders(includeAuth: false),
      );

      // ✅ Use your existing handler
      final Map<String, dynamic> slotsJson = _handleResponse(response);

      final Map<String, List<SlotModel>> finalResponse = {};

      slotsJson.forEach((date, value) {
        finalResponse[date] = (value as List)
            .map((e) => SlotModel.fromJson(e))
            .toList();
      });

      return finalResponse;
    } catch (e) {
      rethrow;
    }
  }

  // movie_id: number;
  //     hall_id: number;
  //     booking_date: string;
  //     slot_time_id: number;

  Future<List<BookingModel>> getBookedSeats(
    int movie_id,
    int hall_id,
    String booking_date,
    int slot_time_id,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/booking/selected'),
        headers: await _getHeaders(includeAuth: true),
        body: jsonEncode({
          'movie_id': movie_id,
          'hall_id': hall_id,
          'booking_date': booking_date,
          'slot_time_id': slot_time_id,
        }),
      );

      final data = _handleResponse(response);

      print(data);

      final List bookingsList = data['bookings'];

      return bookingsList
          .map((e) => BookingModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  // {
  //   "movie_id": 1,
  //   "hall_id": 2,
  //   "slot_time_id": 1,
  //   "booking_date": "2026-02-20",
  //   "seat_numbers": "A5,A6",
  //   "seats_booked": 2,
  //   "total_amount" : 750
  // }

  Future<ConfirmedBookingModel> bookTicket(
    int movie_id,
    int hall_id,
    int slot_time_id,
    String booking_date,
    String seat_numbers,
    int seats_booked,
    int total_amount,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/booking/book'),
        headers: await _getHeaders(includeAuth: true),
        body: jsonEncode({
          'movie_id': movie_id,
          'hall_id': hall_id,
          'slot_time_id': slot_time_id,
          'booking_date': booking_date,
          'seat_numbers': seat_numbers,
          'seats_booked': seats_booked,
          'total_amount': total_amount,
        }),
      );

      final data = _handleResponse(response);

      print(data);

      return ConfirmedBookingModel.fromJson(data['data']);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> confirmPaymentTicket(String bookingId) async {
    final response = await http.put(
      Uri.parse('$baseUrl/booking/confirm/$bookingId'),
      headers: await _getHeaders(includeAuth: true),
      body: jsonEncode({
        "booking_status": "confirmed", // 🔥 send this
      }),
    );

    print("StatusCode: ${response.statusCode}");
    print("Body: ${response.body}");

    final data = _handleResponse(response);

    return data['success'] == true;
  }

  // Sign Out (optional: if backend has logout endpoint)
  Future<void> signOut() async {
    try {
      await http.post(
        Uri.parse('$baseUrl/auth/signout'),
        headers: await _getHeaders(),
      );
    } catch (e) {
      // Continue with local logout even if API call fails
    } finally {
      await _storage.clearAuthData();
    }
  }
}

// Custom exception class
class ApiException implements Exception {
  final int statusCode;
  final String message;

  ApiException({required this.statusCode, required this.message});

  @override
  String toString() => message;
}

class ApiResponse<T> {
  final T? data;
  final bool success;
  final String message;

  ApiResponse({this.data, this.success = false, this.message = ''});
}
