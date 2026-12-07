/// Kategori penampung transaksi yang tidak masuk kategori lain.
/// Ada di income maupun expense, dan selalu jadi segmen terakhir (abu-abu)
/// di gauge Home.
const String othersCategory = 'Others';

const List<String> expenseCategories = [
  'Housing & Utilities',
  'Food & Dining',
  'Transport',
  'Entertainment',
  othersCategory,
];

const List<String> incomeCategories = ['Salary', 'Investment', othersCategory];

String shortCategory(String category) => category.split(' ').first;

const List<String> genderOptions = ['Laki-laki', 'Perempuan'];
