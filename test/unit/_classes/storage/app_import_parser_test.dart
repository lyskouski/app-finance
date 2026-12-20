// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/storage/app_import_parser.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

const ivy =
    '''Date,Title,Category,Account,Amount,Currency,Type,Transfer Amount,Transfer Currency,To Account,Receive Amount,Receive Currency,Description,Due Date,ID
2024-03-01 12:30:00,Coffee,Food,Cash,4.50,EUR,EXPENSE,,,,,,Latte,,1b9d6bcd-bbfd-4b2d-9b5d-ab8dfbbd4bed
2024-03-02 09:00:00,Salary,Work,Bank,1500.00,EUR,INCOME,,,,,,,,2c9d6bcd-bbfd-4b2d-9b5d-ab8dfbbd4bed
2024-03-03 10:00:00,,,Bank,100.00,EUR,TRANSFER,100.00,EUR,Cash,100.00,EUR,,,3c9d6bcd-bbfd-4b2d-9b5d-ab8dfbbd4bed
,Rent,Home,Bank,700.00,EUR,EXPENSE,,,,,,,2024-04-01 00:00:00,4c9d6bcd-bbfd-4b2d-9b5d-ab8dfbbd4bed
''';

const cashew =
    '''account,amount,currency,title,note,date,income,type,category name,subcategory name,color,icon,emoji,budget,objective
Main,-12.5,USD,Groceries,Weekly,2024-01-15 13:45:00.000,false,,Food,Groceries,,,,,
Main,2000,USD,Paycheck,,2024-01-31 09:00:00.000,true,,Income,,,,,,
''';

const ynab =
    '''"Account","Flag","Date","Payee","Category Group/Category","Category Group","Category","Memo","Outflow","Inflow","Cleared"
"Checking","","01/25/2024","Grocery Store","Everyday: Groceries","Everyday","Groceries","","\$1,234.56","\$0.00","Cleared"
"Checking","","01/26/2024","Employer","Inflow: Ready to Assign","Inflow","Ready to Assign","","\$0.00","\$2,000.00","Cleared"
"Checking","","01/27/2024","Transfer : Savings","","","","","\$100.00","\$0.00","Cleared"
''';

const mint =
    '''"Date","Description","Original Description","Amount","Transaction Type","Category","Account Name","Labels","Notes"
"1/05/2023","Amazon","AMAZON.COM*123","25.99","debit","Shopping","Visa","",""
"1/13/2023","Payroll","ACME PAYROLL","3000.00","credit","Paycheck","Checking","",""
"1/20/2023","Payment","CARD PAYMENT","500.00","debit","Credit Card Payment","Checking","",""
''';

const wallet =
    '''account;category;currency;amount;ref_currency_amount;type;payment_type;payment_type_local;note;date;gps_latitude;gps_longitude;gps_accuracy_in_meters;warranty_in_month;transfer;payee;labels;envelope_id;custom_category
Cash;Restaurant;CZK;-250,00;-250,00;Expenses;CASH;Hotovost;Lunch;2024-02-10T12:00:00.000Z;;;;0;false;Bistro;;1000;false
Cash;Transfer;CZK;-1000,00;-1000,00;Expenses;CASH;Hotovost;;2024-02-11T12:00:00.000Z;;;;0;true;;;20001;false
''';

const firefly =
    '''user_id,group_id,journal_id,created_at,updated_at,group_title,type,amount,foreign_amount,currency_code,foreign_currency_code,description,date,source_name,source_iban,source_type,destination_name,destination_iban,destination_type,reconciled,category,budget,bill,tags,notes
1,10,100,2024-05-01,2024-05-01,,Withdrawal,-42.10,,EUR,,Supermarket,2024-05-01T10:00:00+02:00,Checking,,Asset account,Lidl,,Expense account,false,Groceries,,,,
1,11,101,2024-05-02,2024-05-02,,Deposit,3000.00,,EUR,,Salary,2024-05-02T09:00:00+02:00,Employer,,Revenue account,Checking,,Asset account,false,,,,,
1,12,102,2024-05-03,2024-05-03,,Transfer,-200.00,,EUR,,Savings,2024-05-03T09:00:00+02:00,Checking,,Asset account,Savings,,Asset account,false,,,,,
''';

const bluecoins =
    '''"(1)Type","(2)Date","(3)Item or Payee","(4)Amount","(5)Currency","(6)ConversionRate","(7)Parent Category","(8)Category","(9)Account Type","(10)Account","(11)Notes","(12) Label","(13) Status","(14) Split"
"Expense","2024-06-01 08:15","Bakery","-3.20","GBP","1","Food","Bread","Cash","Wallet","","","",""
"Transfer","2024-06-02 08:15","","-50.00","GBP","1","(Transfer)","(Transfer)","Bank","Current","","","",""
''';

const toshl =
    '''"Date","Account","Category","Tags","Expense amount","Income amount","Currency","In main currency","Main currency","Description"
"7/1/24","Card","Transport","Taxi","15.00","0","AUD","15.00","AUD","Airport"
''';

void main() {
  setUpAll(() => initializeDateFormatting('en'));

  group('AppImportParser.parseAmount', () {
    for (final (value, expected) in [
      ('-12.50', -12.5),
      ('\$1,234.56', 1234.56),
      ('1.234,56 €', 1234.56),
      ('12,5', 12.5),
      ('1,000', 1000.0),
      ('(7.00)', -7.0),
      ('−3', -3.0),
      ('', 0.0),
      (null, 0.0),
    ]) {
      test('$value', () => expect(AppImportParser.parseAmount(value), expected));
    }
  });

  group('AppImportParser', () {
    test('detects the application by the header', () {
      for (final (content, id) in [
        (ivy, 'ivy'),
        (cashew, 'cashew'),
        (ynab, 'ynab'),
        (mint, 'mint'),
        (wallet, 'wallet'),
        (firefly, 'firefly'),
        (bluecoins, 'bluecoins'),
        (toshl, 'toshl'),
      ]) {
        expect(AppImportParser.detect(AppImportParser.readCsv(content).first)?.id, id, reason: id);
      }
    });

    test('rejects an export of another application', () {
      expect(() => AppImportParser.parse('ivy', mint), throwsFormatException);
    });

    test('Ivy Wallet: skips transfers and planned payments', () {
      final (:rows, :skipped) = AppImportParser.parse('ivy', ivy);
      expect(skipped, 2);
      expect(rows.length, 3);
      expect(rows[1].sublist(1),
          ['4.5', 'Coffee — Latte', 'Food', 'Cash', '2024-03-01 12:30:00', AppLocale.labels.bill, 'EUR']);
      expect(rows[2].sublist(1, 7),
          ['1500.0', 'Salary', null, 'Bank', '2024-03-02 09:00:00', AppLocale.labels.flowTypeInvoice]);
    });

    test('identifiers are stable between imports', () {
      final first = AppImportParser.parse('cashew', cashew).rows;
      final second = AppImportParser.parse('cashew', cashew).rows;
      expect(first.skip(1).map((e) => e.first), second.skip(1).map((e) => e.first));
      expect(first[1][0], isNot(first[2][0]));
    });

    test('Cashew: signed amounts and the income flag', () {
      final (:rows, :skipped) = AppImportParser.parse('cashew', cashew);
      expect(skipped, 0);
      expect(rows[1].sublist(1),
          ['12.5', 'Groceries — Weekly', 'Food', 'Main', '2024-01-15 13:45:00', AppLocale.labels.bill, 'USD']);
      expect(rows[2][6], AppLocale.labels.flowTypeInvoice);
    });

    test('YNAB: outflow and inflow columns, US dates', () {
      final (:rows, :skipped) = AppImportParser.parse('ynab', ynab);
      expect(skipped, 1);
      expect(rows[1].sublist(1, 7),
          ['1234.56', 'Grocery Store', 'Groceries', 'Checking', '2024-01-25 00:00:00', AppLocale.labels.bill]);
      expect(rows[2].sublist(1, 2), ['2000.0']);
      expect(rows[2][6], AppLocale.labels.flowTypeInvoice);
      expect(rows[1][7], isNull);
    });

    test('Mint: transaction type and card payments', () {
      final (:rows, :skipped) = AppImportParser.parse('mint', mint);
      expect(skipped, 1);
      expect(rows[1].sublist(1, 6), ['25.99', 'Amazon — AMAZON.COM*123', 'Shopping', 'Visa', '2023-01-05 00:00:00']);
      expect(rows[2][6], AppLocale.labels.flowTypeInvoice);
    });

    test('Wallet by BudgetBakers: semicolons and decimal commas', () {
      final (:rows, :skipped) = AppImportParser.parse('wallet', wallet);
      expect(skipped, 1);
      expect(rows[1].sublist(1, 5), ['250.0', 'Bistro — Lunch', 'Restaurant', 'Cash']);
      expect(rows[1][7], 'CZK');
    });

    test('Firefly III: account by the direction', () {
      final (:rows, :skipped) = AppImportParser.parse('firefly', firefly);
      expect(skipped, 1);
      expect(rows[1].sublist(1, 5), ['42.1', 'Supermarket', 'Groceries', 'Checking']);
      expect(rows[2].sublist(1, 5), ['3000.0', 'Salary', null, 'Checking']);
    });

    test('Bluecoins: numbered columns', () {
      final (:rows, :skipped) = AppImportParser.parse('bluecoins', bluecoins);
      expect(skipped, 1);
      expect(rows[1].sublist(1, 6), ['3.2', 'Bakery', 'Bread', 'Wallet', '2024-06-01 08:15:00']);
    });

    test('Toshl: expense and income columns', () {
      final (:rows, :skipped) = AppImportParser.parse('toshl', toshl);
      expect(skipped, 0);
      expect(rows[1].sublist(1, 5), ['15.0', 'Airport — Taxi', 'Transport', 'Card']);
    });
  });
}
