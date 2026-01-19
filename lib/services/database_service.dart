import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../models/kural.dart';
import '../models/comment.dart';
import '../models/message.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get currentUserId => _auth.currentUser?.uid;

  // ==================== USER OPERATIONS ====================

  // Get user profile
  Future<UserModel?> getUserProfile(String uid) async {
    try {
      DocumentSnapshot doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get user profile: ${e.toString()}');
    }
  }

  // Update user profile
  Future<void> updateUserProfile(UserModel user) async {
    try {
      await _firestore.collection('users').doc(user.uid).update(user.toMap());
    } catch (e) {
      throw Exception('Failed to update user profile: ${e.toString()}');
    }
  }

  // Get current user profile stream
  Stream<UserModel?> getCurrentUserStream() {
    if (currentUserId == null) return Stream.value(null);
    
    return _firestore
        .collection('users')
        .doc(currentUserId)
        .snapshots()
        .map((doc) {
      if (doc.exists) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    });
  }

  // ==================== FAVORITES OPERATIONS ====================

  // Add to favorites
  Future<void> addToFavorites(int kuralNumber) async {
    if (currentUserId == null) return;

    try {
      await _firestore.collection('users').doc(currentUserId).update({
        'favoriteKurals': FieldValue.arrayUnion([kuralNumber]),
      });
    } catch (e) {
      throw Exception('Failed to add to favorites: ${e.toString()}');
    }
  }

  // Remove from favorites
  Future<void> removeFromFavorites(int kuralNumber) async {
    if (currentUserId == null) return;

    try {
      await _firestore.collection('users').doc(currentUserId).update({
        'favoriteKurals': FieldValue.arrayRemove([kuralNumber]),
      });
    } catch (e) {
      throw Exception('Failed to remove from favorites: ${e.toString()}');
    }
  }

  // Check if Kural is favorite
  Future<bool> isFavorite(int kuralNumber) async {
    if (currentUserId == null) return false;

    try {
      DocumentSnapshot doc = await _firestore.collection('users').doc(currentUserId).get();
      if (doc.exists) {
        List<dynamic> favorites = doc.get('favoriteKurals') ?? [];
        return favorites.contains(kuralNumber);
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // ==================== KURAL INTERACTIONS ====================

  // Like/Unlike Kural
  Future<void> toggleKuralLike(int kuralNumber) async {
    if (currentUserId == null) return;

    try {
      final kuralRef = _firestore.collection('kurals').doc(kuralNumber.toString());
      final likeRef = kuralRef.collection('likes').doc(currentUserId);

      await _firestore.runTransaction((transaction) async {
        final likeDoc = await transaction.get(likeRef);
        final kuralDoc = await transaction.get(kuralRef);

        if (likeDoc.exists) {
          // Unlike
          transaction.delete(likeRef);
          transaction.update(kuralRef, {
            'likesCount': FieldValue.increment(-1),
          });
        } else {
          // Like
          transaction.set(likeRef, {
            'userId': currentUserId,
            'timestamp': FieldValue.serverTimestamp(),
          });
          
          // Create kural document if it doesn't exist
          if (!kuralDoc.exists) {
            transaction.set(kuralRef, {
              'kuralNumber': kuralNumber,
              'likesCount': 1,
              'commentsCount': 0,
              'sharesCount': 0,
            });
          } else {
            transaction.update(kuralRef, {
              'likesCount': FieldValue.increment(1),
            });
          }
        }
      });
    } catch (e) {
      throw Exception('Failed to toggle like: ${e.toString()}');
    }
  }

  // Get Kural like status
  Future<bool> isKuralLiked(int kuralNumber) async {
    if (currentUserId == null) return false;

    try {
      DocumentSnapshot doc = await _firestore
          .collection('kurals')
          .doc(kuralNumber.toString())
          .collection('likes')
          .doc(currentUserId)
          .get();
      return doc.exists;
    } catch (e) {
      return false;
    }
  }

  // Get Kural stats
  Future<Map<String, int>> getKuralStats(int kuralNumber) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection('kurals')
          .doc(kuralNumber.toString())
          .get();
      
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'likes': data['likesCount'] ?? 0,
          'comments': data['commentsCount'] ?? 0,
          'shares': data['sharesCount'] ?? 0,
        };
      }
      return {'likes': 0, 'comments': 0, 'shares': 0};
    } catch (e) {
      return {'likes': 0, 'comments': 0, 'shares': 0};
    }
  }

  // Increment share count
  Future<void> incrementShareCount(int kuralNumber) async {
    try {
      final kuralRef = _firestore.collection('kurals').doc(kuralNumber.toString());
      
      await _firestore.runTransaction((transaction) async {
        final kuralDoc = await transaction.get(kuralRef);
        
        if (!kuralDoc.exists) {
          transaction.set(kuralRef, {
            'kuralNumber': kuralNumber,
            'likesCount': 0,
            'commentsCount': 0,
            'sharesCount': 1,
          });
        } else {
          transaction.update(kuralRef, {
            'sharesCount': FieldValue.increment(1),
          });
        }
      });
    } catch (e) {
      throw Exception('Failed to increment share count: ${e.toString()}');
    }
  }

  // ==================== COMMENTS OPERATIONS ====================

  // Add comment
  Future<void> addComment(int kuralNumber, String text) async {
    if (currentUserId == null) return;

    try {
      final commentRef = _firestore
          .collection('kurals')
          .doc(kuralNumber.toString())
          .collection('comments')
          .doc();

      final kuralRef = _firestore.collection('kurals').doc(kuralNumber.toString());

      await _firestore.runTransaction((transaction) async {
        // Add comment
        transaction.set(commentRef, {
          'id': commentRef.id,
          'userId': currentUserId,
          'text': text,
          'timestamp': FieldValue.serverTimestamp(),
          'likesCount': 0,
        });

        // Update comments count
        final kuralDoc = await transaction.get(kuralRef);
        if (!kuralDoc.exists) {
          transaction.set(kuralRef, {
            'kuralNumber': kuralNumber,
            'likesCount': 0,
            'commentsCount': 1,
            'sharesCount': 0,
          });
        } else {
          transaction.update(kuralRef, {
            'commentsCount': FieldValue.increment(1),
          });
        }
      });
    } catch (e) {
      throw Exception('Failed to add comment: ${e.toString()}');
    }
  }

  // Get comments for Kural
  Stream<List<Comment>> getKuralComments(int kuralNumber) {
    return _firestore
        .collection('kurals')
        .doc(kuralNumber.toString())
        .collection('comments')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .asyncMap((snapshot) async {
      List<Comment> comments = [];
      
      for (var doc in snapshot.docs) {
        final data = doc.data();
        final userId = data['userId'];
        
        // Get user info
        final userDoc = await _firestore.collection('users').doc(userId).get();
        final userName = userDoc.exists ? userDoc.get('name') : 'Unknown User';
        
        comments.add(Comment(
          id: data['id'],
          userId: userId,
          userName: userName,
          text: data['text'],
          timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
          likes: data['likesCount'] ?? 0,
        ));
      }
      
      return comments;
    });
  }

  // ==================== MESSAGING OPERATIONS ====================

  // Send message
  Future<void> sendMessage({
    required String receiverId,
    required String text,
  }) async {
    if (currentUserId == null) return;

    try {
      final messageRef = _firestore.collection('messages').doc();
      
      await messageRef.set({
        'id': messageRef.id,
        'senderId': currentUserId,
        'receiverId': receiverId,
        'text': text,
        'timestamp': FieldValue.serverTimestamp(),
        'isRead': false,
      });

      // Update conversation
      await _updateConversation(currentUserId!, receiverId, text);
    } catch (e) {
      throw Exception('Failed to send message: ${e.toString()}');
    }
  }

  // Get messages between users
  Stream<List<Message>> getMessages(String otherUserId) {
    if (currentUserId == null) return Stream.value([]);

    return _firestore
        .collection('messages')
        .where('senderId', whereIn: [currentUserId, otherUserId])
        .where('receiverId', whereIn: [currentUserId, otherUserId])
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return Message(
          id: data['id'],
          senderId: data['senderId'],
          receiverId: data['receiverId'],
          text: data['text'],
          timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
          isRead: data['isRead'] ?? false,
        );
      }).toList();
    });
  }

  // Get conversations
  Stream<List<Conversation>> getConversations() {
    if (currentUserId == null) return Stream.value([]);

    return _firestore
        .collection('conversations')
        .where('participants', arrayContains: currentUserId)
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .asyncMap((snapshot) async {
      List<Conversation> conversations = [];
      
      for (var doc in snapshot.docs) {
        final data = doc.data();
        final participants = List<String>.from(data['participants']);
        final otherUserId = participants.firstWhere((id) => id != currentUserId);
        
        // Get other user info
        final userDoc = await _firestore.collection('users').doc(otherUserId).get();
        final userName = userDoc.exists ? userDoc.get('name') : 'Unknown User';
        
        conversations.add(Conversation(
          id: otherUserId,
          userName: userName,
          lastMessage: data['lastMessage'],
          lastMessageTime: (data['lastMessageTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
          unreadCount: data['unreadCount_$currentUserId'] ?? 0,
        ));
      }
      
      return conversations;
    });
  }

  // Update conversation
  Future<void> _updateConversation(String senderId, String receiverId, String lastMessage) async {
    final conversationId = _getConversationId(senderId, receiverId);
    
    await _firestore.collection('conversations').doc(conversationId).set({
      'participants': [senderId, receiverId],
      'lastMessage': lastMessage,
      'lastMessageTime': FieldValue.serverTimestamp(),
      'unreadCount_$receiverId': FieldValue.increment(1),
    }, SetOptions(merge: true));
  }

  // Generate conversation ID
  String _getConversationId(String userId1, String userId2) {
    List<String> ids = [userId1, userId2];
    ids.sort();
    return ids.join('_');
  }

  // ==================== STATS OPERATIONS ====================

  // Update user stats
  Future<void> updateUserStats({
    int? kuralsRead,
    int? timeSpent,
    int? reelsWatched,
    int? memesCreated,
    int? blogPostsRead,
  }) async {
    if (currentUserId == null) return;

    try {
      Map<String, dynamic> updates = {};
      
      if (kuralsRead != null) {
        updates['totalKuralsRead'] = FieldValue.increment(kuralsRead);
      }
      if (timeSpent != null) {
        updates['totalTimeSpent'] = FieldValue.increment(timeSpent);
      }
      
      if (updates.isNotEmpty) {
        await _firestore.collection('users').doc(currentUserId).update(updates);
      }
    } catch (e) {
      throw Exception('Failed to update stats: ${e.toString()}');
    }
  }

  // Update streak
  Future<void> updateStreak(int newStreak) async {
    if (currentUserId == null) return;

    try {
      await _firestore.collection('users').doc(currentUserId).update({
        'currentStreak': newStreak,
        'longestStreak': FieldValue.increment(newStreak > 0 ? 1 : 0),
      });
    } catch (e) {
      throw Exception('Failed to update streak: ${e.toString()}');
    }
  }

  // ==================== SEARCH OPERATIONS ====================

  // Search users
  Future<List<UserModel>> searchUsers(String query) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('users')
          .where('name', isGreaterThanOrEqualTo: query)
          .where('name', isLessThanOrEqualTo: query + '\uf8ff')
          .limit(20)
          .get();

      return snapshot.docs.map((doc) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      throw Exception('Failed to search users: ${e.toString()}');
    }
  }
}