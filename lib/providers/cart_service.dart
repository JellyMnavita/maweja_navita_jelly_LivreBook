import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/cart_item_model.dart';

class CartService {
  final _db = FirebaseFirestore.instance;

  Future<void> addToCart(String userId, CartItemModel item) async {
    final docRef = _db.collection('users').doc(userId).collection('cart').doc(item.bookId);
    final doc = await docRef.get();
    
    if (doc.exists) {
      final existingItem = CartItemModel.fromMap(doc.data()!);
      final updatedItem = CartItemModel(
        bookId: item.bookId,
        title: item.title,
        price: item.price,
        quantity: existingItem.quantity + item.quantity,
        imageUrl: item.imageUrl,
      );
      await docRef.set(updatedItem.toMap());
    } else {
      await docRef.set(item.toMap());
    }
  }

  Stream<List<CartItemModel>> getCart(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('cart')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => CartItemModel.fromMap(doc.data()))
            .toList());
  }

  Future<void> removeFromCart(String userId, String bookId) async {
    await _db.collection('users').doc(userId).collection('cart').doc(bookId).delete();
  }

  Future<void> clearCart(String userId) async {
    final batch = _db.batch();
    final cartDocs = await _db.collection('users').doc(userId).collection('cart').get();
    
    for (var doc in cartDocs.docs) {
      batch.delete(doc.reference);
    }
    
    await batch.commit();
  }
}
