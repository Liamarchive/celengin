import '../models/transaction_model.dart';
import '../models/user_model.dart';

const UserModel dummyUser = UserModel(
  username: 'spookyijo',
  password: 'spooky123',
  fullName: 'Spooky Ijo',
  email: 'spookyijo@gmail.com',
  dateOfBirth: '1 September 2005',
  gender: 'Perempuan',
  phone: '0812 2583 4121',
);

List<TransactionModel> buildDummyTransactions() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  DateTime daysAgo(int days) => today.subtract(Duration(days: days));

  return [
    // hari ini
    TransactionModel(
      category: 'Salary',
      amount: 500000,
      isIncome: true,
      date: daysAgo(0),
      description: 'Side job',
    ),
    TransactionModel(
      category: 'Food & Dining',
      amount: 65000,
      isIncome: false,
      date: daysAgo(0),
      description: 'Lunch',
    ),
    TransactionModel(
      category: 'Transport',
      amount: 20000,
      isIncome: false,
      date: daysAgo(0),
      description: 'Bus to campus',
    ),
    // kemarin dan seterusnya
    TransactionModel(
      category: 'Food & Dining',
      amount: 100000,
      isIncome: false,
      date: daysAgo(1),
      description: 'Dinner with friends',
    ),
    TransactionModel(
      category: 'Transport',
      amount: 20000,
      isIncome: false,
      date: daysAgo(1),
    ),
    TransactionModel(
      category: 'Salary',
      amount: 200000,
      isIncome: true,
      date: daysAgo(2),
      description: 'Tutoring',
    ),
    TransactionModel(
      category: 'Food & Dining',
      amount: 125000,
      isIncome: false,
      date: daysAgo(2),
    ),
    TransactionModel(
      category: 'Housing & Utilities',
      amount: 100000,
      isIncome: false,
      date: daysAgo(3),
      description: 'Internet bill',
    ),
    TransactionModel(
      category: 'Transport',
      amount: 20000,
      isIncome: false,
      date: daysAgo(3),
    ),
    TransactionModel(
      category: 'Food & Dining',
      amount: 205000,
      isIncome: false,
      date: daysAgo(5),
      description: 'Groceries',
    ),
    TransactionModel(
      category: 'Salary',
      amount: 300000,
      isIncome: true,
      date: daysAgo(5),
      description: 'Design gig',
    ),
    TransactionModel(
      category: 'Housing & Utilities',
      amount: 300000,
      isIncome: false,
      date: daysAgo(7),
      description: 'Electricity & water',
    ),
    TransactionModel(
      category: 'Transport',
      amount: 55000,
      isIncome: false,
      date: daysAgo(7),
      description: 'Online ride',
    ),
    TransactionModel(
      category: 'Food & Dining',
      amount: 95000,
      isIncome: false,
      date: daysAgo(9),
    ),
    TransactionModel(
      category: 'Salary',
      amount: 700000,
      isIncome: true,
      date: daysAgo(9),
      description: 'Project bonus',
    ),
    TransactionModel(
      category: 'Food & Dining',
      amount: 350000,
      isIncome: false,
      date: daysAgo(12),
      description: 'Monthly groceries',
    ),
    TransactionModel(
      category: 'Transport',
      amount: 20000,
      isIncome: false,
      date: daysAgo(12),
    ),
    TransactionModel(
      category: 'Housing & Utilities',
      amount: 250000,
      isIncome: false,
      date: daysAgo(15),
      description: 'Boarding house fee',
    ),
    TransactionModel(
      category: 'Salary',
      amount: 1000000,
      isIncome: true,
      date: daysAgo(15),
      description: 'Freelance',
    ),
    TransactionModel(
      category: 'Salary',
      amount: 4000000,
      isIncome: true,
      date: daysAgo(20),
      description: 'Monthly salary',
    ),
  ];
}
