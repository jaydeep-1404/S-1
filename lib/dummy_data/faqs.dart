
dynamic faqs = [
  // Type: Trip Info
  FaqItemModel(
    id: '1',
    question: 'Where can I find my full trip details?',
    answer: 'Your trip overview, day plans, and services are on the Home screen.',
    type: 'tripInfo',
    isExpanded: true,
  ),
  FaqItemModel(
    id: '2',
    question: 'Will I get reminders for pickups or activities?',
    answer: 'Yes, you\'ll receive push notifications and in-app reminders for all scheduled pickups and activities.',
    type: 'tripInfo',
  ),
  FaqItemModel(
    id: '3',
    question: 'Can I download the entire itinerary?',
    answer: 'Yes, you can download your complete itinerary as a PDF from the trip details page.',
    type: 'tripInfo',
  ),
  FaqItemModel(
    id: '9',
    question: 'What should I do if a tour guide is late?',
    answer: 'Wait for 10 minutes and then report the issue via the Help section or call our support.',
    type: 'tripInfo',
  ),
  FaqItemModel(
    id: '10',
    question: 'Can I make changes to my day plan?',
    answer: 'Yes, minor changes can be requested through your assigned travel agent.',
    type: 'tripInfo',
  ),

  // Type: Documents
  FaqItemModel(
    id: '4',
    question: 'How do I download my hotel voucher?',
    answer: 'Go to your trip details and tap on the hotel booking. You\'ll find a download button for your voucher.',
    type: 'documents',
  ),
  FaqItemModel(
    id: '5',
    question: 'Can I view PDF documents inside the app?',
    answer: 'Yes, all PDF documents can be viewed directly within the app without needing external applications.',
    type: 'documents',
  ),
  FaqItemModel(
    id: '6',
    question: 'Where can I find all my travel-related files?',
    answer: 'All your travel documents are organized in the Documents section, accessible from the main menu.',
    type: 'documents',
  ),
  FaqItemModel(
    id: '11',
    question: 'What if a document fails to download?',
    answer: 'Check your internet connection and try again. If the issue persists, contact support.',
    type: 'documents',
  ),
  FaqItemModel(
    id: '12',
    question: 'Are my documents accessible offline?',
    answer: 'Yes, once downloaded, documents are stored locally and can be accessed offline.',
    type: 'documents',
  ),

  // Type: Support
  FaqItemModel(
    id: '7',
    question: 'How do I contact support?',
    answer: 'You can contact support through the Help section in the app menu or email us directly at support@travelapp.com.',
    type: 'support',
  ),
  FaqItemModel(
    id: '8',
    question: 'How long does it take to get a reply?',
    answer: 'We usually respond to tickets within 24 hours.',
    type: 'support',
    isExpanded: true,
  ),
  FaqItemModel(
    id: '13',
    question: 'Can I chat with a live agent?',
    answer: 'Yes, live chat is available from 9am to 9pm IST in the Help section.',
    type: 'support',
  ),
  FaqItemModel(
    id: '14',
    question: 'How do I track the status of my ticket?',
    answer: 'All support tickets and their statuses are visible under the My Tickets section.',
    type: 'support',
  ),

  // Type: Payments
  FaqItemModel(
    id: '15',
    question: 'What payment methods are supported?',
    answer: 'We accept credit/debit cards, UPI, and net banking for most transactions.',
    type: 'payments',
  ),
  FaqItemModel(
    id: '16',
    question: 'Can I get a refund if I cancel a service?',
    answer: 'Refund eligibility depends on the cancellation policy of the respective service provider.',
    type: 'payments',
  ),
  FaqItemModel(
    id: '17',
    question: 'Where can I download my payment receipt?',
    answer: 'Receipts are available under the Payments section in your profile.',
    type: 'payments',
  ),

  // Type: App Usage
  FaqItemModel(
    id: '18',
    question: 'Is the app available offline?',
    answer: 'Core features like itinerary and documents are available offline once downloaded.',
    type: 'appUsage',
  ),
  FaqItemModel(
    id: '19',
    question: 'How do I change the app language?',
    answer: 'Go to Settings > Language to choose your preferred language.',
    type: 'appUsage',
  ),
  FaqItemModel(
    id: '20',
    question: 'How can I update the app?',
    answer: 'Visit the App Store or Google Play Store and check for updates under "My apps".',
    type: 'appUsage',
  ),
];


class FaqItemModel {
  String? id;
  String? question;
  String? answer;
  String? type;
  bool? isExpanded;

  FaqItemModel({
    this.id,
    this.question,
    this.answer,
    this.type,
    this.isExpanded,
  }) {
    id = id ?? '';
    question = question ?? '';
    answer = answer ?? '';
    type = type ?? '';
    isExpanded = isExpanded ?? false;
  }
}