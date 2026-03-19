import 'package:flutter/material.dart';
import '../../services/firestore_service.dart';
import '../../models/provider_model.dart';
import 'provider_details_screen.dart';

class ProviderListScreen extends StatelessWidget {
  final String category;
  final FirestoreService _db = FirestoreService();

  ProviderListScreen({required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$category Providers')),
      body: StreamBuilder<List<ProviderModel>>(
        stream: _db.getProvidersByCategory(category),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error loading providers.'));
          }
          final providers = snapshot.data ?? [];
          if (providers.isEmpty) {
            return Center(child: Text('No providers found for $category.'));
          }

          return ListView.builder(
            itemCount: providers.length,
            itemBuilder: (context, index) {
              final val = providers[index];
              return ListTile(
                leading: CircleAvatar(child: Icon(Icons.person)),
                title: Text(val.name),
                subtitle: Text('Rating: ${val.rating}'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => ProviderDetailsScreen(provider: val)
                  ));
                },
              );
            },
          );
        },
      ),
    );
  }
}
