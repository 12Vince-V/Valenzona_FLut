import 'package:flutter/material.dart';

void main() {
  runApp(const QuoteManagerApp());
}

class QuoteManagerApp extends StatelessWidget {
  const QuoteManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quote Manager',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD8B4E7),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const QuoteListPage(),
    );
  }
}

class Quote {
  String text;
  String author;
  String category;

  Quote({
    required this.text,
    required this.author,
    required this.category,
  });
}

class QuoteListPage extends StatefulWidget {
  const QuoteListPage({super.key});

  @override
  State<QuoteListPage> createState() => _QuoteListPageState();
}

class _QuoteListPageState extends State<QuoteListPage> {
  final List<Quote> _quotes = [
    Quote(
      text: "Be the change you wish to see in the world.",
      author: "Mahatma Gandhi",
      category: "Inspiration",
    ),
    Quote(
      text: "Everything is possible. The impossible just takes longer.",
      author: "Dan Brown",
      category: "Motivation",
    ),
  ];

  void _addQuote() {
    _showQuoteDialog();
  }

  void _editQuote(int index) {
    _showQuoteDialog(existingQuote: _quotes[index], index: index);
  }

  void _deleteQuote(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Quote'),
        content: const Text('Are you sure you want to delete this quote?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() => _quotes.removeAt(index));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Quote deleted')),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showQuoteDialog({Quote? existingQuote, int? index}) {
    final TextEditingController textController = TextEditingController(text: existingQuote?.text ?? '');
    final TextEditingController authorController = TextEditingController(text: existingQuote?.author ?? '');
    final TextEditingController categoryController = TextEditingController(text: existingQuote?.category ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(existingQuote == null ? 'Add Quote' : 'Edit Quote'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: textController,
              decoration: const InputDecoration(labelText: 'Quote Text'),
              maxLines: 3,
            ),
            TextField(
              controller: authorController,
              decoration: const InputDecoration(labelText: 'Author'),
            ),
            TextField(
              controller: categoryController,
              decoration: const InputDecoration(labelText: 'Category'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (textController.text.isNotEmpty && 
                  authorController.text.isNotEmpty && 
                  categoryController.text.isNotEmpty) {
                setState(() {
                  if (existingQuote == null) {
                    _quotes.add(Quote(
                      text: textController.text,
                      author: authorController.text,
                      category: categoryController.text,
                    ));
                  } else {
                    existingQuote.text = textController.text;
                    existingQuote.author = authorController.text;
                    existingQuote.category = categoryController.text;
                  }
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(existingQuote == null 
                      ? 'Quote added successfully' 
                      : 'Quote updated successfully'),
                  ),
                );
              }
            },
            child: Text(existingQuote == null ? 'Add' : 'Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quote Manager'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: _quotes.isEmpty
          ? const Center(
              child: Text('No quotes yet. Add some!'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _quotes.length,
              itemBuilder: (context, index) {
                final quote = _quotes[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  child: ListTile(
                    title: Text(
                      quote.text,
                      style: const TextStyle(fontSize: 16),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          '- ${quote.author}',
                          style: const TextStyle(fontStyle: FontStyle.italic),
                        ),
                        Text(
                          quote.category,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _editQuote(index),
                          tooltip: 'Edit Quote',
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => _deleteQuote(index),
                          tooltip: 'Delete Quote',
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addQuote,
        tooltip: 'Add Quote',
        child: const Icon(Icons.add),
      ),
    );
  }
}
