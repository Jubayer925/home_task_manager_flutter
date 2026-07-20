import 'dart:convert';

MortgageDataModel mortgageDataModelFromJson(String str) => MortgageDataModel.fromJson(json.decode(str));

String mortgageDataModelToJson(MortgageDataModel data) => json.encode(data.toJson());

class MortgageDataModel {
  bool? success;
  Data? data;

  MortgageDataModel({
    this.success,
    this.data,
  });

  factory MortgageDataModel.fromJson(Map<String, dynamic> json) => MortgageDataModel(
    success: json["success"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data?.toJson(),
  };
}

class Data {
  int? mortgageId;
  String? startDate;
  num? loanAmount;
  num? fixedTerm;
  num? totalTerm;
  num? interestRate;
  num? postInterestRate;
  num? propertyValue;
  num? mortgageBalance;
  num? homeEquity;
  MortgageCountdown? mortgageCountdown;
  TrendsOverview? trendsOverview;
  OverpaymentSimulator? overpaymentSimulator;

  Data({
    this.mortgageId,
    this.startDate,
    this.loanAmount,
    this.fixedTerm,
    this.totalTerm,
    this.interestRate,
    this.postInterestRate,
    this.propertyValue,
    this.mortgageBalance,
    this.homeEquity,
    this.mortgageCountdown,
    this.trendsOverview,
    this.overpaymentSimulator,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    final mortgage = json["mortgage"] ?? json;
    
    return Data(
      mortgageId: json["mortgage_id"] != null ? int.tryParse(json["mortgage_id"].toString()) : null,
      startDate: (mortgage["start_date"] ?? json["start_date"])?.toString(),
      loanAmount: (mortgage["loan_amount"] ?? json["loan_amount"]) != null ? double.tryParse((mortgage["loan_amount"] ?? json["loan_amount"]).toString()) : null,
      fixedTerm: (mortgage["fixed_term"] ?? json["fixed_term"]) != null ? double.tryParse((mortgage["fixed_term"] ?? json["fixed_term"]).toString()) : null,
      totalTerm: (mortgage["total_term"] ?? json["total_term"]) != null ? double.tryParse((mortgage["total_term"] ?? json["total_term"]).toString()) : null,
      interestRate: (mortgage["interest_rate"] ?? json["interest_rate"]) != null ? double.tryParse((mortgage["interest_rate"] ?? json["interest_rate"]).toString()) : null,
      postInterestRate: (mortgage["post_interest_rate"] ?? json["post_interest_rate"]) != null ? double.tryParse((mortgage["post_interest_rate"] ?? json["post_interest_rate"]).toString()) : null,
      propertyValue: json["property_value"] != null ? double.tryParse(json["property_value"].toString()) : null,
      mortgageBalance: json["mortgage_balance"] != null ? double.tryParse(json["mortgage_balance"].toString()) : null,
      homeEquity: json["home_equity"] != null ? double.tryParse(json["home_equity"].toString()) : null,
      mortgageCountdown: json["mortgage_countdown"] == null ? null : MortgageCountdown.fromJson(json["mortgage_countdown"]),
      trendsOverview: json["trends_overview"] == null ? null : TrendsOverview.fromJson(json["trends_overview"]),
      overpaymentSimulator: json["overpayment_simulator"] == null ? null : OverpaymentSimulator.fromJson(json["overpayment_simulator"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "mortgage_id": mortgageId,
    "start_date": startDate,
    "loan_amount": loanAmount,
    "fixed_term": fixedTerm,
    "total_term": totalTerm,
    "interest_rate": interestRate,
    "post_interest_rate": postInterestRate,
    "property_value": propertyValue,
    "mortgage_balance": mortgageBalance,
    "home_equity": homeEquity,
    "mortgage_countdown": mortgageCountdown?.toJson(),
    "trends_overview": trendsOverview?.toJson(),
    "overpayment_simulator": overpaymentSimulator?.toJson(),
  };
}

class MortgageCountdown {
  num? paymentsLeft;
  String? timeRemainingLabel;
  num? progressPercentage;
  num? monthlyPayment;
  String? nextDueDate;

  MortgageCountdown({
    this.paymentsLeft,
    this.timeRemainingLabel,
    this.progressPercentage,
    this.monthlyPayment,
    this.nextDueDate,
  });

  factory MortgageCountdown.fromJson(Map<String, dynamic> json) => MortgageCountdown(
    paymentsLeft: json["payments_left"] != null ? double.tryParse(json["payments_left"].toString()) : null,
    timeRemainingLabel: json["time_remaining_label"]?.toString(),
    progressPercentage: json["progress_percentage"] != null ? double.tryParse(json["progress_percentage"].toString()) : null,
    monthlyPayment: json["monthly_payment"] != null ? double.tryParse(json["monthly_payment"].toString()) : null,
    nextDueDate: json["next_due_date"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "payments_left": paymentsLeft,
    "time_remaining_label": timeRemainingLabel,
    "progress_percentage": progressPercentage,
    "monthly_payment": monthlyPayment,
    "next_due_date": nextDueDate,
  };
}

class TrendsOverview {
  String? description;
  List<QuarterlyGrowth>? quarterlyGrowth;

  TrendsOverview({
    this.description,
    this.quarterlyGrowth,
  });

  factory TrendsOverview.fromJson(Map<String, dynamic> json) => TrendsOverview(
    description: json["description"]?.toString(),
    quarterlyGrowth: json["quarterly_growth"] == null ? [] : List<QuarterlyGrowth>.from(json["quarterly_growth"]!.map((x) => QuarterlyGrowth.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "description": description,
    "quarterly_growth": quarterlyGrowth == null ? [] : List<dynamic>.from(quarterlyGrowth!.map((x) => x.toJson())),
  };
}

class QuarterlyGrowth {
  String? quarter;
  String? percentage;
  num? amount;

  QuarterlyGrowth({
    this.quarter,
    this.percentage,
    this.amount,
  });

  factory QuarterlyGrowth.fromJson(Map<String, dynamic> json) => QuarterlyGrowth(
    quarter: json["quarter"]?.toString(),
    percentage: json["percentage"]?.toString(),
    amount: json["amount"] != null ? double.tryParse(json["amount"].toString()) : null,
  );

  Map<String, dynamic> toJson() => {
    "quarter": quarter,
    "percentage": percentage,
    "amount": amount,
  };
}

class OverpaymentSimulator {
  Impact? impact;
  List<ChartData>? chartData;

  OverpaymentSimulator({
    this.impact,
    this.chartData,
  });

  factory OverpaymentSimulator.fromJson(Map<String, dynamic> json) => OverpaymentSimulator(
    impact: json["impact"] == null ? null : Impact.fromJson(json["impact"]),
    chartData: json["chart_data"] == null ? [] : List<ChartData>.from(json["chart_data"]!.map((x) => ChartData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "impact": impact?.toJson(),
    "chart_data": chartData == null ? [] : List<dynamic>.from(chartData!.map((x) => x.toJson())),
  };
}

class Impact {
  String? content;
  num? interestSaved;
  String? timeSavedLabel;

  Impact({
    this.content,
    this.interestSaved,
    this.timeSavedLabel,
  });

  factory Impact.fromJson(Map<String, dynamic> json) => Impact(
    content: json["content"]?.toString(),
    interestSaved: json["interest_saved"] != null ? double.tryParse(json["interest_saved"].toString()) : null,
    timeSavedLabel: json["time_saved_label"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "content": content,
    "interest_saved": interestSaved,
    "time_saved_label": timeSavedLabel,
  };
}

class ChartData {
  String? paymentDate;
  int? month;
  num? propertyValuation;
  BaseSchedule? baseSchedule;
  OverpaymentSimulatorData? overpaymentSimulator;

  ChartData({
    this.paymentDate,
    this.month,
    this.propertyValuation,
    this.baseSchedule,
    this.overpaymentSimulator,
  });

  factory ChartData.fromJson(Map<String, dynamic> json) {
    final rawMonth = json["Month"] ?? json["month"];
    
    return ChartData(
      paymentDate: (json["Payment Date"] ?? json["payment_date"])?.toString(),
      month: rawMonth != null ? int.tryParse(rawMonth.toString()) : null,
      propertyValuation: (json["Property Valuation"] ?? json["property_valuation"]) != null 
          ? double.tryParse((json["Property Valuation"] ?? json["property_valuation"]).toString()) 
          : null,
      baseSchedule: json["Base Schedule"] == null ? null : BaseSchedule.fromJson(json["Base Schedule"]),
      overpaymentSimulator: json["Overpayment Simulator"] == null ? null : OverpaymentSimulatorData.fromJson(json["Overpayment Simulator"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "Payment Date": paymentDate,
    "Month": month,
    "Property Valuation": propertyValuation,
    "Base Schedule": baseSchedule?.toJson(),
    "Overpayment Simulator": overpaymentSimulator?.toJson(),
  };
}

class BaseSchedule {
  num? payment;
  num? interestCharged;
  num? principle;
  num? balance;
  num? equity;

  BaseSchedule({
    this.payment,
    this.interestCharged,
    this.principle,
    this.balance,
    this.equity,
  });

  factory BaseSchedule.fromJson(Map<String, dynamic> json) => BaseSchedule(
    payment: json["Payment"] != null ? double.tryParse(json["Payment"].toString()) : null,
    interestCharged: json["Interest charged"] != null ? double.tryParse(json["Interest charged"].toString()) : null,
    principle: json["Principle"] != null ? double.tryParse(json["Principle"].toString()) : null,
    balance: json["Balance"] != null ? double.tryParse(json["Balance"].toString()) : null,
    equity: json["Equity"] != null ? double.tryParse(json["Equity"].toString()) : null,
  );

  Map<String, dynamic> toJson() => {
    "Payment": payment,
    "Interest charged": interestCharged,
    "Principle": principle,
    "Balance": balance,
    "Equity": equity,
  };
}


class OverpaymentSimulatorData {
  num? overpayments;
  num? lumpSumAmount;
  num? interest;
  num? balance;
  num? equity;

  OverpaymentSimulatorData({
    this.overpayments,
    this.lumpSumAmount,
    this.interest,
    this.balance,
    this.equity,
  });

  factory OverpaymentSimulatorData.fromJson(Map<String, dynamic> json) => OverpaymentSimulatorData(
    overpayments: json["Overpayments"] != null ? double.tryParse(json["Overpayments"].toString()) : null,
    lumpSumAmount: json["Lump sum amount"] != null ? double.tryParse(json["Lump sum amount"].toString()) : null,
    interest: json["Interest"] != null ? double.tryParse(json["Interest"].toString()) : null,
    balance: json["Balance"] != null ? double.tryParse(json["Balance"].toString()) : null,
    equity: json["Equity"] != null ? double.tryParse(json["Equity"].toString()) : null,
  );

  Map<String, dynamic> toJson() => {
    "Overpayments": overpayments,
    "Lump sum amount": lumpSumAmount,
    "Interest": interest,
    "Balance": balance,
    "Equity": equity,
  };
}

