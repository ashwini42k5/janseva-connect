import '../models/scheme.dart';

// Central schemes (state defaults to 'All').
// Sample data. Verify all details on the official portals before real use.
const allSchemes = [
  Scheme(
    title: 'PM-KISAN',
    category: 'Farmers',
    level: 'Central',
    desc: 'Income support for farmer families',
    benefits:
        '₹6,000 per year, paid in three instalments of ₹2,000 directly to the bank account.',
    eligibility:
        'Farmer families owning cultivable land, subject to the exclusion criteria on the official portal.',
    documents:
        'Aadhaar, land records, bank passbook, mobile number linked with Aadhaar',
    steps: [
      'Visit the official PM-KISAN website',
      'Open Farmers Corner and choose New Farmer Registration',
      'Enter Aadhaar, mobile number and state, then fill in land and bank details',
      'Complete e-KYC and submit the form',
      'Check progress using Know Your Status',
    ],
    url: 'https://pmkisan.gov.in',
  ),
  Scheme(
    title: 'Pradhan Mantri Fasal Bima Yojana',
    category: 'Farmers',
    level: 'Central',
    desc: 'Crop insurance against loss and damage',
    benefits:
        'Insurance cover for crop loss from natural calamities, pests and diseases, with a low premium paid by the farmer.',
    eligibility:
        'Farmers growing notified crops in notified areas, including tenant farmers and sharecroppers.',
    documents:
        'Aadhaar, land records or tenancy proof, bank passbook, sowing declaration',
    steps: [
      'Check the notified crops and last date for your area',
      'Apply through your bank, a Common Service Centre or the official portal',
      'Fill in crop and land details and pay the premium',
      'Keep the receipt and policy details safe',
    ],
    url: 'https://pmfby.gov.in',
  ),
  Scheme(
    title: 'National Scholarship Portal',
    category: 'Students',
    level: 'Central',
    desc: 'One portal for many scholarships',
    benefits:
        'Access to central and state scholarships, including pre-matric, post-matric and merit-based schemes.',
    eligibility:
        'Students who meet the criteria of each scholarship, such as course, marks, category and family income.',
    documents:
        'Aadhaar, marksheets, income certificate, bank passbook, bonafide certificate',
    steps: [
      'Visit the National Scholarship Portal and choose New Registration',
      'Log in and fill in the application form',
      'Upload the required documents',
      'Submit the form and take a printout',
      'Your institute verifies the application',
    ],
    url: 'https://scholarships.gov.in',
  ),
  Scheme(
    title: 'PM Kaushal Vikas Yojana (Skill India)',
    category: 'Jobs',
    level: 'Central',
    desc: 'Free short-term skill training',
    benefits:
        'Free skill training with assessment and a certificate recognised by industry.',
    eligibility:
        'Indian youth looking for skill training, as per the norms of each course.',
    documents: 'Aadhaar, bank account details, education certificates',
    steps: [
      'Visit the Skill India website',
      'Search for courses and nearby training centres',
      'Register and enrol in a course',
      'Complete the training and the assessment',
      'Collect your certificate',
    ],
    url: 'https://www.skillindia.gov.in',
  ),
  Scheme(
    title: 'Beti Bachao Beti Padhao',
    category: 'Women',
    level: 'Central',
    desc: 'Girl child welfare and education',
    benefits:
        'Awareness and support for girls\' survival, protection and education through district programmes. It does not give direct cash benefits.',
    eligibility:
        'Girl children and their families, through district-level programmes.',
    documents: 'Birth certificate, Aadhaar',
    steps: [
      'Contact your nearest Anganwadi centre or district women and child development office',
      'Ask about local programmes and support for girls\' education',
    ],
    url: 'https://wcd.gov.in',
  ),
  Scheme(
    title: 'Sukanya Samriddhi Yojana',
    category: 'Women',
    level: 'Central',
    desc: 'Savings account for a girl child',
    benefits:
        'Government-backed small savings account with interest set by the government each quarter and tax benefits as per the rules.',
    eligibility:
        'Parents or guardians can open an account for a girl child below 10 years of age. Deposit limits apply each year.',
    documents:
        'Girl\'s birth certificate, parent or guardian ID and address proof, photographs',
    steps: [
      'Visit a post office or an authorised bank',
      'Collect and fill in the account opening form',
      'Submit the form with documents',
      'Make the first deposit and collect the passbook',
    ],
    url: 'https://www.indiapost.gov.in',
  ),
  Scheme(
    title: 'PM Ujjwala Yojana',
    category: 'Women',
    level: 'Central',
    desc: 'LPG connection for eligible households',
    benefits: 'A free LPG connection for women from eligible poor households.',
    eligibility:
        'Adult women from eligible poor households who do not already have an LPG connection.',
    documents:
        'Aadhaar, ration card or household proof, bank passbook, passport photo',
    steps: [
      'Visit the official portal or your nearest LPG distributor',
      'Fill in the application and KYC form',
      'Submit the documents',
      'The distributor verifies your details and arranges the connection',
    ],
    url: 'https://www.pmuy.gov.in',
  ),
  Scheme(
    title: 'Stand-Up India',
    category: 'Women',
    level: 'Central',
    desc: 'Loans for women and SC/ST entrepreneurs',
    benefits:
        'Bank loans between ₹10 lakh and ₹1 crore for starting a new enterprise.',
    eligibility:
        'Women or SC/ST entrepreneurs above 18 years starting a first-time enterprise in manufacturing, services or trading.',
    documents:
        'Aadhaar, PAN, address proof, business plan, caste certificate if applicable',
    steps: [
      'Prepare a simple business plan',
      'Register on the Stand-Up India portal',
      'Apply for the loan online or at a bank branch',
      'The bank reviews your plan and sanctions the loan',
    ],
    url: 'https://www.standupmitra.in',
  ),
  Scheme(
    title: 'Ayushman Bharat',
    category: 'Health',
    level: 'Central',
    desc: 'Health cover for families',
    benefits:
        'Cashless treatment up to ₹5 lakh per family per year at empanelled hospitals.',
    eligibility:
        'Families identified through the official database. Check your eligibility on the official website or at a Common Service Centre.',
    documents: 'Aadhaar, ration card, Ayushman card if issued',
    steps: [
      'Check eligibility on the official PM-JAY website',
      'Visit an empanelled hospital\'s Ayushman Mitra desk or a Common Service Centre',
      'Verify your identity and get your Ayushman card',
      'Use the card for cashless treatment at empanelled hospitals',
    ],
    url: 'https://pmjay.gov.in',
  ),
  Scheme(
    title: 'PM Awas Yojana',
    category: 'Housing',
    level: 'Central',
    desc: 'Affordable housing support',
    benefits:
        'Financial help for building or buying a house. Urban and rural versions have different rules.',
    eligibility:
        'Families without a pucca house who meet the income and other criteria. Rules differ for urban and rural areas.',
    documents: 'Aadhaar, income proof, bank passbook, address or land proof',
    steps: [
      'Decide whether you apply under the Urban or Gramin scheme',
      'Visit the official PMAY portal or your local municipal or panchayat office',
      'Fill in the application with your details',
      'Submit the documents and note the application number',
    ],
    url: 'https://pmaymis.gov.in',
  ),
  Scheme(
    title: 'MGNREGA',
    category: 'Jobs',
    level: 'Central',
    desc: 'Rural wage employment',
    benefits:
        'At least 100 days of wage employment per year for rural households.',
    eligibility:
        'Adult members of rural households willing to do unskilled manual work.',
    documents: 'Aadhaar, bank account, photographs, job card',
    steps: [
      'Apply for a job card at your Gram Panchayat',
      'Submit the application with photographs',
      'Receive your job card',
      'Apply for work in writing at the Gram Panchayat',
    ],
    url: 'https://nrega.nic.in',
  ),
  Scheme(
    title: 'PM Mudra Yojana',
    category: 'Jobs',
    level: 'Central',
    desc: 'Loans for small businesses',
    benefits:
        'Collateral-free loans up to ₹10 lakh in three stages: Shishu (up to ₹50,000), Kishor (₹50,000 to ₹5 lakh) and Tarun (₹5 lakh to ₹10 lakh).',
    eligibility:
        'Individuals and small businesses in manufacturing, trading or services that need a loan up to ₹10 lakh.',
    documents:
        'Aadhaar, PAN, address proof, business proof or plan, bank statements',
    steps: [
      'Choose the loan category that fits your need',
      'Visit a bank, NBFC or microfinance institution, or apply online',
      'Fill in the application and submit the documents',
      'The lender verifies and sanctions the loan',
    ],
    url: 'https://www.mudra.org.in',
  ),
];