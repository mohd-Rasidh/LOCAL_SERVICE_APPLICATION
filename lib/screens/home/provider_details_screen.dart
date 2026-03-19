import 'package:flutter/material.dart';
import '../../models/provider_model.dart';

class ProviderDetailsScreen extends StatelessWidget {
  final ProviderModel provider;

  const ProviderDetailsScreen({Key? key, required this.provider}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(provider.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                child: Icon(Icons.person, size: 60),
              ),
            ),
            SizedBox(height: 24),
            Text(provider.name, style: Theme.of(context).textTheme.headlineSmall),
            Text(provider.profession, style: TextStyle(color: Colors.grey, fontSize: 18)),
            SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.star, color: Colors.orange),
                SizedBox(width: 8),
                Text('${provider.rating} Rating', style: TextStyle(fontSize: 16)),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.email, color: Colors.blue),
                SizedBox(width: 8),
                Text(provider.email, style: TextStyle(fontSize: 16)),
              ],
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Booking flow would start here!')));
                },
                child: Text('Book Now'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
