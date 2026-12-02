import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/contact_list_model.dart';

class ContactListPage extends StatelessWidget {
  List<ContactListModel> contacts = [];

  getAll() async {
    var respon = await http.get(
      Uri.parse('https://reqres.in/api/users'),
      headers: {'x-api-key': 'reqres_fee4483563f34cc48355a3c362855078'},
    );

    var data = jsonDecode(respon.body);
    contacts = List<Map<String, dynamic>>.from(data['data'])
        .map((item) => ContactListModel.fromJson(item))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contact List Page')),
      body: FutureBuilder(
        future: getAll(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          } else if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          } else {
            return ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                var contact = contacts[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(contact.avatar),
                  ),
                  title: Text(contact.first_name + ' ' + contact.last_name),
                  subtitle: Text(contact.email),
                );
              },
            );
          }
        },
      ),
    );
  }
}
