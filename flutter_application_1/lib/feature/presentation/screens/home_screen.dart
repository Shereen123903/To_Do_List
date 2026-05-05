import 'package:flutter/material.dart';
import 'package:flutter_application_1/feature/presentation/widgets/boutton_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final colorAccess=Theme.of(context).colorScheme ;
    return Scaffold(
      backgroundColor: colorAccess.background,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/AddTask');
        },
        child:Icon(Icons.add),
        shape:CircleBorder(),
        backgroundColor: colorAccess.primary,
        foregroundColor: colorAccess.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, name',
              style: TextStyle(fontWeight: FontWeight.bold,color: colorAccess.onSurface, fontSize: 30),
            ),
            SizedBox(height: 10),
            Text(
              'You have 4 focus tasks for today.',
              style: TextStyle(color: colorAccess.outline, fontSize: 16),
            ),
            SizedBox(height: 32),
            CategoryButton(),
            SizedBox(height: 32),
            Expanded(child: CategryLists()),
          ],
        ),
      ),
    );
  }
}
