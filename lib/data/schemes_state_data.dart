import '../models/scheme.dart';

// Sample data. Verify all details on the official portals before real use.
const stateSchemes = [
  Scheme(
    title: 'Gruha Lakshmi',
    category: 'Women',
    level: 'State',
    state: 'Karnataka',
    desc: 'Monthly financial help for women heads of families',
    benefits:
        '₹2,000 per month paid directly into the bank account of the woman head of the family.',
    eligibility:
        'Women heads of eligible families in Karnataka, as per the government\'s criteria. Some exclusions apply, so check the official portal.',
    documents:
        'Aadhaar, ration card, bank passbook linked with Aadhaar, mobile number',
    steps: [
      'Visit the Seva Sindhu portal or your nearest Karnataka One or Grama One centre',
      'Register using your ration card number and Aadhaar details',
      'Enter your bank account details and submit the application',
      'Note your application number and track the status on the portal',
    ],
    url: 'https://sevasindhu.karnataka.gov.in',
  ),
  Scheme(
    title: 'Gruha Jyothi',
    category: 'Housing',
    level: 'State',
    state: 'Karnataka',
    desc: 'Free electricity for households',
    benefits:
        'Free electricity up to 200 units per month for eligible domestic consumers, under the scheme\'s consumption rules.',
    eligibility:
        'Domestic (residential) electricity consumers in Karnataka. Check the official portal for the consumption rules.',
    documents:
        'Electricity account (RR) number, Aadhaar, mobile number, address proof',
    steps: [
      'Visit the Seva Sindhu portal, your ESCOM office, or a Karnataka One centre',
      'Enter your electricity account number and Aadhaar details',
      'Submit the application and note the acknowledgement number',
      'Check your electricity bill to confirm the benefit is applied',
    ],
    url: 'https://sevasindhu.karnataka.gov.in',
  ),
  Scheme(
    title: 'Anna Bhagya',
    category: 'Housing',
    level: 'State',
    state: 'Karnataka',
    desc: 'Food security for eligible households',
    benefits:
        'Free food grains for eligible households through ration shops. The quantity and the mode of delivery are decided by the government, so check the official site.',
    eligibility:
        'Families holding BPL or Antyodaya ration cards in Karnataka.',
    documents: 'Ration card, Aadhaar, bank passbook',
    steps: [
      'If you have no ration card, apply through the Food and Civil Supplies (Ahara) department or Seva Sindhu',
      'Keep your ration card linked with Aadhaar and your bank account',
      'Collect your grains from your fair price shop every month',
    ],
    url: 'https://ahara.karnataka.gov.in',
  ),
  Scheme(
    title: 'Shakti',
    category: 'Women',
    level: 'State',
    state: 'Karnataka',
    desc: 'Free bus travel for women',
    benefits:
        'Free travel for women residents of Karnataka in eligible state-run buses within the state. Some premium services may be excluded.',
    eligibility: 'Women who are residents of Karnataka.',
    documents:
        'A valid government photo ID showing Karnataka residence. Check whether a Shakti smart card is required.',
    steps: [
      'Check the official site to confirm which bus services are covered',
      'Carry your valid photo ID or Shakti card when you travel',
      'Board an eligible bus and ask the conductor for a free (zero-fare) ticket',
    ],
    url: 'https://sevasindhu.karnataka.gov.in',
  ),
  Scheme(
    title: 'Yuva Nidhi',
    category: 'Jobs',
    level: 'State',
    state: 'Karnataka',
    desc: 'Unemployment allowance for graduates and diploma holders',
    benefits:
        'A monthly allowance for eligible unemployed graduates and diploma holders for a limited period: ₹3,000 for graduates and ₹1,500 for diploma holders.',
    eligibility:
        'Karnataka residents who recently completed a degree or diploma and are still unemployed, as per the scheme rules. Check the official portal for the pass-out years and conditions.',
    documents:
        'Aadhaar, degree or diploma certificate, proof of Karnataka residence, bank passbook',
    steps: [
      'Visit the Seva Sindhu portal and find Yuva Nidhi',
      'Register with your Aadhaar and certificate details',
      'Submit your bank details and the self-declaration of unemployment',
      'Confirm your unemployment status every month as the scheme requires',
    ],
    url: 'https://sevasindhu.karnataka.gov.in',
  ),
];

// Kannada text. Keys = English titles above.
const Map<String, Map<String, dynamic>> knStateData = {
  'Gruha Lakshmi': {
    'title': 'ಗೃಹ ಲಕ್ಷ್ಮಿ',
    'desc': 'ಕುಟುಂಬದ ಮಹಿಳಾ ಯಜಮಾನಿಗೆ ಮಾಸಿಕ ಆರ್ಥಿಕ ನೆರವು',
    'benefits':
        'ಕುಟುಂಬದ ಮಹಿಳಾ ಯಜಮಾನಿಯ ಬ್ಯಾಂಕ್ ಖಾತೆಗೆ ತಿಂಗಳಿಗೆ ₹2,000 ನೇರವಾಗಿ ಜಮೆ.',
    'eligibility':
        'ಸರ್ಕಾರದ ಮಾನದಂಡದ ಪ್ರಕಾರ ಕರ್ನಾಟಕದ ಅರ್ಹ ಕುಟುಂಬಗಳ ಮಹಿಳಾ ಯಜಮಾನಿಯರು. ಕೆಲವು ಹೊರಗಿಡುವಿಕೆಗಳು ಅನ್ವಯಿಸುತ್ತವೆ, ಅಧಿಕೃತ ಪೋರ್ಟಲ್‌ನಲ್ಲಿ ಪರಿಶೀಲಿಸಿ.',
    'documents':
        'ಆಧಾರ್, ಪಡಿತರ ಚೀಟಿ, ಆಧಾರ್‌ಗೆ ಜೋಡಿಸಿದ ಬ್ಯಾಂಕ್ ಪಾಸ್‌ಬುಕ್, ಮೊಬೈಲ್ ಸಂಖ್ಯೆ',
    'steps': [
      'ಸೇವಾ ಸಿಂಧು ಪೋರ್ಟಲ್ ಅಥವಾ ನಿಮ್ಮ ಹತ್ತಿರದ ಕರ್ನಾಟಕ ಒನ್ ಅಥವಾ ಗ್ರಾಮ ಒನ್ ಕೇಂದ್ರಕ್ಕೆ ಭೇಟಿ ನೀಡಿ',
      'ನಿಮ್ಮ ಪಡಿತರ ಚೀಟಿ ಸಂಖ್ಯೆ ಮತ್ತು ಆಧಾರ್ ವಿವರಗಳೊಂದಿಗೆ ನೋಂದಣಿ ಮಾಡಿ',
      'ಬ್ಯಾಂಕ್ ಖಾತೆ ವಿವರ ನಮೂದಿಸಿ ಅರ್ಜಿ ಸಲ್ಲಿಸಿ',
      'ಅರ್ಜಿ ಸಂಖ್ಯೆಯನ್ನು ಗುರುತಿಟ್ಟುಕೊಂಡು ಪೋರ್ಟಲ್‌ನಲ್ಲಿ ಸ್ಥಿತಿಯನ್ನು ಪರಿಶೀಲಿಸಿ',
    ],
  },
  'Gruha Jyothi': {
    'title': 'ಗೃಹ ಜ್ಯೋತಿ',
    'desc': 'ಮನೆಗಳಿಗೆ ಉಚಿತ ವಿದ್ಯುತ್',
    'benefits':
        'ಯೋಜನೆಯ ಬಳಕೆ ನಿಯಮಗಳ ಪ್ರಕಾರ, ಅರ್ಹ ಗೃಹ ಬಳಕೆದಾರರಿಗೆ ತಿಂಗಳಿಗೆ 200 ಯೂನಿಟ್‌ವರೆಗೆ ಉಚಿತ ವಿದ್ಯುತ್.',
    'eligibility':
        'ಕರ್ನಾಟಕದ ಗೃಹ (ವಸತಿ) ವಿದ್ಯುತ್ ಬಳಕೆದಾರರು. ಬಳಕೆಯ ನಿಯಮಗಳಿಗಾಗಿ ಅಧಿಕೃತ ಪೋರ್ಟಲ್ ಪರಿಶೀಲಿಸಿ.',
    'documents':
        'ವಿದ್ಯುತ್ ಖಾತೆ (ಆರ್‌ಆರ್) ಸಂಖ್ಯೆ, ಆಧಾರ್, ಮೊಬೈಲ್ ಸಂಖ್ಯೆ, ವಿಳಾಸ ಪುರಾವೆ',
    'steps': [
      'ಸೇವಾ ಸಿಂಧು ಪೋರ್ಟಲ್, ನಿಮ್ಮ ಎಸ್ಕಾಂ ಕಚೇರಿ ಅಥವಾ ಕರ್ನಾಟಕ ಒನ್ ಕೇಂದ್ರಕ್ಕೆ ಭೇಟಿ ನೀಡಿ',
      'ನಿಮ್ಮ ವಿದ್ಯುತ್ ಖಾತೆ ಸಂಖ್ಯೆ ಮತ್ತು ಆಧಾರ್ ವಿವರಗಳನ್ನು ನಮೂದಿಸಿ',
      'ಅರ್ಜಿ ಸಲ್ಲಿಸಿ ಸ್ವೀಕೃತಿ ಸಂಖ್ಯೆಯನ್ನು ಗುರುತಿಟ್ಟುಕೊಳ್ಳಿ',
      'ನಿಮ್ಮ ವಿದ್ಯುತ್ ಬಿಲ್‌ನಲ್ಲಿ ಸೌಲಭ್ಯ ಅನ್ವಯವಾಗಿದೆಯೇ ಎಂದು ಪರಿಶೀಲಿಸಿ',
    ],
  },
  'Anna Bhagya': {
    'title': 'ಅನ್ನ ಭಾಗ್ಯ',
    'desc': 'ಅರ್ಹ ಕುಟುಂಬಗಳಿಗೆ ಆಹಾರ ಭದ್ರತೆ',
    'benefits':
        'ಪಡಿತರ ಅಂಗಡಿಗಳ ಮೂಲಕ ಅರ್ಹ ಕುಟುಂಬಗಳಿಗೆ ಉಚಿತ ಆಹಾರ ಧಾನ್ಯ. ಪ್ರಮಾಣ ಮತ್ತು ವಿತರಣಾ ವಿಧಾನವನ್ನು ಸರ್ಕಾರ ನಿರ್ಧರಿಸುತ್ತದೆ, ಅಧಿಕೃತ ವೆಬ್‌ಸೈಟ್‌ನಲ್ಲಿ ಪರಿಶೀಲಿಸಿ.',
    'eligibility':
        'ಕರ್ನಾಟಕದಲ್ಲಿ ಬಿಪಿಎಲ್ ಅಥವಾ ಅಂತ್ಯೋದಯ ಪಡಿತರ ಚೀಟಿ ಹೊಂದಿರುವ ಕುಟುಂಬಗಳು.',
    'documents': 'ಪಡಿತರ ಚೀಟಿ, ಆಧಾರ್, ಬ್ಯಾಂಕ್ ಪಾಸ್‌ಬುಕ್',
    'steps': [
      'ಪಡಿತರ ಚೀಟಿ ಇಲ್ಲದಿದ್ದರೆ ಆಹಾರ ಮತ್ತು ನಾಗರಿಕ ಸರಬರಾಜು (ಆಹಾರ) ಇಲಾಖೆ ಅಥವಾ ಸೇವಾ ಸಿಂಧು ಮೂಲಕ ಅರ್ಜಿ ಸಲ್ಲಿಸಿ',
      'ನಿಮ್ಮ ಪಡಿತರ ಚೀಟಿಯನ್ನು ಆಧಾರ್ ಮತ್ತು ಬ್ಯಾಂಕ್ ಖಾತೆಗೆ ಜೋಡಿಸಿ',
      'ಪ್ರತಿ ತಿಂಗಳು ನಿಮ್ಮ ನ್ಯಾಯಬೆಲೆ ಅಂಗಡಿಯಲ್ಲಿ ಧಾನ್ಯ ಪಡೆಯಿರಿ',
    ],
  },
  'Shakti': {
    'title': 'ಶಕ್ತಿ',
    'desc': 'ಮಹಿಳೆಯರಿಗೆ ಉಚಿತ ಬಸ್ ಪ್ರಯಾಣ',
    'benefits':
        'ಕರ್ನಾಟಕದ ಮಹಿಳಾ ನಿವಾಸಿಗಳಿಗೆ ರಾಜ್ಯದೊಳಗೆ ಅರ್ಹ ಸರ್ಕಾರಿ ಬಸ್‌ಗಳಲ್ಲಿ ಉಚಿತ ಪ್ರಯಾಣ. ಕೆಲವು ಪ್ರೀಮಿಯಂ ಸೇವೆಗಳು ಸೇರಿರುವುದಿಲ್ಲ.',
    'eligibility': 'ಕರ್ನಾಟಕದ ನಿವಾಸಿಗಳಾದ ಮಹಿಳೆಯರು.',
    'documents':
        'ಕರ್ನಾಟಕದ ನಿವಾಸ ತೋರಿಸುವ ಮಾನ್ಯ ಸರ್ಕಾರಿ ಗುರುತಿನ ಚೀಟಿ. ಶಕ್ತಿ ಸ್ಮಾರ್ಟ್ ಕಾರ್ಡ್ ಅಗತ್ಯವಿದೆಯೇ ಎಂದು ಪರಿಶೀಲಿಸಿ.',
    'steps': [
      'ಯಾವ ಬಸ್ ಸೇವೆಗಳು ಒಳಗೊಂಡಿವೆ ಎಂದು ಅಧಿಕೃತ ವೆಬ್‌ಸೈಟ್‌ನಲ್ಲಿ ಪರಿಶೀಲಿಸಿ',
      'ಪ್ರಯಾಣಿಸುವಾಗ ನಿಮ್ಮ ಮಾನ್ಯ ಗುರುತಿನ ಚೀಟಿ ಅಥವಾ ಶಕ್ತಿ ಕಾರ್ಡ್ ಜೊತೆಗಿರಲಿ',
      'ಅರ್ಹ ಬಸ್ ಹತ್ತಿ ಕಂಡಕ್ಟರ್‌ನಿಂದ ಉಚಿತ (ಶೂನ್ಯ ದರ) ಟಿಕೆಟ್ ಪಡೆಯಿರಿ',
    ],
  },
  'Yuva Nidhi': {
    'title': 'ಯುವ ನಿಧಿ',
    'desc': 'ಪದವೀಧರರು ಮತ್ತು ಡಿಪ್ಲೊಮಾ ಪಡೆದವರಿಗೆ ನಿರುದ್ಯೋಗ ಭತ್ಯೆ',
    'benefits':
        'ಸೀಮಿತ ಅವಧಿಗೆ ಅರ್ಹ ನಿರುದ್ಯೋಗಿ ಪದವೀಧರರು ಮತ್ತು ಡಿಪ್ಲೊಮಾ ಪಡೆದವರಿಗೆ ಮಾಸಿಕ ಭತ್ಯೆ: ಪದವೀಧರರಿಗೆ ₹3,000 ಮತ್ತು ಡಿಪ್ಲೊಮಾ ಪಡೆದವರಿಗೆ ₹1,500.',
    'eligibility':
        'ಇತ್ತೀಚೆಗೆ ಪದವಿ ಅಥವಾ ಡಿಪ್ಲೊಮಾ ಪೂರ್ಣಗೊಳಿಸಿ ಇನ್ನೂ ನಿರುದ್ಯೋಗಿಗಳಾಗಿರುವ ಕರ್ನಾಟಕದ ನಿವಾಸಿಗಳು, ಯೋಜನೆಯ ನಿಯಮಗಳ ಪ್ರಕಾರ. ಉತ್ತೀರ್ಣ ವರ್ಷ ಮತ್ತು ಷರತ್ತುಗಳಿಗಾಗಿ ಅಧಿಕೃತ ಪೋರ್ಟಲ್ ಪರಿಶೀಲಿಸಿ.',
    'documents':
        'ಆಧಾರ್, ಪದವಿ ಅಥವಾ ಡಿಪ್ಲೊಮಾ ಪ್ರಮಾಣಪತ್ರ, ಕರ್ನಾಟಕ ನಿವಾಸದ ಪುರಾವೆ, ಬ್ಯಾಂಕ್ ಪಾಸ್‌ಬುಕ್',
    'steps': [
      'ಸೇವಾ ಸಿಂಧು ಪೋರ್ಟಲ್‌ನಲ್ಲಿ ಯುವ ನಿಧಿಯನ್ನು ಹುಡುಕಿ',
      'ನಿಮ್ಮ ಆಧಾರ್ ಮತ್ತು ಪ್ರಮಾಣಪತ್ರ ವಿವರಗಳೊಂದಿಗೆ ನೋಂದಣಿ ಮಾಡಿ',
      'ಬ್ಯಾಂಕ್ ವಿವರ ಮತ್ತು ನಿರುದ್ಯೋಗದ ಸ್ವಯಂ ಘೋಷಣೆಯನ್ನು ಸಲ್ಲಿಸಿ',
      'ಯೋಜನೆ ಕೇಳಿದಂತೆ ಪ್ರತಿ ತಿಂಗಳು ನಿಮ್ಮ ನಿರುದ್ಯೋಗ ಸ್ಥಿತಿಯನ್ನು ದೃಢೀಕರಿಸಿ',
    ],
  },
};