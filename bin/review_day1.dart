

void main() {
  List <Map<String, dynamic>> employees=[
{"name": "Firas","department":"IT" ,"Salary":9000},
{"name": "Sara","department":"Finance" ,"Salary":4999},
{"name": "Ahmed","department":"Markting" ,"Salary":10000},
{"name": "Bader","department":"HR" ,"Salary":4500},
{"name": "Nouf","department":"Sales" ,"Salary":8000}
  ];
  const double bonusThreshold = 5000.0;
//Q1
printNamesAndSalaries(employees);
//Q2
 printBonusEligible(employees);
 //Q3
printReport(employees,title: "HI");
printReport(employees);
//Q4
calculateFinalSalary(employees[0]["Salary"]);
//Q5
printRemark("Ahmed",remark :"Hi");
printRemark("Ahmed");
//Q6
calculateBonusAmount(5000,800);
//Q7
registerEmployee(name:"Fulwah", department: "Security");
//Q8
printGreeting("FULWAh");
printGreeting("Fulwah","Princess");
//Q9
calculateAverageSalary(employees);
//Q10
getTopEarner(employees);
//Q11
countBonusEligible(employees);
//Q12
for (int i = 0; i < employees.length; i++) {
  double j=employees[i]["Salary"];
  print(j.toTier());
}
}
//Q1
void printNamesAndSalaries(List employees){
for (int i = 0; i <employees.length; i++) {
  print(employees[i]["name"]);
  print(employees[i]["Salary"]);
}
  }
//Q2
void printBonusEligible(List employees){
    const double bonusThreshold = 5000.0;

for (int i = 0; i <employees.length; i++) {
 if(employees[i]["Salary"]>=bonusThreshold){
   print(employees[i]["name"]);
  }
}

}
//Q3
void printReport(List employees,{String title="Employee Report"}){
print(title);
for (int i = 0; i < employees.length; i++) {
  print(employees[i]["name"]);
  print(employees[i]["Salary"]);
}
}
//Q4
double calculateFinalSalary(double salary,{double bouns=0})=>salary+bouns;
//Q5
void printRemark(String name ,{String? remark}){
  if(remark==null){
    print("No remark");
  }else{print(remark);}

}
//Q6
double calculateBonusAmount(double baseSalary, double bonusPercent){
  return baseSalary*bonusPercent/100;
}
//Q7
void registerEmployee({required String name ,required String department}){
print("Registering $name in $department");
}
//Q8
void printGreeting( String  name , [String title = "Employee"]){
  print("Welcome, $title $name");
}
//Q9
double calculateAverageSalary(List employees){
  double salarySum=0;
  for (int i = 0; i < employees.length; i++) {
  salarySum+=employees[i]["Salary"];
}
return salarySum/employees.length;
}
//Q10
String getTopEarner(List employees){
  String highE=employees.first["name"];
  for (int i = 1; i < employees.length; i++) {
    if(employees[i]["Salary"]>highE){
  highE=employees[i]["name"];}
}
return highE;
}
//Q11
int countBonusEligible(List employees){
    const double bonusThreshold = 5000.0;
  int count=0;
  for (int i = 1; i < employees.length; i++) {
    if(employees[i]["Salary"]>=bonusThreshold){
  count++;}
}
return count;
}

extension SalaryExtension on  double{
  String toTier( ){
if(this<3000){
  return "Junior";
}else if (this<6000)
return "Mid";
else if(this<10000)
return "Senior";
else {
return "Executive";}

  }



}