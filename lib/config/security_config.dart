class SecurityConfig {
  // Password requirements
  static const int minPasswordLength = 8;
  static const bool requireUppercase = true;
  static const bool requireLowercase = true;
  static const bool requireNumbers = true;
  static const bool requireSpecialChars = false;

  // Session management
  static const Duration sessionTimeout = Duration(hours: 24);
  static const Duration refreshTokenExpiry = Duration(days: 30);

  // Rate limiting
  static const int maxLoginAttempts = 5;
  static const Duration loginCooldown = Duration(minutes: 15);

  // Data encryption
  static const String encryptionAlgorithm = 'AES-256-GCM';
  
  // API Security
  static const Duration apiTimeout = Duration(seconds: 30);
  static const int maxRetries = 3;

  // Firestore Security Rules (to be applied in Firebase Console)
  static const String firestoreRules = '''
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can only access their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Kurals collection is read-only for all authenticated users
    match /kurals/{kuralId} {
      allow read: if request.auth != null;
      allow write: if false; // Only admin can write
      
      // Likes subcollection
      match /likes/{likeId} {
        allow read, write: if request.auth != null;
      }
      
      // Comments subcollection
      match /comments/{commentId} {
        allow read: if request.auth != null;
        allow create: if request.auth != null && 
                     request.auth.uid == resource.data.userId;
        allow update, delete: if request.auth != null && 
                              request.auth.uid == resource.data.userId;
      }
    }
    
    // Messages - users can only access their own conversations
    match /messages/{messageId} {
      allow read, write: if request.auth != null && 
                        (request.auth.uid == resource.data.senderId || 
                         request.auth.uid == resource.data.receiverId);
    }
    
    // Conversations - users can only access their own conversations
    match /conversations/{conversationId} {
      allow read, write: if request.auth != null && 
                        request.auth.uid in resource.data.participants;
    }
    
    // Admin-only collections
    match /admin/{document=**} {
      allow read, write: if request.auth != null && 
                        request.auth.token.admin == true;
    }
  }
}
''';

  // Firebase Storage Security Rules
  static const String storageRules = '''
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    // User profile images
    match /profile_images/{userId}/{allPaths=**} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && 
                   request.auth.uid == userId &&
                   request.resource.size < 5 * 1024 * 1024 && // 5MB limit
                   request.resource.contentType.matches('image/.*');
    }
    
    // Meme images
    match /memes/{userId}/{allPaths=**} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && 
                   request.auth.uid == userId &&
                   request.resource.size < 2 * 1024 * 1024; // 2MB limit
    }
    
    // Public assets (read-only)
    match /assets/{allPaths=**} {
      allow read: if true;
      allow write: if false;
    }
  }
}
''';

  // Input validation patterns
  static const Map<String, String> validationPatterns = {
    'email': r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    'name': r'^[a-zA-Z\s]{2,50}$',
    'bio': r'^.{0,500}$',
    'kuralNumber': r'^[1-9]\d{0,3}$', // 1-9999
  };

  // Sanitization rules
  static String sanitizeInput(String input) {
    return input
        .trim()
        .replaceAll(RegExp(r'<[^>]*>'), '') // Remove HTML tags
        .replaceAll(RegExp(r'[<>&"\'`]'), '') // Remove dangerous chars
        .substring(0, input.length > 1000 ? 1000 : input.length); // Limit length
  }

  // Password validation
  static bool isValidPassword(String password) {
    if (password.length < minPasswordLength) return false;
    if (requireUppercase && !RegExp(r'[A-Z]').hasMatch(password)) return false;
    if (requireLowercase && !RegExp(r'[a-z]').hasMatch(password)) return false;
    if (requireNumbers && !RegExp(r'[0-9]').hasMatch(password)) return false;
    if (requireSpecialChars && !RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) return false;
    return true;
  }

  // Email validation
  static bool isValidEmail(String email) {
    return RegExp(validationPatterns['email']!).hasMatch(email);
  }

  // Content moderation keywords (basic)
  static const List<String> bannedWords = [
    'spam', 'abuse', 'hate', 'violence', 'inappropriate'
    // Add more as needed
  ];

  // Check if content contains banned words
  static bool containsBannedContent(String content) {
    final lowerContent = content.toLowerCase();
    return bannedWords.any((word) => lowerContent.contains(word));
  }

  // Rate limiting configuration
  static const Map<String, Map<String, dynamic>> rateLimits = {
    'login': {'maxAttempts': 5, 'windowMinutes': 15},
    'signup': {'maxAttempts': 3, 'windowMinutes': 60},
    'comment': {'maxAttempts': 10, 'windowMinutes': 1},
    'message': {'maxAttempts': 50, 'windowMinutes': 1},
    'like': {'maxAttempts': 100, 'windowMinutes': 1},
  };

  // Error messages
  static const Map<String, String> errorMessages = {
    'weak_password': 'Password must be at least 8 characters with uppercase, lowercase, and number',
    'invalid_email': 'Please enter a valid email address',
    'email_in_use': 'An account already exists with this email',
    'user_not_found': 'No account found with this email',
    'wrong_password': 'Incorrect password',
    'too_many_requests': 'Too many attempts. Please try again later',
    'network_error': 'Network error. Please check your connection',
    'server_error': 'Server error. Please try again later',
    'unauthorized': 'You are not authorized to perform this action',
    'content_banned': 'Content contains inappropriate language',
    'file_too_large': 'File size exceeds the maximum limit',
    'invalid_file_type': 'Invalid file type',
  };

  // Privacy settings
  static const Map<String, dynamic> privacyDefaults = {
    'profileVisible': true,
    'showActivity': true,
    'allowMessages': true,
    'showFavorites': false,
    'dataCollection': true,
    'analyticsEnabled': true,
  };

  // GDPR compliance settings
  static const Map<String, String> gdprSettings = {
    'dataRetentionDays': '365',
    'anonymizationDelay': '30',
    'exportFormat': 'json',
    'deletionConfirmation': 'required',
  };
}