import 'package:flutter/foundation.dart';
import '../models/client_model.dart';

class ClientProvider with ChangeNotifier {
  final List<Client> _clients = [];

  List<Client> get clients => List.unmodifiable(_clients);

  void addClient(Client client) {
    _clients.add(client);
    notifyListeners();
  }

  void removeClient(Client client) {
    _clients.remove(client);
    notifyListeners();
  }

  void updateClient(int index, Client updatedClient) {
    if (index >= 0 && index < _clients.length) {
      _clients[index] = updatedClient;
      notifyListeners();
    }
  }
}
