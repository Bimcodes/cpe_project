import '../../models/survey_model.dart';
import '../../models/question_model.dart';

/// Survey definitions for the app.
/// To add or modify surveys, edit this list and rebuild the APK.
/// Each survey must have a unique [id].
///
/// QUESTION TYPES:
///   QuestionType.singleChoice   — one option from a list
///   QuestionType.multipleChoice — multiple options (tick all that apply)
///   QuestionType.shortText      — single-line text
///   QuestionType.longText       — multi-line text
///   QuestionType.number         — numeric value
///   QuestionType.date           — date picker
///
/// NOTE ON CONDITIONAL QUESTIONS (e.g., "If X was selected, specify..."):
///   These are added as optional follow-up questions. Enumerators skip them
///   when the triggering condition does not apply.

final List<SurveyModel> appSurveys = [
  // ═══════════════════════════════════════════════════════════════════════════
  // SURVEY 1: AI Awareness & Adoption Survey
  // ═══════════════════════════════════════════════════════════════════════════
  SurveyModel(
    id: 'ai_awareness_survey_001',
    title: 'AI Awareness & Adoption Survey',
    description:
        'A survey on awareness and use of Artificial Intelligence tools in the Southwest region.',
    estimatedMinutes: 15,
    questions: [

      // ───────────────────────────────────────────────────────────────────────
      // SECTION 1: DEMOGRAPHICS
      // ───────────────────────────────────────────────────────────────────────

      QuestionModel(
        id: 's1_q1_age_group',
        type: QuestionType.singleChoice,
        text: '[Section 1 — Demographics]\n\n'
            '1. Age Group',
        options: [
          '18 - 25 years',
          '26 - 35 years',
          '36 - 50 years',
          '51 years and above',
        ],
        isRequired: true,
      ),

      QuestionModel(
        id: 's1_q2_location',
        type: QuestionType.singleChoice,
        text: '2. State and Primary Location\n'
            '(Please specify LGA or specific location if prompted)',
        options: [
          'Lagos State (Specify LGA)',
          'Osun State - Ife / Environs',
          'Osun State - Other',
          'Other Southwest State (Specify)',
        ],
        isRequired: true,
      ),

      QuestionModel(
        id: 's1_q2b_location_specify',
        type: QuestionType.shortText,
        text: '2b. If Lagos State or Other Southwest State was selected, '
            'please specify the location (LGA or State Name):',
        hint: 'e.g. Surulere LGA, Lagos / Ekiti State',
        isRequired: false,
      ),

      QuestionModel(
        id: 's1_q3_occupation',
        type: QuestionType.singleChoice,
        text: '3. Current Occupation / Status',
        options: [
          'University / Tertiary Student',
          'Educator / Teacher',
          'Agriculture / Farming',
          'Small Business Owner / Trader',
          'Corporate / Tech Professional',
          'Unemployed / Other',
        ],
        isRequired: true,
      ),

      QuestionModel(
        id: 's1_q4_education',
        type: QuestionType.singleChoice,
        text: '4. Highest Level of Education',
        options: [
          'Secondary School (SSCE)',
          'OND / NCE',
          'Bachelor\'s Degree (BSc, BA, etc.)',
          'Postgraduate (MSc, PhD)',
        ],
        isRequired: true,
      ),

      // ───────────────────────────────────────────────────────────────────────
      // SECTION 2: AWARENESS OF AI TOOLS
      // ───────────────────────────────────────────────────────────────────────

      QuestionModel(
        id: 's2_q1_heard_of_ai',
        type: QuestionType.singleChoice,
        text: '[Section 2 — Awareness of AI Tools]\n\n'
            '1. Have you ever heard of the term '
            '\'Artificial Intelligence\' or \'AI\'?',
        options: [
          'Yes',
          'No',
        ],
        isRequired: true,
      ),

      QuestionModel(
        id: 's2_q2_ai_tools_aware',
        type: QuestionType.multipleChoice,
        text: '2. Which of the following AI tools are you aware of? '
            '(Tick all that apply)',
        options: [
          'ChatGPT',
          'Google Gemini',
          'Meta AI (on WhatsApp/Facebook/Instagram)',
          'Apple Siri / Google Assistant',
          'Microsoft Copilot',
          'Other',
          'None of the above',
        ],
        isRequired: true,
      ),

      QuestionModel(
        id: 's2_q2b_ai_tool_specify',
        type: QuestionType.shortText,
        text: '2b. If \'Other\' was selected, please specify the AI tool:',
        hint: 'Enter the AI tool name',
        isRequired: false,
      ),

      QuestionModel(
        id: 's2_q3_how_heard',
        type: QuestionType.singleChoice,
        text: '3. How did you first hear about AI tools? (Select one)',
        options: [
          'Through school or teachers',
          'Social Media (Twitter, TikTok, Instagram, etc.)',
          'Friends or Family',
          'News (Radio, TV, Newspapers)',
          'Workplace / Colleagues',
          'Other',
        ],
        isRequired: true,
      ),

      // ───────────────────────────────────────────────────────────────────────
      // SECTION 3: ACCESS & INFRASTRUCTURE
      // ───────────────────────────────────────────────────────────────────────

      QuestionModel(
        id: 's3_q1_device',
        type: QuestionType.singleChoice,
        text: '[Section 3 — Access & Infrastructure]\n\n'
            '1. What device do you use most often to connect to the internet?',
        options: [
          'Smartphone (Android / iPhone)',
          'Laptop / Desktop Computer',
          'Tablet',
          'I do not have access to an internet-enabled device',
        ],
        isRequired: true,
      ),

      QuestionModel(
        id: 's3_q2_internet_reliability',
        type: QuestionType.singleChoice,
        text: '2. How would you rate the reliability of your internet '
            'connection in your daily life?',
        options: [
          'Excellent (Always fast and stable)',
          'Good (Usually stable, occasional drops)',
          'Fair (Often slow or unstable)',
          'Poor (Very hard to connect)',
        ],
        isRequired: true,
      ),

      QuestionModel(
        id: 's3_q3_data_cost_limit',
        type: QuestionType.singleChoice,
        text: '3. To what extent does the cost of internet data limit your '
            'ability to use online tools like AI?',
        options: [
          'Always',
          'Often',
          'Sometimes',
          'Rarely',
          'Never',
        ],
        isRequired: true,
      ),

      QuestionModel(
        id: 's3_q4_power_supply',
        type: QuestionType.singleChoice,
        text: '4. How often do power supply issues (e.g., lack of electricity '
            'to charge devices) prevent you from using digital tools?',
        options: [
          'Daily',
          'Weekly',
          'Rarely',
          'Never',
        ],
        isRequired: true,
      ),

      // ───────────────────────────────────────────────────────────────────────
      // SECTION 4: USAGE OF AI TOOLS
      // ───────────────────────────────────────────────────────────────────────

      QuestionModel(
        id: 's4_q1_currently_use_ai',
        type: QuestionType.singleChoice,
        text: '[Section 4 — Usage of AI Tools]\n\n'
            '1. Do you currently use any AI tools (like ChatGPT or Gemini)?',
        options: [
          'Yes',
          'No',
        ],
        isRequired: true,
      ),

      QuestionModel(
        id: 's4_q2_how_often_use',
        type: QuestionType.singleChoice,
        text: '2. If Yes, how often do you use them?',
        options: [
          'Daily',
          'A few times a week',
          'A few times a month',
          'Rarely',
        ],
        isRequired: false,
        hint: 'Skip if you answered No to question 1',
      ),

      QuestionModel(
        id: 's4_q3_primary_purpose',
        type: QuestionType.multipleChoice,
        text: '3. What is the PRIMARY purpose you use AI tools for? '
            '(Select your top two)',
        options: [
          'Schoolwork, assignments, or research',
          'Drafting emails, letters, or messages',
          'Answering general knowledge questions or seeking advice',
          'Business operations, marketing, or agriculture planning',
          'Coding, programming, or technical work',
          'Entertainment (e.g., generating stories, images, or jokes)',
          'Other (Specify)',
        ],
        isRequired: false,
        hint: 'Skip if you answered No to question 1',
      ),

      QuestionModel(
        id: 's4_q3b_purpose_specify',
        type: QuestionType.shortText,
        text: '3b. If \'Other\' was selected, please specify the primary purpose:',
        hint: 'Describe the primary purpose',
        isRequired: false,
      ),

      // ───────────────────────────────────────────────────────────────────────
      // SECTION 5: ACCEPTANCE & PERCEPTION
      // ───────────────────────────────────────────────────────────────────────
      // NOTE: The original Likert grid ("Acceptance and Perception Statements")
      // has been split into individual questions — one per statement —
      // since the app presents questions one at a time.
      // Scale: Strongly Agree | Agree | Neutral | Disagree | Strongly Disagree
      //
      // ⚠️  VERIFY: Statement texts below were inferred from truncated screenshots.
      //    Please confirm and correct them before distributing the APK.

      QuestionModel(
        id: 's5_q1a_trust_info',
        type: QuestionType.singleChoice,
        text: '[Section 5 — Acceptance & Perception]\n\n'
            'Acceptance and Perception Statements\n\n'
            '1a. I trust the information provided by AI tools.',
        // ⚠️ VERIFY: Full statement text above (was truncated as "I trust the infor...")
        options: [
          'Strongly Agree',
          'Agree',
          'Neutral',
          'Disagree',
          'Strongly Disagree',
        ],
        isRequired: true,
      ),

      QuestionModel(
        id: 's5_q1b_believe_beneficial',
        type: QuestionType.singleChoice,
        text: '1b. I believe AI tools can be beneficial to people like me.',
        // ⚠️ VERIFY: Full statement text above (was truncated as "I believe AI tool...")
        options: [
          'Strongly Agree',
          'Agree',
          'Neutral',
          'Disagree',
          'Strongly Disagree',
        ],
        isRequired: true,
      ),

      QuestionModel(
        id: 's5_q2_biggest_concern',
        type: QuestionType.singleChoice,
        text: '2. What is your biggest concern regarding the use of AI? '
            '(Select one)',
        options: [
          'It gives inaccurate or false information',
          'It will take away human jobs',
          'It is too expensive or requires too much data to use',
          'Data privacy and security risks',
          'I do not understand how to use it properly',
          'I have no concerns',
        ],
        isRequired: true,
      ),

    ],
  ),

  // ═══════════════════════════════════════════════════════════════════════════
  // ADD MORE SURVEYS BELOW (copy the SurveyModel block above as a template)
  // ═══════════════════════════════════════════════════════════════════════════
];
