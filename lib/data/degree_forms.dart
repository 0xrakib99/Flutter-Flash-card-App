// Degree (Positive / Comparative / Superlative) for every built-in
// adjective, with its Bangla meaning and 5 example sentences.
// Sentences 1/4/5 keep the word's own examples; sentence 2 uses
// the comparative and sentence 3 the superlative, so every card
// shows all three degrees in use. Long adjectives take more/most,
// -y becomes -ier/-iest, short CVC doubles the consonant
// (big/bigger/biggest, hot/hotter/hottest, sad/sadder/saddest).

import 'verb_examples.dart';

class DegreeForms {
  final String positive;
  final String comparative;
  final String superlative;
  final String meaning;
  const DegreeForms(
    this.positive,
    this.comparative,
    this.superlative,
    this.meaning,
  );
}

const degreeFormsList = <DegreeForms>[
  DegreeForms('happy', 'happier', 'happiest', 'খুশি'),
  DegreeForms('sad', 'sadder', 'saddest', 'মন খারাপ'),
  DegreeForms('tired', 'more tired', 'most tired', 'ক্লান্ত'),
  DegreeForms('busy', 'busier', 'busiest', 'ব্যস্ত'),
  DegreeForms('clean', 'cleaner', 'cleanest', 'পরিষ্কার'),
  DegreeForms('hungry', 'hungrier', 'hungriest', 'ক্ষুধার্ত'),
  DegreeForms('thirsty', 'thirstier', 'thirstiest', 'তৃষ্ণার্ত'),
  DegreeForms('delicious', 'more delicious', 'most delicious', 'সুস্বাদু'),
  DegreeForms('sweet', 'sweeter', 'sweetest', 'মিষ্টি'),
  DegreeForms('sour', 'sourer', 'sourest', 'টক'),
  DegreeForms('spicy', 'spicier', 'spiciest', 'ঝাল'),
  DegreeForms('fresh', 'fresher', 'freshest', 'তাজা'),
  DegreeForms('hot', 'hotter', 'hottest', 'গরম'),
  DegreeForms('cold', 'colder', 'coldest', 'ঠান্ডা'),
  DegreeForms('cheap', 'cheaper', 'cheapest', 'সস্তা'),
  DegreeForms('expensive', 'more expensive', 'most expensive', 'দামি'),
  DegreeForms('foreign', 'more foreign', 'most foreign', 'বিদেশি'),
  DegreeForms('local', 'more local', 'most local', 'স্থানীয়'),
  DegreeForms('famous', 'more famous', 'most famous', 'বিখ্যাত'),
  DegreeForms('difficult', 'more difficult', 'most difficult', 'কঠিন'),
  DegreeForms('easy', 'easier', 'easiest', 'সহজ'),
  DegreeForms('important', 'more important', 'most important', 'গুরুত্বপূর্ণ'),
  DegreeForms('clever', 'cleverer', 'cleverest', 'বুদ্ধিমান'),
  DegreeForms('regular', 'more regular', 'most regular', 'নিয়মিত'),
  DegreeForms('absent', 'more absent', 'most absent', 'অনুপস্থিত'),
  DegreeForms('present', 'more present', 'most present', 'উপস্থিত'),
  DegreeForms('artificial', 'more artificial', 'most artificial', 'কৃত্রিম'),
  DegreeForms('digital', 'more digital', 'most digital', 'ডিজিটাল'),
  DegreeForms('online', 'more online', 'most online', 'অনলাইন'),
  DegreeForms('wireless', 'more wireless', 'most wireless', 'তারহীন'),
  DegreeForms('electronic', 'more electronic', 'most electronic', 'ইলেকট্রনিক'),
  DegreeForms('natural', 'more natural', 'most natural', 'প্রাকৃতিক'),
  DegreeForms('wild', 'wilder', 'wildest', 'বন্য'),
  DegreeForms('healthy', 'healthier', 'healthiest', 'সুস্থ'),
  DegreeForms('sick', 'sicker', 'sickest', 'অসুস্থ'),
  DegreeForms('weak', 'weaker', 'weakest', 'দুর্বল'),
  DegreeForms('strong', 'stronger', 'strongest', 'শক্তিশালী'),
  DegreeForms('mental', 'more mental', 'most mental', 'মানসিক'),
  DegreeForms('successful', 'more successful', 'most successful', 'সফল'),
  DegreeForms(
    'professional',
    'more professional',
    'most professional',
    'পেশাদার',
  ),
  DegreeForms('afraid', 'more afraid', 'most afraid', 'ভীত'),
  DegreeForms('angry', 'angrier', 'angriest', 'রাগান্বিত'),
  DegreeForms('beautiful', 'more beautiful', 'most beautiful', 'সুন্দর'),
  DegreeForms('big', 'bigger', 'biggest', 'বড়'),
  DegreeForms('brave', 'braver', 'bravest', 'সাহসী'),
  DegreeForms('bright', 'brighter', 'brightest', 'উজ্জ্বল'),
  DegreeForms('careful', 'more careful', 'most careful', 'সতর্ক'),
  DegreeForms('clear', 'clearer', 'clearest', 'স্পষ্ট'),
  DegreeForms(
    'comfortable',
    'more comfortable',
    'most comfortable',
    'আরামদায়ক',
  ),
  DegreeForms('common', 'commoner', 'commonest', 'সাধারণ'),
  DegreeForms('dangerous', 'more dangerous', 'most dangerous', 'বিপজ্জনক'),
  DegreeForms('different', 'more different', 'most different', 'ভিন্ন'),
  DegreeForms('dirty', 'dirtier', 'dirtiest', 'নোংরা'),
  DegreeForms('empty', 'emptier', 'emptiest', 'খালি'),
  DegreeForms('fast', 'faster', 'fastest', 'দ্রুত'),
  DegreeForms('free', 'freer', 'freest', 'মুক্ত'),
  DegreeForms('friendly', 'friendlier', 'friendliest', 'বন্ধুসুলভ'),
  DegreeForms('funny', 'funnier', 'funniest', 'মজার'),
  DegreeForms('hard', 'harder', 'hardest', 'কঠিন'),
  DegreeForms('heavy', 'heavier', 'heaviest', 'ভারী'),
  DegreeForms('helpful', 'more helpful', 'most helpful', 'সহায়ক'),
  DegreeForms(
    'interesting',
    'more interesting',
    'most interesting',
    'আকর্ষণীয়',
  ),
  DegreeForms('kind', 'kinder', 'kindest', 'দয়ালু'),
  DegreeForms('large', 'larger', 'largest', 'বিশাল'),
  DegreeForms('late', 'later', 'latest', 'দেরি'),
  DegreeForms('new', 'newer', 'newest', 'নতুন'),
  DegreeForms('old', 'older', 'oldest', 'পুরনো'),
  DegreeForms('polite', 'politer', 'politest', 'ভদ্র'),
  DegreeForms('poor', 'poorer', 'poorest', 'গরিব'),
  DegreeForms('popular', 'more popular', 'most popular', 'জনপ্রিয়'),
  DegreeForms('quiet', 'quieter', 'quietest', 'শান্ত'),
  DegreeForms('ready', 'readier', 'readiest', 'প্রস্তুত'),
  DegreeForms('rich', 'richer', 'richest', 'ধনী'),
  DegreeForms('safe', 'safer', 'safest', 'নিরাপদ'),
  DegreeForms('serious', 'more serious', 'most serious', 'গম্ভীর'),
  DegreeForms('short', 'shorter', 'shortest', 'খাটো'),
  DegreeForms('small', 'smaller', 'smallest', 'ছোট'),
  DegreeForms('useful', 'more useful', 'most useful', 'উপকারী'),
  DegreeForms('young', 'younger', 'youngest', 'তরুণ'),
  DegreeForms('honest', 'more honest', 'most honest', 'সৎ'),
  DegreeForms('ancient', 'more ancient', 'most ancient', 'প্রাচীন'),
  DegreeForms('curious', 'more curious', 'most curious', 'কৌতূহলী'),
  DegreeForms('generous', 'more generous', 'most generous', 'উদার'),
  DegreeForms('valuable', 'more valuable', 'most valuable', 'মূল্যবান'),
];

final degreeFormsByWord = <String, DegreeForms>{
  for (final f in degreeFormsList) f.positive: f,
};

const degreeExamplesByWord = <String, List<VerbExample>>{
  'happy': [
    VerbExample(
      'She feels happy with family.',
      'সে পরিবারের সঙ্গে খুশি অনুভব করে।',
    ),
    VerbExample(
      'This one is happier than that one.',
      'এটি ওটির চেয়ে বেশি খুশি।',
    ),
    VerbExample(
      'This one is the happiest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে খুশি।',
    ),
    VerbExample('The children are happy today.', 'শিশুরা আজ খুশি।'),
    VerbExample('I feel happy when I see you.', 'তোমাকে দেখলে আমি খুশি হই।'),
  ],
  'sad': [
    VerbExample(
      'He looks sad this evening.',
      'আজ সন্ধ্যায় তাকে মন খারাপ দেখাচ্ছে।',
    ),
    VerbExample(
      'This one is sadder than that one.',
      'এটি ওটির চেয়ে বেশি মন খারাপ।',
    ),
    VerbExample(
      'This one is the saddest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে মন খারাপ।',
    ),
    VerbExample('The sad boy sat alone.', 'মন খারাপ ছেলেটি একা বসেছিল।'),
    VerbExample('She felt sad after the news.', 'খবরটি শুনে তার মন খারাপ হলো।'),
  ],
  'tired': [
    VerbExample('I am tired after work.', 'কাজের পর আমি ক্লান্ত হয়ে পড়ি।'),
    VerbExample(
      'This one is more tired than that one.',
      'এটি ওটির চেয়ে বেশি ক্লান্ত।',
    ),
    VerbExample(
      'This one is the most tired of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ক্লান্ত।',
    ),
    VerbExample(
      'The tired farmer sat under a tree.',
      'ক্লান্ত কৃষকটি একটি গাছের নিচে বসলেন।',
    ),
    VerbExample(
      'She feels tired after cooking.',
      'রান্না করার পর সে ক্লান্ত বোধ করে।',
    ),
  ],
  'busy': [
    VerbExample('Mother is busy cooking today.', 'মা আজ রান্নায় ব্যস্ত আছেন।'),
    VerbExample(
      'This one is busier than that one.',
      'এটি ওটির চেয়ে বেশি ব্যস্ত।',
    ),
    VerbExample(
      'This one is the busiest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ব্যস্ত।',
    ),
    VerbExample(
      'I am busy with my homework.',
      'আমি আমার বাড়ির কাজ নিয়ে ব্যস্ত আছি।',
    ),
    VerbExample(
      'The busy market was full of people.',
      'ব্যস্ত বাজারটি মানুষে ভরা ছিল।',
    ),
  ],
  'clean': [
    VerbExample(
      'Keep your room clean always.',
      'সবসময় তোমার কক্ষ পরিষ্কার রাখো।',
    ),
    VerbExample(
      'This one is cleaner than that one.',
      'এটি ওটির চেয়ে বেশি পরিষ্কার।',
    ),
    VerbExample(
      'This one is the cleanest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে পরিষ্কার।',
    ),
    VerbExample('This water is clean and safe.', 'এই পানি পরিষ্কার ও নিরাপদ।'),
    VerbExample('She wore a clean dress.', 'সে একটি পরিষ্কার পোশাক পরেছিল।'),
  ],
  'hungry': [
    VerbExample('I feel hungry after work.', 'কাজের পর আমার ক্ষুধা লাগে।'),
    VerbExample(
      'This one is hungrier than that one.',
      'এটি ওটির চেয়ে বেশি ক্ষুধার্ত।',
    ),
    VerbExample(
      'This one is the hungriest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ক্ষুধার্ত।',
    ),
    VerbExample(
      'The hungry children ate rice quickly.',
      'ক্ষুধার্ত শিশুরা দ্রুত ভাত খেল।',
    ),
    VerbExample('Are you hungry now?', 'তোমার কি এখন ক্ষুধা লেগেছে?'),
  ],
  'thirsty': [
    VerbExample(
      'He is thirsty after running.',
      'দৌড়ানোর পর সে তৃষ্ণার্ত হয়।',
    ),
    VerbExample(
      'This one is thirstier than that one.',
      'এটি ওটির চেয়ে বেশি তৃষ্ণার্ত।',
    ),
    VerbExample(
      'This one is the thirstiest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে তৃষ্ণার্ত।',
    ),
    VerbExample(
      'The thirsty traveller drank cold water.',
      'তৃষ্ণার্ত যাত্রীটি ঠান্ডা পানি পান করল।',
    ),
    VerbExample(
      'I am thirsty, please give me water.',
      'আমি তৃষ্ণার্ত, দয়া করে আমাকে পানি দাও।',
    ),
  ],
  'delicious': [
    VerbExample('This curry is very delicious.', 'এই তরকারিটি খুব সুস্বাদু।'),
    VerbExample(
      'This one is more delicious than that one.',
      'এটি ওটির চেয়ে বেশি সুস্বাদু।',
    ),
    VerbExample(
      'This one is the most delicious of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে সুস্বাদু।',
    ),
    VerbExample(
      'My mother made a delicious cake.',
      'আমার মা একটি সুস্বাদু কেক বানিয়েছিলেন।',
    ),
    VerbExample(
      'This soup smells delicious.',
      'এই স্যুপটির গন্ধ সুস্বাদু লাগছে।',
    ),
  ],
  'sweet': [
    VerbExample('This mango is very sweet.', 'এই আমটি খুব মিষ্টি।'),
    VerbExample(
      'This one is sweeter than that one.',
      'এটি ওটির চেয়ে বেশি মিষ্টি।',
    ),
    VerbExample(
      'This one is the sweetest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে মিষ্টি।',
    ),
    VerbExample('She likes sweet tea.', 'সে মিষ্টি চা পছন্দ করে।'),
    VerbExample('The baby has a sweet smile.', 'শিশুটির হাসি মিষ্টি।'),
  ],
  'sour': [
    VerbExample('Lemon juice tastes very sour.', 'লেবুর জুস খুব টক লাগে।'),
    VerbExample('This one is sourer than that one.', 'এটি ওটির চেয়ে বেশি টক।'),
    VerbExample(
      'This one is the sourest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে টক।',
    ),
    VerbExample('This green mango is sour.', 'এই কাঁচা আমটি টক।'),
    VerbExample('I do not like sour food.', 'আমি টক খাবার পছন্দ করি না।'),
  ],
  'spicy': [
    VerbExample(
      'Bangladeshi food is often spicy.',
      'বাংলাদেশি খাবার প্রায়ই ঝাল হয়।',
    ),
    VerbExample(
      'This one is spicier than that one.',
      'এটি ওটির চেয়ে বেশি ঝাল।',
    ),
    VerbExample(
      'This one is the spiciest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ঝাল।',
    ),
    VerbExample(
      'This spicy curry is too hot for me.',
      'এই ঝাল তরকারিটি আমার জন্য খুব বেশি ঝাল।',
    ),
    VerbExample('He loves spicy food.', 'সে ঝাল খাবার খুব পছন্দ করে।'),
  ],
  'fresh': [
    VerbExample('Fresh fish tastes very good.', 'তাজা মাছ খেতে খুব ভালো লাগে।'),
    VerbExample(
      'This one is fresher than that one.',
      'এটি ওটির চেয়ে বেশি তাজা।',
    ),
    VerbExample(
      'This one is the freshest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে তাজা।',
    ),
    VerbExample(
      'We bought fresh vegetables this morning.',
      'আমরা আজ সকালে তাজা সবজি কিনেছি।',
    ),
    VerbExample(
      'Fresh air makes me feel good.',
      'তাজা বাতাস আমাকে ভালো বোধ করায়।',
    ),
  ],
  'hot': [
    VerbExample('Hot tea warms me quickly.', 'গরম চা আমাকে দ্রুত উষ্ণ করে।'),
    VerbExample(
      'This one is hotter than that one.',
      'এটি ওটির চেয়ে বেশি গরম।',
    ),
    VerbExample(
      'This one is the hottest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে গরম।',
    ),
    VerbExample('The soup is too hot to eat.', 'স্যুপটি খাওয়ার জন্য খুব গরম।'),
    VerbExample('It is a hot day today.', 'আজ গরমের দিন।'),
  ],
  'cold': [
    VerbExample(
      'Cold water refreshes me instantly.',
      'ঠান্ডা পানি আমাকে সঙ্গে সঙ্গে সতেজ করে।',
    ),
    VerbExample(
      'This one is colder than that one.',
      'এটি ওটির চেয়ে বেশি ঠান্ডা।',
    ),
    VerbExample(
      'This one is the coldest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ঠান্ডা।',
    ),
    VerbExample(
      'The weather is cold this morning.',
      'আজ সকালে আবহাওয়া ঠান্ডা।',
    ),
    VerbExample(
      'She wore a coat in the cold wind.',
      'ঠান্ডা বাতাসে সে একটি কোট পরেছিল।',
    ),
  ],
  'cheap': [
    VerbExample(
      'This hotel is cheap and clean.',
      'এই হোটেলটি সস্তা ও পরিষ্কার।',
    ),
    VerbExample(
      'This one is cheaper than that one.',
      'এটি ওটির চেয়ে বেশি সস্তা।',
    ),
    VerbExample(
      'This one is the cheapest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে সস্তা।',
    ),
    VerbExample('I bought a cheap notebook.', 'আমি একটি সস্তা খাতা কিনেছি।'),
    VerbExample(
      'Vegetables are cheap in this market.',
      'এই বাজারে সবজি সস্তা।',
    ),
  ],
  'expensive': [
    VerbExample(
      'That ticket is very expensive today.',
      'আজ ওই টিকিটটির দাম খুব বেশি।',
    ),
    VerbExample(
      'This one is more expensive than that one.',
      'এটি ওটির চেয়ে বেশি দামি।',
    ),
    VerbExample(
      'This one is the most expensive of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে দামি।',
    ),
    VerbExample('That expensive watch belongs to him.', 'ওই দামি ঘড়িটি তার।'),
    VerbExample(
      'This phone is too expensive for me.',
      'এই ফোনটি আমার জন্য খুব দামি।',
    ),
  ],
  'foreign': [
    VerbExample(
      'He visits many foreign countries yearly.',
      'সে প্রতি বছর অনেক বিদেশি দেশে ভ্রমণ করে।',
    ),
    VerbExample(
      'This one is more foreign than that one.',
      'এটি ওটির চেয়ে বেশি বিদেশি।',
    ),
    VerbExample(
      'This one is the most foreign of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে বিদেশি।',
    ),
    VerbExample(
      'Many foreign tourists visit our country.',
      'অনেক বিদেশি পর্যটক আমাদের দেশে আসেন।',
    ),
    VerbExample(
      'She is learning a foreign language.',
      'সে একটি বিদেশি ভাষা শিখছে।',
    ),
  ],
  'local': [
    VerbExample(
      'Try the local food here today.',
      'আজ এখানে স্থানীয় খাবার চেখে দেখুন।',
    ),
    VerbExample(
      'This one is more local than that one.',
      'এটি ওটির চেয়ে বেশি স্থানীয়।',
    ),
    VerbExample(
      'This one is the most local of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে স্থানীয়।',
    ),
    VerbExample(
      'Local farmers sell rice in the market.',
      'স্থানীয় কৃষকরা বাজারে চাল বিক্রি করেন।',
    ),
    VerbExample(
      'We took a local bus to the village.',
      'আমরা গ্রামে যাওয়ার জন্য একটি স্থানীয় বাস নিলাম।',
    ),
  ],
  'famous': [
    VerbExample(
      'Cox\\\'s Bazar is a famous beach.',
      'কক্সবাজার একটি বিখ্যাত সমুদ্রসৈকত।',
    ),
    VerbExample(
      'This one is more famous than that one.',
      'এটি ওটির চেয়ে বেশি বিখ্যাত।',
    ),
    VerbExample(
      'This one is the most famous of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে বিখ্যাত।',
    ),
    VerbExample('He is a famous singer.', 'তিনি একজন বিখ্যাত গায়ক।'),
    VerbExample(
      'This famous mosque is very old.',
      'এই বিখ্যাত মসজিদটি খুব পুরনো।',
    ),
  ],
  'difficult': [
    VerbExample(
      'This question is difficult for me.',
      'এই প্রশ্নটি আমার জন্য কঠিন।',
    ),
    VerbExample(
      'This one is more difficult than that one.',
      'এটি ওটির চেয়ে বেশি কঠিন।',
    ),
    VerbExample(
      'This one is the most difficult of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে কঠিন।',
    ),
    VerbExample('This maths problem is difficult.', 'এই গণিতের সমস্যাটি কঠিন।'),
    VerbExample('She asked a difficult question.', 'সে একটি কঠিন প্রশ্ন করল।'),
  ],
  'easy': [
    VerbExample('This lesson is easy to understand.', 'এই পাঠটি বোঝা সহজ।'),
    VerbExample(
      'This one is easier than that one.',
      'এটি ওটির চেয়ে বেশি সহজ।',
    ),
    VerbExample(
      'This one is the easiest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে সহজ।',
    ),
    VerbExample('This is an easy question.', 'এটি একটি সহজ প্রশ্ন।'),
    VerbExample(
      'English is easy if you practise daily.',
      'প্রতিদিন অনুশীলন করলে ইংরেজি সহজ।',
    ),
  ],
  'important': [
    VerbExample(
      'Education is important for everyone today.',
      'শিক্ষা আজ সবার জন্যই গুরুত্বপূর্ণ।',
    ),
    VerbExample(
      'This one is more important than that one.',
      'এটি ওটির চেয়ে বেশি গুরুত্বপূর্ণ।',
    ),
    VerbExample(
      'This one is the most important of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে গুরুত্বপূর্ণ।',
    ),
    VerbExample(
      'Water is important for our health.',
      'পানি আমাদের স্বাস্থ্যের জন্য গুরুত্বপূর্ণ।',
    ),
    VerbExample('This is an important meeting.', 'এটি একটি গুরুত্বপূর্ণ সভা।'),
  ],
  'clever': [
    VerbExample(
      'The clever student solved it quickly.',
      'বুদ্ধিমান শিক্ষার্থীটি দ্রুত এটি সমাধান করেছিল।',
    ),
    VerbExample(
      'This one is cleverer than that one.',
      'এটি ওটির চেয়ে বেশি বুদ্ধিমান।',
    ),
    VerbExample(
      'This one is the cleverest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে বুদ্ধিমান।',
    ),
    VerbExample(
      'The clever cat caught the mouse.',
      'বুদ্ধিমান বিড়ালটি ইঁদুরটি ধরল।',
    ),
    VerbExample('She is clever at maths.', 'সে গণিতে বুদ্ধিমান।'),
  ],
  'regular': [
    VerbExample(
      'Regular study brings good results always.',
      'নিয়মিত পড়াশোনা সবসময় ভালো ফলাফল আনে।',
    ),
    VerbExample(
      'This one is more regular than that one.',
      'এটি ওটির চেয়ে বেশি নিয়মিত।',
    ),
    VerbExample(
      'This one is the most regular of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে নিয়মিত।',
    ),
    VerbExample(
      'She is a regular visitor to our house.',
      'সে আমাদের বাড়ির নিয়মিত অতিথি।',
    ),
    VerbExample(
      'Regular exercise keeps us healthy.',
      'নিয়মিত ব্যায়াম আমাদের সুস্থ রাখে।',
    ),
  ],
  'absent': [
    VerbExample(
      'Two students are absent today unfortunately.',
      'দুর্ভাগ্যবশত আজ দুজন শিক্ষার্থী অনুপস্থিত।',
    ),
    VerbExample(
      'This one is more absent than that one.',
      'এটি ওটির চেয়ে বেশি অনুপস্থিত।',
    ),
    VerbExample(
      'This one is the most absent of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে অনুপস্থিত।',
    ),
    VerbExample(
      'The teacher was absent yesterday.',
      'শিক্ষক গতকাল অনুপস্থিত ছিলেন।',
    ),
    VerbExample(
      'An absent student missed the lesson.',
      'একজন অনুপস্থিত ছাত্র পাঠটি মিস করল।',
    ),
  ],
  'present': [
    VerbExample('All students are present today.', 'আজ সব শিক্ষার্থী উপস্থিত।'),
    VerbExample(
      'This one is more present than that one.',
      'এটি ওটির চেয়ে বেশি উপস্থিত।',
    ),
    VerbExample(
      'This one is the most present of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে উপস্থিত।',
    ),
    VerbExample(
      'The teacher is present in the classroom.',
      'শিক্ষক শ্রেণিকক্ষে উপস্থিত আছেন।',
    ),
    VerbExample(
      'Every present student got a book.',
      'উপস্থিত প্রত্যেক ছাত্র একটি বই পেল।',
    ),
  ],
  'artificial': [
    VerbExample(
      'Artificial intelligence is growing fast.',
      'কৃত্রিম বুদ্ধিমত্তা দ্রুত বাড়ছে।',
    ),
    VerbExample(
      'This one is more artificial than that one.',
      'এটি ওটির চেয়ে বেশি কৃত্রিম।',
    ),
    VerbExample(
      'This one is the most artificial of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে কৃত্রিম।',
    ),
    VerbExample(
      'These artificial flowers look real.',
      'এই কৃত্রিম ফুলগুলো আসল দেখাচ্ছে।',
    ),
    VerbExample(
      'Artificial light helps us work at night.',
      'কৃত্রিম আলো আমাদের রাতে কাজ করতে সাহায্য করে।',
    ),
  ],
  'digital': [
    VerbExample('We live in a digital age.', 'আমরা একটি ডিজিটাল যুগে বাস করি।'),
    VerbExample(
      'This one is more digital than that one.',
      'এটি ওটির চেয়ে বেশি ডিজিটাল।',
    ),
    VerbExample(
      'This one is the most digital of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ডিজিটাল।',
    ),
    VerbExample(
      'She uses a digital clock.',
      'সে একটি ডিজিটাল ঘড়ি ব্যবহার করে।',
    ),
    VerbExample(
      'Digital photos are easy to share.',
      'ডিজিটাল ছবি শেয়ার করা সহজ।',
    ),
  ],
  'online': [
    VerbExample(
      'Online classes start tomorrow morning.',
      'অনলাইন ক্লাস আগামীকাল সকালে শুরু হবে।',
    ),
    VerbExample(
      'This one is more online than that one.',
      'এটি ওটির চেয়ে বেশি অনলাইন।',
    ),
    VerbExample(
      'This one is the most online of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে অনলাইন।',
    ),
    VerbExample(
      'She bought shoes from an online shop.',
      'সে একটি অনলাইন দোকান থেকে জুতো কিনল।',
    ),
    VerbExample('Online news is fast and easy.', 'অনলাইন খবর দ্রুত ও সহজ।'),
  ],
  'wireless': [
    VerbExample(
      'Wireless internet is available here.',
      'এখানে তারহীন ইন্টারনেট পাওয়া যায়।',
    ),
    VerbExample(
      'This one is more wireless than that one.',
      'এটি ওটির চেয়ে বেশি তারহীন।',
    ),
    VerbExample(
      'This one is the most wireless of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে তারহীন।',
    ),
    VerbExample('I use a wireless mouse.', 'আমি একটি তারহীন মাউস ব্যবহার করি।'),
    VerbExample(
      'Wireless speakers are easy to carry.',
      'তারহীন স্পিকার বহন করা সহজ।',
    ),
  ],
  'electronic': [
    VerbExample(
      'Electronic devices need careful handling.',
      'ইলেকট্রনিক ডিভাইস যত্ন করে ব্যবহার করা দরকার।',
    ),
    VerbExample(
      'This one is more electronic than that one.',
      'এটি ওটির চেয়ে বেশি ইলেকট্রনিক।',
    ),
    VerbExample(
      'This one is the most electronic of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ইলেকট্রনিক।',
    ),
    VerbExample(
      'An electronic clock hangs on the wall.',
      'দেয়ালে একটি ইলেকট্রনিক ঘড়ি ঝুলছে।',
    ),
    VerbExample(
      'Electronic books are easy to carry.',
      'ইলেকট্রনিক বই বহন করা সহজ।',
    ),
  ],
  'natural': [
    VerbExample(
      'Natural beauty attracts many tourists.',
      'প্রাকৃতিক সৌন্দর্য অনেক পর্যটককে আকর্ষণ করে।',
    ),
    VerbExample(
      'This one is more natural than that one.',
      'এটি ওটির চেয়ে বেশি প্রাকৃতিক।',
    ),
    VerbExample(
      'This one is the most natural of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে প্রাকৃতিক।',
    ),
    VerbExample(
      'Natural food is good for health.',
      'প্রাকৃতিক খাবার স্বাস্থ্যের জন্য ভালো।',
    ),
    VerbExample(
      'This village has natural beauty.',
      'এই গ্রামে প্রাকৃতিক সৌন্দর্য আছে।',
    ),
  ],
  'wild': [
    VerbExample(
      'Wild animals need safe forests.',
      'বন্য প্রাণীদের নিরাপদ বন প্রয়োজন।',
    ),
    VerbExample(
      'This one is wilder than that one.',
      'এটি ওটির চেয়ে বেশি বন্য।',
    ),
    VerbExample(
      'This one is the wildest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে বন্য।',
    ),
    VerbExample(
      'Wild flowers grow near the river.',
      'নদীর কাছে বন্য ফুল জন্মে।',
    ),
    VerbExample(
      'The wild dog ran into the forest.',
      'বন্য কুকুরটি বনে দৌড়ে গেল।',
    ),
  ],
  'healthy': [
    VerbExample(
      'She eats healthy food daily.',
      'তিনি প্রতিদিন স্বাস্থ্যকর খাবার খান।',
    ),
    VerbExample(
      'This one is healthier than that one.',
      'এটি ওটির চেয়ে বেশি সুস্থ।',
    ),
    VerbExample(
      'This one is the healthiest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে সুস্থ।',
    ),
    VerbExample(
      'A healthy child plays happily.',
      'একজন সুস্থ শিশু আনন্দে খেলে।',
    ),
    VerbExample(
      'Healthy habits keep us strong.',
      'স্বাস্থ্যকর অভ্যাস আমাদের শক্তিশালী রাখে।',
    ),
  ],
  'sick': [
    VerbExample(
      'He stayed home feeling sick.',
      'অসুস্থ বোধ করায় সে বাড়িতে ছিল।',
    ),
    VerbExample(
      'This one is sicker than that one.',
      'এটি ওটির চেয়ে বেশি অসুস্থ।',
    ),
    VerbExample(
      'This one is the sickest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে অসুস্থ।',
    ),
    VerbExample('The sick man needs rest.', 'অসুস্থ লোকটির বিশ্রাম প্রয়োজন।'),
    VerbExample(
      'She visited her sick friend.',
      'সে তার অসুস্থ বন্ধুকে দেখতে গেল।',
    ),
  ],
  'weak': [
    VerbExample('I feel weak today.', 'আজ আমি দুর্বল বোধ করছি।'),
    VerbExample(
      'This one is weaker than that one.',
      'এটি ওটির চেয়ে বেশি দুর্বল।',
    ),
    VerbExample(
      'This one is the weakest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে দুর্বল।',
    ),
    VerbExample(
      'The weak old man walked slowly.',
      'দুর্বল বৃদ্ধ লোকটি ধীরে হাঁটলেন।',
    ),
    VerbExample('This tea is weak and tasteless.', 'এই চা পাতলা ও স্বাদহীন।'),
  ],
  'strong': [
    VerbExample(
      'Exercise makes your body strong.',
      'ব্যায়াম আপনার শরীরকে শক্তিশালী করে।',
    ),
    VerbExample(
      'This one is stronger than that one.',
      'এটি ওটির চেয়ে বেশি শক্তিশালী।',
    ),
    VerbExample(
      'This one is the strongest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে শক্তিশালী।',
    ),
    VerbExample(
      'The strong farmer carried the heavy sack.',
      'শক্তিশালী কৃষকটি ভারী বস্তাটি বহন করলেন।',
    ),
    VerbExample('She has a strong voice.', 'তার কণ্ঠ শক্তিশালী।'),
  ],
  'mental': [
    VerbExample(
      'Mental health deserves proper care.',
      'মানসিক স্বাস্থ্যের যথাযথ যত্ন প্রাপ্য।',
    ),
    VerbExample(
      'This one is more mental than that one.',
      'এটি ওটির চেয়ে বেশি মানসিক।',
    ),
    VerbExample(
      'This one is the most mental of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে মানসিক।',
    ),
    VerbExample(
      'Mental peace is very important.',
      'মানসিক শান্তি খুব গুরুত্বপূর্ণ।',
    ),
    VerbExample(
      'She needs mental rest after work.',
      'কাজের পর তার মানসিক বিশ্রাম প্রয়োজন।',
    ),
  ],
  'successful': [
    VerbExample(
      'Hard work makes people successful.',
      'কঠোর পরিশ্রম মানুষকে সফল করে তোলে।',
    ),
    VerbExample(
      'This one is more successful than that one.',
      'এটি ওটির চেয়ে বেশি সফল।',
    ),
    VerbExample(
      'This one is the most successful of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে সফল।',
    ),
    VerbExample(
      'She is a successful businesswoman.',
      'তিনি একজন সফল ব্যবসায়ী নারী।',
    ),
    VerbExample(
      'Our school had a successful year.',
      'আমাদের স্কুলের বছরটি সফল ছিল।',
    ),
  ],
  'professional': [
    VerbExample(
      'She maintains a professional attitude.',
      'তিনি পেশাদার মনোভাব বজায় রাখেন।',
    ),
    VerbExample(
      'This one is more professional than that one.',
      'এটি ওটির চেয়ে বেশি পেশাদার।',
    ),
    VerbExample(
      'This one is the most professional of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে পেশাদার।',
    ),
    VerbExample(
      'He is a professional football player.',
      'সে একজন পেশাদার ফুটবল খেলোয়াড়।',
    ),
    VerbExample(
      'Professional training helps workers learn skills.',
      'পেশাদার প্রশিক্ষণ কর্মীদের দক্ষতা শিখতে সাহায্য করে।',
    ),
  ],
  'afraid': [
    VerbExample('The child is afraid tonight.', 'শিশুটি আজ রাতে ভীত।'),
    VerbExample(
      'This one is more afraid than that one.',
      'এটি ওটির চেয়ে বেশি ভীত।',
    ),
    VerbExample(
      'This one is the most afraid of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ভীত।',
    ),
    VerbExample(
      'The little girl is afraid of dogs.',
      'ছোট মেয়েটি কুকুরকে ভয় পায়।',
    ),
    VerbExample('I am afraid of the dark.', 'আমি অন্ধকারকে ভয় পাই।'),
  ],
  'angry': [
    VerbExample(
      'My father looks angry today.',
      'আমার বাবাকে আজ রাগান্বিত দেখাচ্ছে।',
    ),
    VerbExample(
      'This one is angrier than that one.',
      'এটি ওটির চেয়ে বেশি রাগান্বিত।',
    ),
    VerbExample(
      'This one is the angriest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে রাগান্বিত।',
    ),
    VerbExample(
      'The angry man shouted loudly.',
      'রাগান্বিত লোকটি জোরে চিৎকার করল।',
    ),
    VerbExample(
      'She was angry with her brother.',
      'সে তার ভাইয়ের ওপর রাগান্বিত ছিল।',
    ),
  ],
  'beautiful': [
    VerbExample(
      'Bangladesh is a beautiful country.',
      'বাংলাদেশ একটি সুন্দর দেশ।',
    ),
    VerbExample(
      'This one is more beautiful than that one.',
      'এটি ওটির চেয়ে বেশি সুন্দর।',
    ),
    VerbExample(
      'This one is the most beautiful of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে সুন্দর।',
    ),
    VerbExample(
      'She wore a beautiful red dress.',
      'সে একটি সুন্দর লাল পোশাক পরেছিল।',
    ),
    VerbExample(
      'The beautiful garden is full of flowers.',
      'সুন্দর বাগানটি ফুলে ভরা।',
    ),
  ],
  'big': [
    VerbExample('This is a big house.', 'এটি একটি বড় বাড়ি।'),
    VerbExample(
      'This one is bigger than that one.',
      'এটি ওটির চেয়ে বেশি বড়।',
    ),
    VerbExample(
      'This one is the biggest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে বড়।',
    ),
    VerbExample(
      'A big tree stands near our school.',
      'আমাদের স্কুলের কাছে একটি বড় গাছ দাঁড়িয়ে আছে।',
    ),
    VerbExample('She carried a big bag.', 'সে একটি বড় ব্যাগ বহন করল।'),
  ],
  'brave': [
    VerbExample('He is a brave boy.', 'সে একজন সাহসী ছেলে।'),
    VerbExample(
      'This one is braver than that one.',
      'এটি ওটির চেয়ে বেশি সাহসী।',
    ),
    VerbExample(
      'This one is the bravest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে সাহসী।',
    ),
    VerbExample(
      'The brave firefighter saved the child.',
      'সাহসী দমকলকর্মীটি শিশুটিকে বাঁচালেন।',
    ),
    VerbExample('Be brave and speak the truth.', 'সাহসী হও এবং সত্য কথা বলো।'),
  ],
  'bright': [
    VerbExample('The sun is very bright.', 'সূর্য খুবই উজ্জ্বল।'),
    VerbExample(
      'This one is brighter than that one.',
      'এটি ওটির চেয়ে বেশি উজ্জ্বল।',
    ),
    VerbExample(
      'This one is the brightest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে উজ্জ্বল।',
    ),
    VerbExample(
      'Bright lights lit up the street.',
      'উজ্জ্বল আলো রাস্তাটি আলোকিত করল।',
    ),
    VerbExample(
      'She wore a bright yellow dress.',
      'সে একটি উজ্জ্বল হলুদ পোশাক পরেছিল।',
    ),
  ],
  'careful': [
    VerbExample('Be careful on the road.', 'রাস্তায় সতর্ক থেকো।'),
    VerbExample(
      'This one is more careful than that one.',
      'এটি ওটির চেয়ে বেশি সতর্ক।',
    ),
    VerbExample(
      'This one is the most careful of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে সতর্ক।',
    ),
    VerbExample(
      'A careful driver drives slowly.',
      'একজন সতর্ক চালক ধীরে গাড়ি চালান।',
    ),
    VerbExample(
      'Please be careful with the glass.',
      'দয়া করে কাচটির ব্যাপারে সতর্ক থেকো।',
    ),
  ],
  'clear': [
    VerbExample('The sky is clear today.', 'আজ আকাশ পরিষ্কার।'),
    VerbExample(
      'This one is clearer than that one.',
      'এটি ওটির চেয়ে বেশি স্পষ্ট।',
    ),
    VerbExample(
      'This one is the clearest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে স্পষ্ট।',
    ),
    VerbExample(
      'Her clear voice was easy to hear.',
      'তার স্পষ্ট কণ্ঠ শোনা সহজ ছিল।',
    ),
    VerbExample(
      'Please give me a clear answer.',
      'দয়া করে আমাকে একটি স্পষ্ট উত্তর দাও।',
    ),
  ],
  'comfortable': [
    VerbExample(
      'This chair is very comfortable.',
      'এই চেয়ারটি খুবই আরামদায়ক।',
    ),
    VerbExample(
      'This one is more comfortable than that one.',
      'এটি ওটির চেয়ে বেশি আরামদায়ক।',
    ),
    VerbExample(
      'This one is the most comfortable of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে আরামদায়ক।',
    ),
    VerbExample(
      'We stayed in a comfortable room.',
      'আমরা একটি আরামদায়ক ঘরে ছিলাম।',
    ),
    VerbExample(
      'These comfortable shoes are good for walking.',
      'এই আরামদায়ক জুতো হাঁটার জন্য ভালো।',
    ),
  ],
  'common': [
    VerbExample('Rice is common in Bangladesh.', 'বাংলাদেশে ভাত সাধারণ খাবার।'),
    VerbExample(
      'This one is commoner than that one.',
      'এটি ওটির চেয়ে বেশি সাধারণ।',
    ),
    VerbExample(
      'This one is the commonest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে সাধারণ।',
    ),
    VerbExample('This is a common mistake.', 'এটি একটি সাধারণ ভুল।'),
    VerbExample(
      'Common people work very hard.',
      'সাধারণ মানুষ খুব কঠোর পরিশ্রম করে।',
    ),
  ],
  'dangerous': [
    VerbExample('This road is very dangerous.', 'এই রাস্তাটি খুবই বিপজ্জনক।'),
    VerbExample(
      'This one is more dangerous than that one.',
      'এটি ওটির চেয়ে বেশি বিপজ্জনক।',
    ),
    VerbExample(
      'This one is the most dangerous of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে বিপজ্জনক।',
    ),
    VerbExample(
      'A dangerous snake lives in that forest.',
      'ওই বনে একটি বিপজ্জনক সাপ থাকে।',
    ),
    VerbExample(
      'It is dangerous to swim in deep water.',
      'গভীর পানিতে সাঁতার কাটা বিপজ্জনক।',
    ),
  ],
  'different': [
    VerbExample(
      'We have different opinions today.',
      'আজ আমাদের ভিন্ন ভিন্ন মতামত রয়েছে।',
    ),
    VerbExample(
      'This one is more different than that one.',
      'এটি ওটির চেয়ে বেশি ভিন্ন।',
    ),
    VerbExample(
      'This one is the most different of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ভিন্ন।',
    ),
    VerbExample(
      'She wore a different dress today.',
      'সে আজ একটি ভিন্ন পোশাক পরেছিল।',
    ),
    VerbExample(
      'People have different tastes in food.',
      'মানুষের খাবারের স্বাদ ভিন্ন ভিন্ন হয়।',
    ),
  ],
  'dirty': [
    VerbExample('Your shoes are very dirty.', 'তোমার জুতোগুলো খুবই নোংরা।'),
    VerbExample(
      'This one is dirtier than that one.',
      'এটি ওটির চেয়ে বেশি নোংরা।',
    ),
    VerbExample(
      'This one is the dirtiest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে নোংরা।',
    ),
    VerbExample(
      'The dirty floor needs cleaning.',
      'নোংরা মেঝেটি পরিষ্কার করা প্রয়োজন।',
    ),
    VerbExample(
      'Wash your dirty hands before eating.',
      'খাওয়ার আগে তোমার নোংরা হাত ধুয়ে নাও।',
    ),
  ],
  'empty': [
    VerbExample('The bottle is completely empty.', 'বোতলটি সম্পূর্ণ খালি।'),
    VerbExample(
      'This one is emptier than that one.',
      'এটি ওটির চেয়ে বেশি খালি।',
    ),
    VerbExample(
      'This one is the emptiest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে খালি।',
    ),
    VerbExample(
      'The empty room had no furniture.',
      'খালি ঘরটিতে কোনো আসবাব ছিল না।',
    ),
    VerbExample(
      'She put the empty glass on the table.',
      'সে খালি গ্লাসটি টেবিলে রাখল।',
    ),
  ],
  'fast': [
    VerbExample('This train is very fast.', 'এই ট্রেনটি খুবই দ্রুতগামী।'),
    VerbExample(
      'This one is faster than that one.',
      'এটি ওটির চেয়ে বেশি দ্রুত।',
    ),
    VerbExample(
      'This one is the fastest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে দ্রুত।',
    ),
    VerbExample(
      'A fast car passed our house.',
      'একটি দ্রুতগামী গাড়ি আমাদের বাড়ির পাশ দিয়ে গেল।',
    ),
    VerbExample('He is a fast runner.', 'সে একজন দ্রুতগামী দৌড়বিদ।'),
  ],
  'free': [
    VerbExample('I am free this evening.', 'আজ সন্ধ্যায় আমি মুক্ত আছি।'),
    VerbExample(
      'This one is freer than that one.',
      'এটি ওটির চেয়ে বেশি মুক্ত।',
    ),
    VerbExample(
      'This one is the freest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে মুক্ত।',
    ),
    VerbExample(
      'Birds are free to fly in the sky.',
      'পাখিরা আকাশে মুক্তভাবে উড়তে পারে।',
    ),
    VerbExample(
      'This ticket is free for children.',
      'শিশুদের জন্য এই টিকিট বিনামূল্যে।',
    ),
  ],
  'friendly': [
    VerbExample(
      'Our teacher is very friendly.',
      'আমাদের শিক্ষক খুবই বন্ধুসুলভ।',
    ),
    VerbExample(
      'This one is friendlier than that one.',
      'এটি ওটির চেয়ে বেশি বন্ধুসুলভ।',
    ),
    VerbExample(
      'This one is the friendliest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে বন্ধুসুলভ।',
    ),
    VerbExample(
      'A friendly dog followed us home.',
      'একটি বন্ধুসুলভ কুকুর আমাদের বাড়ি পর্যন্ত অনুসরণ করল।',
    ),
    VerbExample(
      'She gave me a friendly smile.',
      'সে আমাকে একটি বন্ধুসুলভ হাসি দিল।',
    ),
  ],
  'funny': [
    VerbExample('That story is very funny.', 'ওই গল্পটি খুবই মজার।'),
    VerbExample(
      'This one is funnier than that one.',
      'এটি ওটির চেয়ে বেশি মজার।',
    ),
    VerbExample(
      'This one is the funniest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে মজার।',
    ),
    VerbExample('He told a funny joke.', 'সে একটি মজার কৌতুক বলল।'),
    VerbExample(
      'The funny monkey made children laugh.',
      'মজার বানরটি শিশুদের হাসাল।',
    ),
  ],
  'hard': [
    VerbExample('This stone is very hard.', 'এই পাথরটি খুবই কঠিন।'),
    VerbExample(
      'This one is harder than that one.',
      'এটি ওটির চেয়ে বেশি কঠিন।',
    ),
    VerbExample(
      'This one is the hardest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে কঠিন।',
    ),
    VerbExample('This is a hard question.', 'এটি একটি কঠিন প্রশ্ন।'),
    VerbExample(
      'The hard ground hurt my feet.',
      'শক্ত মাটিতে আমার পা ব্যথা পেল।',
    ),
  ],
  'heavy': [
    VerbExample('This bag is very heavy.', 'এই ব্যাগটি খুবই ভারী।'),
    VerbExample(
      'This one is heavier than that one.',
      'এটি ওটির চেয়ে বেশি ভারী।',
    ),
    VerbExample(
      'This one is the heaviest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ভারী।',
    ),
    VerbExample(
      'The heavy box was hard to lift.',
      'ভারী বাক্সটি তোলা কঠিন ছিল।',
    ),
    VerbExample('Heavy rain fell all night.', 'সারা রাত ভারী বৃষ্টি হলো।'),
  ],
  'helpful': [
    VerbExample('This book is very helpful.', 'এই বইটি খুবই সহায়ক।'),
    VerbExample(
      'This one is more helpful than that one.',
      'এটি ওটির চেয়ে বেশি সহায়ক।',
    ),
    VerbExample(
      'This one is the most helpful of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে সহায়ক।',
    ),
    VerbExample(
      'A helpful neighbour fixed our door.',
      'একজন সহায়ক প্রতিবেশী আমাদের দরজা ঠিক করে দিলেন।',
    ),
    VerbExample(
      'Your helpful advice saved me time.',
      'তোমার সহায়ক পরামর্শ আমার সময় বাঁচাল।',
    ),
  ],
  'interesting': [
    VerbExample('This book is very interesting.', 'এই বইটি খুবই আকর্ষণীয়।'),
    VerbExample(
      'This one is more interesting than that one.',
      'এটি ওটির চেয়ে বেশি আকর্ষণীয়।',
    ),
    VerbExample(
      'This one is the most interesting of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে আকর্ষণীয়।',
    ),
    VerbExample(
      'She told an interesting story.',
      'সে একটি আকর্ষণীয় গল্প বলল।',
    ),
    VerbExample(
      'Science is an interesting subject.',
      'বিজ্ঞান একটি আকর্ষণীয় বিষয়।',
    ),
  ],
  'kind': [
    VerbExample('She is a kind woman.', 'তিনি একজন দয়ালু মহিলা।'),
    VerbExample(
      'This one is kinder than that one.',
      'এটি ওটির চেয়ে বেশি দয়ালু।',
    ),
    VerbExample(
      'This one is the kindest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে দয়ালু।',
    ),
    VerbExample(
      'A kind teacher helps weak students.',
      'একজন দয়ালু শিক্ষক দুর্বল ছাত্রদের সাহায্য করেন।',
    ),
    VerbExample('Be kind to animals.', 'প্রাণীদের প্রতি দয়ালু হও।'),
  ],
  'large': [
    VerbExample('Dhaka is a large city.', 'ঢাকা একটি বিশাল শহর।'),
    VerbExample(
      'This one is larger than that one.',
      'এটি ওটির চেয়ে বেশি বিশাল।',
    ),
    VerbExample(
      'This one is the largest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে বিশাল।',
    ),
    VerbExample(
      'A large crowd gathered in the field.',
      'মাঠে একটি বিশাল ভিড় জমল।',
    ),
    VerbExample('She bought a large basket.', 'সে একটি বিশাল ঝুড়ি কিনল।'),
  ],
  'late': [
    VerbExample('He came late to school.', 'সে বিদ্যালয়ে দেরি করে এসেছে।'),
    VerbExample(
      'This one is later than that one.',
      'এটি ওটির চেয়ে বেশি দেরি।',
    ),
    VerbExample(
      'This one is the latest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে দেরি।',
    ),
    VerbExample(
      'The late bus arrived at noon.',
      'দেরি করা বাসটি দুপুরে পৌঁছাল।',
    ),
    VerbExample('I am sorry, I am late today.', 'দুঃখিত, আজ আমার দেরি হয়েছে।'),
  ],
  'new': [
    VerbExample('I bought a new phone.', 'আমি একটি নতুন ফোন কিনেছি।'),
    VerbExample(
      'This one is newer than that one.',
      'এটি ওটির চেয়ে বেশি নতুন।',
    ),
    VerbExample(
      'This one is the newest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে নতুন।',
    ),
    VerbExample('She has a new dress.', 'তার একটি নতুন পোশাক আছে।'),
    VerbExample('We moved to a new house.', 'আমরা একটি নতুন বাড়িতে উঠেছি।'),
  ],
  'old': [
    VerbExample('This is an old building.', 'এটি একটি পুরনো ভবন।'),
    VerbExample(
      'This one is older than that one.',
      'এটি ওটির চেয়ে বেশি পুরনো।',
    ),
    VerbExample(
      'This one is the oldest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে পুরনো।',
    ),
    VerbExample(
      'An old man sat under the tree.',
      'একজন বৃদ্ধ লোক গাছের নিচে বসেছিলেন।',
    ),
    VerbExample(
      'She kept her old books carefully.',
      'সে তার পুরনো বইগুলো যত্নে রেখেছিল।',
    ),
  ],
  'polite': [
    VerbExample(
      'Always be polite to others.',
      'সবসময় অন্যদের প্রতি ভদ্র আচরণ করো।',
    ),
    VerbExample(
      'This one is politer than that one.',
      'এটি ওটির চেয়ে বেশি ভদ্র।',
    ),
    VerbExample(
      'This one is the politest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ভদ্র।',
    ),
    VerbExample(
      'A polite boy greeted the teacher.',
      'একজন ভদ্র ছেলে শিক্ষককে অভিবাদন জানাল।',
    ),
    VerbExample(
      'Her polite words pleased everyone.',
      'তার ভদ্র কথা সবাইকে খুশি করল।',
    ),
  ],
  'poor': [
    VerbExample(
      'He helps poor people daily.',
      'তিনি প্রতিদিন গরিব মানুষদের সাহায্য করেন।',
    ),
    VerbExample(
      'This one is poorer than that one.',
      'এটি ওটির চেয়ে বেশি গরিব।',
    ),
    VerbExample(
      'This one is the poorest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে গরিব।',
    ),
    VerbExample(
      'The poor farmer worked all day.',
      'গরিব কৃষকটি সারা দিন কাজ করলেন।',
    ),
    VerbExample(
      'Poor families need our help.',
      'গরিব পরিবারগুলোর আমাদের সাহায্য প্রয়োজন।',
    ),
  ],
  'popular': [
    VerbExample(
      'Football is popular in Bangladesh.',
      'বাংলাদেশে ফুটবল জনপ্রিয়।',
    ),
    VerbExample(
      'This one is more popular than that one.',
      'এটি ওটির চেয়ে বেশি জনপ্রিয়।',
    ),
    VerbExample(
      'This one is the most popular of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে জনপ্রিয়।',
    ),
    VerbExample('She is a popular teacher.', 'তিনি একজন জনপ্রিয় শিক্ষিকা।'),
    VerbExample(
      'This popular song is loved by children.',
      'এই জনপ্রিয় গানটি শিশুরা পছন্দ করে।',
    ),
  ],
  'quiet': [
    VerbExample(
      'Please stay quiet in class.',
      'অনুগ্রহ করে ক্লাসে শান্ত থেকো।',
    ),
    VerbExample(
      'This one is quieter than that one.',
      'এটি ওটির চেয়ে বেশি শান্ত।',
    ),
    VerbExample(
      'This one is the quietest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে শান্ত।',
    ),
    VerbExample(
      'A quiet village lies near the river.',
      'নদীর কাছে একটি শান্ত গ্রাম আছে।',
    ),
    VerbExample(
      'The quiet baby slept peacefully.',
      'শান্ত শিশুটি শান্তিতে ঘুমাল।',
    ),
  ],
  'ready': [
    VerbExample('I am ready to go.', 'আমি যাওয়ার জন্য প্রস্তুত।'),
    VerbExample(
      'This one is readier than that one.',
      'এটি ওটির চেয়ে বেশি প্রস্তুত।',
    ),
    VerbExample(
      'This one is the readiest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে প্রস্তুত।',
    ),
    VerbExample('Dinner is ready now.', 'রাতের খাবার এখন প্রস্তুত।'),
    VerbExample('Are you ready for school?', 'তুমি কি স্কুলের জন্য প্রস্তুত?'),
  ],
  'rich': [
    VerbExample('He is a rich businessman.', 'তিনি একজন ধনী ব্যবসায়ী।'),
    VerbExample(
      'This one is richer than that one.',
      'এটি ওটির চেয়ে বেশি ধনী।',
    ),
    VerbExample(
      'This one is the richest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ধনী।',
    ),
    VerbExample(
      'A rich man built this school.',
      'একজন ধনী লোক এই স্কুলটি বানিয়েছিলেন।',
    ),
    VerbExample(
      'Rich soil helps plants grow.',
      'উর্বর মাটি গাছ বাড়তে সাহায্য করে।',
    ),
  ],
  'safe': [
    VerbExample('This place is very safe.', 'এই জায়গাটি খুবই নিরাপদ।'),
    VerbExample(
      'This one is safer than that one.',
      'এটি ওটির চেয়ে বেশি নিরাপদ।',
    ),
    VerbExample(
      'This one is the safest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে নিরাপদ।',
    ),
    VerbExample(
      'This is a safe road for children.',
      'এটি শিশুদের জন্য একটি নিরাপদ রাস্তা।',
    ),
    VerbExample(
      'Keep your money in a safe place.',
      'তোমার টাকা একটি নিরাপদ জায়গায় রাখো।',
    ),
  ],
  'serious': [
    VerbExample('This is a serious matter.', 'এটি একটি গম্ভীর বিষয়।'),
    VerbExample(
      'This one is more serious than that one.',
      'এটি ওটির চেয়ে বেশি গম্ভীর।',
    ),
    VerbExample(
      'This one is the most serious of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে গম্ভীর।',
    ),
    VerbExample('He has a serious face today.', 'আজ তার মুখ গম্ভীর।'),
    VerbExample(
      'A serious illness needs a doctor.',
      'একটি গুরুতর অসুখের জন্য ডাক্তার প্রয়োজন।',
    ),
  ],
  'short': [
    VerbExample('He is a short boy.', 'সে একজন খাটো ছেলে।'),
    VerbExample(
      'This one is shorter than that one.',
      'এটি ওটির চেয়ে বেশি খাটো।',
    ),
    VerbExample(
      'This one is the shortest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে খাটো।',
    ),
    VerbExample('She has short hair.', 'তার চুল খাটো।'),
    VerbExample('This is a short story.', 'এটি একটি ছোট গল্প।'),
  ],
  'small': [
    VerbExample('This is a small village.', 'এটি একটি ছোট গ্রাম।'),
    VerbExample(
      'This one is smaller than that one.',
      'এটি ওটির চেয়ে বেশি ছোট।',
    ),
    VerbExample(
      'This one is the smallest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে ছোট।',
    ),
    VerbExample(
      'A small cat slept on the chair.',
      'একটি ছোট বিড়াল চেয়ারে ঘুমাল।',
    ),
    VerbExample('She lives in a small house.', 'সে একটি ছোট বাড়িতে থাকে।'),
  ],
  'useful': [
    VerbExample('This tool is very useful.', 'এই যন্ত্রটি খুবই উপকারী।'),
    VerbExample(
      'This one is more useful than that one.',
      'এটি ওটির চেয়ে বেশি উপকারী।',
    ),
    VerbExample(
      'This one is the most useful of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে উপকারী।',
    ),
    VerbExample(
      'A useful skill helps in life.',
      'একটি উপকারী দক্ষতা জীবনে সাহায্য করে।',
    ),
    VerbExample(
      'This useful book teaches English grammar.',
      'এই উপকারী বইটি ইংরেজি ব্যাকরণ শেখায়।',
    ),
  ],
  'young': [
    VerbExample('She is a young teacher.', 'তিনি একজন তরুণ শিক্ষিকা।'),
    VerbExample(
      'This one is younger than that one.',
      'এটি ওটির চেয়ে বেশি তরুণ।',
    ),
    VerbExample(
      'This one is the youngest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে তরুণ।',
    ),
    VerbExample(
      'A young man helped us cross the road.',
      'একজন তরুণ আমাদের রাস্তা পার হতে সাহায্য করল।',
    ),
    VerbExample(
      'Young trees need water every day.',
      'তরুণ গাছের প্রতিদিন পানি প্রয়োজন।',
    ),
  ],
  'honest': [
    VerbExample('Always be honest please.', 'অনুগ্রহ করে সবসময় সৎ থেকো।'),
    VerbExample(
      'This one is more honest than that one.',
      'এটি ওটির চেয়ে বেশি সৎ।',
    ),
    VerbExample(
      'This one is the most honest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে সৎ।',
    ),
    VerbExample(
      'An honest man never tells lies.',
      'একজন সৎ মানুষ কখনো মিথ্যা বলে না।',
    ),
    VerbExample('She gave an honest answer.', 'সে একটি সৎ উত্তর দিল।'),
  ],
  'ancient': [
    VerbExample(
      'Ancient building looks grand.',
      'প্রাচীন ভবনটি দেখতে জমকালো লাগছে।',
    ),
    VerbExample(
      'This one is more ancient than that one.',
      'এটি ওটির চেয়ে বেশি প্রাচীন।',
    ),
    VerbExample(
      'This one is the most ancient of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে প্রাচীন।',
    ),
    VerbExample(
      'An ancient temple stands in our village.',
      'আমাদের গ্রামে একটি প্রাচীন মন্দির দাঁড়িয়ে আছে।',
    ),
    VerbExample(
      'We read about ancient kings.',
      'আমরা প্রাচীন রাজাদের সম্পর্কে পড়লাম।',
    ),
  ],
  'curious': [
    VerbExample('Curious child asks questions.', 'কৌতূহলী শিশুটি প্রশ্ন করে।'),
    VerbExample(
      'This one is more curious than that one.',
      'এটি ওটির চেয়ে বেশি কৌতূহলী।',
    ),
    VerbExample(
      'This one is the most curious of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে কৌতূহলী।',
    ),
    VerbExample(
      'A curious cat looked into the box.',
      'একটি কৌতূহলী বিড়াল বাক্সের ভেতরে তাকাল।',
    ),
    VerbExample(
      'She is curious about science.',
      'সে বিজ্ঞান সম্পর্কে কৌতূহলী।',
    ),
  ],
  'generous': [
    VerbExample(
      'Generous man helps poor.',
      'উদার ব্যক্তি গরিবদের সাহায্য করেন।',
    ),
    VerbExample(
      'This one is more generous than that one.',
      'এটি ওটির চেয়ে বেশি উদার।',
    ),
    VerbExample(
      'This one is the most generous of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে উদার।',
    ),
    VerbExample(
      'A generous woman donated books to our school.',
      'একজন উদার মহিলা আমাদের স্কুলে বই দান করলেন।',
    ),
    VerbExample(
      'Be generous with your time for others.',
      'অন্যদের জন্য তোমার সময়ের ব্যাপারে উদার হও।',
    ),
  ],
  'valuable': [
    VerbExample('Time is very valuable.', 'সময় খুবই মূল্যবান।'),
    VerbExample(
      'This one is more valuable than that one.',
      'এটি ওটির চেয়ে বেশি মূল্যবান।',
    ),
    VerbExample(
      'This one is the most valuable of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে মূল্যবান।',
    ),
    VerbExample(
      'This valuable ring belonged to my grandmother.',
      'এই মূল্যবান আংটিটি আমার দাদির ছিল।',
    ),
    VerbExample('Education is a valuable gift.', 'শিক্ষা একটি মূল্যবান উপহার।'),
  ],
};
