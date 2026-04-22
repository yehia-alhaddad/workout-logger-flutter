import 'package:cloud_firestore/cloud_firestore.dart';
// ignore: unused_import
import 'package:mobile_app/utilities/constants.dart';
import 'package:mobile_app/models/resource.dart';

class ResourceRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Add a resource
  Future<void> addResource(Resource resource) async {
    await _firestore.collection('Resource').add(resource.toJson());
  }

  // Get a resource by ID
  Future<Resource?> getResource(String resourceID) async {
    final query = await _firestore.collection('Resource').where('resourceID', isEqualTo: resourceID).get();
    if (query.docs.isNotEmpty) {
      return Resource.fromJson(query.docs.first.data());
    }
    return null;
  }

  // Update a resource by ID
  Future<void> updateResource(String resourceID, Resource resource) async {
    final query = await _firestore.collection('Resource').where('resourceID', isEqualTo: resourceID).get();
    if (query.docs.isNotEmpty) {
      await query.docs.first.reference.update(resource.toJson());
    }
  }

  // Delete a resource by ID
  Future<void> deleteResource(String resourceID) async {
    final query = await _firestore.collection('Resource').where('resourceID', isEqualTo: resourceID).get();
    if (query.docs.isNotEmpty) {
      await query.docs.first.reference.delete();
    }
  }
}
