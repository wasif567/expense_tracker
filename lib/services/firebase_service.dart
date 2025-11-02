import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expense_tracker/models/expense_model.dart';

class FirestoreService {
  // Get a reference to the 'expenses' collection
  final CollectionReference _expensesCollection = FirebaseFirestore.instance
      .collection('expenses');

  // CREATE: Add a new expense
  Future<void> addExpense(Expense expense) {
    return _expensesCollection.add(expense.toFirestore());
  }

  // READ: Get a stream of all expenses, ordered by date
  Stream<List<Expense>> getExpenses() {
    return _expensesCollection
        .orderBy('date', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Expense.fromFirestore(doc)).toList(),
        );
  }

  // UPDATE: Update an existing expense
  Future<void> updateExpense(Expense expense) {
    return _expensesCollection.doc(expense.id).update(expense.toFirestore());
  }

  // DELETE: Delete an expense by its ID
  Future<void> deleteExpense(String id) {
    return _expensesCollection.doc(id).delete();
  }
}
