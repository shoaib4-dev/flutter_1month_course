class Token{
  final int number;
  final String customerName;
  final String service;
  bool isDone;


  Token({
    required this.number,
    required this.customerName,
    this.service='General',
    this.isDone = false,
  });

  void markDone(){
    isDone=true;
  }

  String get status => isDone ? 'Done' : 'Pending';

  @override
  String toString() => 'Token # $number: Customer: $customerName - $service (Status: $status)';
   
}

class PriorityToken extends Token{
  final String reason;

  PriorityToken({
    required super.number,
    required super.customerName,
    super.service='Priority Desk',
    required this.reason,
  });

  @override
  String toString() => '${super.toString()} - PRIORITY: $reason';
}


class BankCounter {
  final String counterName;
  final List<Token> _tokens = []; // underscore ki wajah sy list private hogai, siraf isi class mein access hogi

  BankCounter(this.counterName);

  // 1. Naya token add karna
  void addToken(Token token) {
    _tokens.add(token);
    print('Added: ${token.customerName} (#${token.number})');
  }

  // 2. Getter: kitne tokens abhi pending hain
  int get pendingCount => _tokens.where((t) => !t.isDone).length;

  // 3. Agle pending token ko serve karna
  void serveNext() {
    for (final t in _tokens) {
      if (!t.isDone) {
        t.markDone();
        print('Now serving -> $t');
        return;
      }
    }
    print('No pending tokens at $counterName.');
  }

  // 4. Saare tokens print karna
  void showAll() {
    print('\n--- $counterName (Pending: $pendingCount) ---');
    for (final t in _tokens) {
      print(t);
    }
  }
}

void main() {
  final counter = BankCounter('Counter 1');

  counter.addToken(Token(number: 1, customerName: 'Ali', service: 'Deposit'));
  counter.addToken(PriorityToken(number: 2, customerName: 'Sara', reason: 'Senior Citizen'));
  counter.addToken(Token(number: 3, customerName: 'Zain', service: 'Withdraw'));

  counter.showAll();

  print('');
  counter.serveNext(); // Ali serve hoga
  counter.serveNext(); // Sara serve hogi

  counter.showAll();
}
