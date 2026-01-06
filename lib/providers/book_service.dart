import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/book_model.dart';

class BookService {
  final _db = FirebaseFirestore.instance;
  final _collection = 'books';

  Future<void> addBook(BookModel book) async {
    await _db.collection(_collection).add(book.toMap());
  }

  Stream<List<BookModel>> getAllBooks() {
    return _db.collection(_collection).snapshots().map(
      (snapshot) => snapshot.docs
          .map((doc) => BookModel.fromMap(doc.id, doc.data()))
          .toList(),
    );
  }

  Stream<List<BookModel>> getMyBooks(String userId) {
    return _db
        .collection(_collection)
        .where('ownerId', isEqualTo: userId)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => BookModel.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> updateBook(String id, BookModel book) async {
    await _db.collection(_collection).doc(id).update(book.toMap());
  }

  Future<void> deleteBook(String id) async {
    await _db.collection(_collection).doc(id).delete();
  }
}
