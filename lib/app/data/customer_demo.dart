class AcnooDemoCustomerList {
  static List<AcnooDemoCustomer> demoCustomers = [
    AcnooDemoCustomer(
      fullName: 'John Smith',
      role: 'Retailer',
      phoneNumber: '+ 123-456-7890',
      balance: 500,
    ),
    AcnooDemoCustomer(
      fullName: 'Emily Johnson',
      role: 'Wholesaler',
      phoneNumber: '+ 987-654-3210',
      balance: 1000,
    ),
    AcnooDemoCustomer(
      fullName: 'Michael Williams',
      role: 'Supplier',
      phoneNumber: '+ 555-555-5555',
      balance: 750,
    ),
    AcnooDemoCustomer(
      fullName: 'Jessica Brown',
      role: 'Dealer',
      phoneNumber: '+ 222-333-4444',
      balance: 1200,
    ),
    AcnooDemoCustomer(
      fullName: 'Daniel Davis',
      role: 'Retailer',
      phoneNumber: '+ 888-999-0000',
      balance: 300,
    ),
    AcnooDemoCustomer(
      fullName: 'Sarah Miller',
      role: 'Wholesaler',
      phoneNumber: '+ 777-888-9999',
      balance: 850,
    ),
    AcnooDemoCustomer(
      fullName: 'David Wilson',
      role: 'Supplier',
      phoneNumber: '+ 444-555-6666',
      balance: 620,
    ),
    AcnooDemoCustomer(
      fullName: 'Olivia Anderson',
      role: 'Dealer',
      phoneNumber: '+ 111-222-3333',
      balance: 1600,
    ),
    AcnooDemoCustomer(
      fullName: 'James Jackson',
      role: 'Retailer',
      phoneNumber: '+ 666-777-8888',
      balance: 450,
    ),
    AcnooDemoCustomer(
      fullName: 'Sophia Taylor',
      role: 'Wholesaler',
      phoneNumber: '+ 555-666-7777',
      balance: 900,
    ),
    AcnooDemoCustomer(
      fullName: 'Liam Garcia',
      role: 'Supplier',
      phoneNumber: '+ 333-444-5555',
      balance: 1100,
    ),
    AcnooDemoCustomer(
      fullName: 'Isabella Hernandez',
      role: 'Dealer',
      phoneNumber: '+ 777-888-9999',
      balance: 700,
    ),
    AcnooDemoCustomer(
      fullName: 'Noah Martinez',
      role: 'Retailer',
      phoneNumber: '+ 222-333-4444',
      balance: 1300,
    ),
    AcnooDemoCustomer(
      fullName: 'Emma Smith',
      role: 'Wholesaler',
      phoneNumber: '+ 888-999-0000',
      balance: 400,
    ),
    AcnooDemoCustomer(
      fullName: 'Ava Johnson',
      role: 'Supplier',
      phoneNumber: '+ 444-555-6666',
      balance: 750,
    ),
    AcnooDemoCustomer(
      fullName: 'Mia Williams',
      role: 'Dealer',
      phoneNumber: '+ 111-222-3333',
      balance: 950,
    ),
    AcnooDemoCustomer(
      fullName: 'Sophia Davis',
      role: 'Retailer',
      phoneNumber: '+ 666-777-8888',
      balance: 600,
    ),
    AcnooDemoCustomer(
      fullName: 'Olivia Martinez',
      role: 'Wholesaler',
      phoneNumber: '+ 555-666-7777',
      balance: 1200,
    ),
    AcnooDemoCustomer(
      fullName: 'Liam Anderson',
      role: 'Supplier',
      phoneNumber: '+ 333-444-5555',
      balance: 850,
    ),
    AcnooDemoCustomer(
      fullName: 'Ethan Taylor',
      role: 'Dealer',
      phoneNumber: '+ 777-888-9999',
      balance: 1100,
    ),
  ];
}

class AcnooDemoCustomer {
  final String fullName;
  final String role;
  final String? phoneNumber;
  final double? balance;

  AcnooDemoCustomer({
    required this.fullName,
    required this.role,
    this.phoneNumber,
    this.balance,
  });
}
