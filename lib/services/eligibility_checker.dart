import '../models/scheme.dart';

// States that have eligibility rules below.
const statesWithRules = {'Karnataka'};

class UserProfile {
  final int age;
  final String gender; // Male, Female, Other
  final String occupation;
  final int income; // annual family income in rupees
  final String area; // Rural, Urban
  final bool noPuccaHouse;
  final bool hasGirlChildUnder10;
  final bool isScSt;
  final String? state;
  final bool isFamilyHead; // woman head of the family
  final String rationCard; // None, APL, BPL
  final bool isUnemployedGrad;

  const UserProfile({
    required this.age,
    required this.gender,
    required this.occupation,
    required this.income,
    required this.area,
    required this.noPuccaHouse,
    required this.hasGirlChildUnder10,
    required this.isScSt,
    this.state,
    this.isFamilyHead = false,
    this.rationCard = 'None',
    this.isUnemployedGrad = false,
  });
}

typedef Rule = bool Function(UserProfile p);

// Simplified, indicative rules. Keys must match scheme titles exactly.
final Map<String, Rule> _rules = {
  // Central schemes
  'PM-KISAN': (p) => p.occupation == 'Farmer',
  'Pradhan Mantri Fasal Bima Yojana': (p) => p.occupation == 'Farmer',
  'National Scholarship Portal': (p) => p.occupation == 'Student',
  'PM Kaushal Vikas Yojana (Skill India)': (p) => p.age >= 15 && p.age <= 45,
  'Beti Bachao Beti Padhao': (p) =>
      p.hasGirlChildUnder10 || (p.gender == 'Female' && p.age < 18),
  'Sukanya Samriddhi Yojana': (p) => p.hasGirlChildUnder10,
  'PM Ujjwala Yojana': (p) =>
      p.gender == 'Female' && p.age >= 18 && p.income <= 300000,
  'Stand-Up India': (p) =>
      p.age >= 18 && (p.gender == 'Female' || p.isScSt),
  'Ayushman Bharat': (p) => p.income <= 300000 || p.age >= 70,
  'PM Awas Yojana': (p) => p.noPuccaHouse && p.income <= 900000,
  'MGNREGA': (p) => p.area == 'Rural' && p.age >= 18,
  'PM Mudra Yojana': (p) =>
      p.age >= 18 &&
      (p.occupation == 'Self-employed' || p.occupation == 'Job seeker'),

  // Karnataka schemes (the state check happens in eligibleSchemes)
  'Gruha Lakshmi': (p) =>
      p.gender == 'Female' &&
      p.age >= 18 &&
      p.isFamilyHead &&
      p.rationCard != 'None',
  'Gruha Jyothi': (p) => true, // any household with a domestic connection
  'Anna Bhagya': (p) => p.rationCard == 'BPL',
  'Shakti': (p) => p.gender == 'Female',
  'Yuva Nidhi': (p) => p.age >= 18 && p.isUnemployedGrad,
};

List<Scheme> eligibleSchemes(UserProfile p, List<Scheme> all) {
  return all.where((s) {
    final inState = s.state == 'All' || s.state == p.state;
    final rule = _rules[s.title];
    return inState && rule != null && rule(p);
  }).toList();
}