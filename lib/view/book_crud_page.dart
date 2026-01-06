import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book_model.dart';
import '../providers/book_service.dart';
import '../providers/auth_provider.dart';
import '../widgets/navigation_bar.dart';

class BookCrudPage extends StatefulWidget {
  const BookCrudPage({super.key});

  @override
  State<BookCrudPage> createState() => _BookCrudPageState();
}

class _BookCrudPageState extends State<BookCrudPage> {
  final BookService _bookService = BookService();
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _imageUrlController = TextEditingController();

  bool _isEditing = false;
  String? _editingBookId;

  void _showBookForm({BookModel? book}) {
    if (book != null) {
      _isEditing = true;
      _editingBookId = book.id;
      _titleController.text = book.title;
      _authorController.text = book.author;
      _descriptionController.text = book.description;
      _priceController.text = book.price.toString();
      _imageUrlController.text = book.imageUrl;
    } else {
      _isEditing = false;
      _editingBookId = null;
      _clearForm();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_isEditing ? 'Modifier le livre' : 'Ajouter un livre'),
        content: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: 'Titre'),
                  validator: (value) => value?.isEmpty == true ? 'Titre requis' : null,
                ),
                TextFormField(
                  controller: _authorController,
                  decoration: const InputDecoration(labelText: 'Auteur'),
                  validator: (value) => value?.isEmpty == true ? 'Auteur requis' : null,
                ),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(labelText: 'Description'),
                  maxLines: 3,
                  validator: (value) => value?.isEmpty == true ? 'Description requise' : null,
                ),
                TextFormField(
                  controller: _priceController,
                  decoration: const InputDecoration(labelText: 'Prix'),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value?.isEmpty == true) return 'Prix requis';
                    if (double.tryParse(value!) == null) return 'Prix invalide';
                    return null;
                  },
                ),
                TextFormField(
                  controller: _imageUrlController,
                  decoration: const InputDecoration(labelText: 'URL de l\'image'),
                  validator: (value) => value?.isEmpty == true ? 'URL requise' : null,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: _saveBook,
            child: Text(_isEditing ? 'Modifier' : 'Ajouter'),
          ),
        ],
      ),
    );
  }

  void _saveBook() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = Provider.of<AuthProvider>(context, listen: false);
    if (auth.user == null) return;

    try {
      final book = BookModel(
        id: _editingBookId ?? '',
        title: _titleController.text,
        author: _authorController.text,
        description: _descriptionController.text,
        price: double.parse(_priceController.text),
        imageUrl: _imageUrlController.text,
        ownerId: auth.user!.uid,
      );

      if (_isEditing) {
        await _bookService.updateBook(_editingBookId!, book);
      } else {
        await _bookService.addBook(book);
      }

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_isEditing ? 'Livre modifié' : 'Livre ajouté')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e')),
      );
    }
  }

  void _deleteBook(String id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmer'),
        content: const Text('Supprimer ce livre ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await _bookService.deleteBook(id);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Livre supprimé')),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur: $e')),
        );
      }
    }
  }

  void _clearForm() {
    _titleController.clear();
    _authorController.clear();
    _descriptionController.clear();
    _priceController.clear();
    _imageUrlController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion des livres'),
        backgroundColor: const Color(0xFF4b1d8f),
      ),
      bottomNavigationBar: const CustomNavigationBar(currentRoute: '/books'),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showBookForm(),
        backgroundColor: const Color(0xFF9b5de5),
        child: const Icon(Icons.add),
      ),
      body: Consumer<AuthProvider>(
        builder: (context, auth, _) {
          if (auth.user == null) {
            return const Center(child: Text('Veuillez vous connecter'));
          }

          return StreamBuilder<List<BookModel>>(
            stream: _bookService.getMyBooks(auth.user!.uid),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Erreur: ${snapshot.error}'));
              }

              final books = snapshot.data ?? [];

              if (books.isEmpty) {
                return const Center(
                  child: Text('Aucun livre. Appuyez sur + pour en ajouter un.'),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final book = books[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          book.imageUrl,
                          width: 50,
                          height: 70,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 50,
                            height: 70,
                            color: Colors.grey[300],
                            child: const Icon(Icons.book),
                          ),
                        ),
                      ),
                      title: Text(book.title),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Par ${book.author}'),
                          Text('${book.price.toStringAsFixed(2)}€'),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () => _showBookForm(book: book),
                            icon: const Icon(Icons.edit, color: Color(0xFF9b5de5)),
                          ),
                          IconButton(
                            onPressed: () => _deleteBook(book.id),
                            icon: const Icon(Icons.delete, color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }
}