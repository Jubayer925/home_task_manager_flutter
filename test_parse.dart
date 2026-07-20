import 'dart:convert';
import 'lib/features/equity_insight/data/model/mortage_data_model.dart';

void main() {
  String jsonStr = '''
  {
      "success": true,
      "data": {
          "id": 14,
          "user_id": 2,
          "loan_amount": 750000,
          "total_term": 144,
          "fixed_term": 24,
          "interest_rate": 4,
          "post_interest_rate": 6,
          "start_date": "2010-06-22",
          "property_valuation": 500000,
          "created_at": "2026-06-18T10:54:47.000000Z",
          "updated_at": "2026-06-22T21:08:47.000000Z"
      }
  }
  ''';
  var model = MortgageDataModel.fromJson(jsonDecode(jsonStr));
  print(model.data?.mortgageId);
  print(model.data?.propertyValue);
  print(model.data?.loanAmount);
  print(model.data?.fixedTerm);
  print(model.data?.interestRate);
}
