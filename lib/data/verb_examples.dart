// Three curated example sentences for every built-in verb:
// present, past, and future/continuous, each with a complete
// Bangla translation. Shown together on the verb card.

class VerbExample {
  final String english;
  final String bangla;
  const VerbExample(this.english, this.bangla);
}

const verbExamplesByWord = <String, List<VerbExample>>{
  'wake': [
    VerbExample(
      'I wake up at six every morning.',
      'আমি প্রতিদিন সকালে ছয়টায় ঘুম থেকে উঠি।',
    ),
    VerbExample(
      'Yesterday I woke up very early.',
      'গতকাল আমি খুব ভোরে ঘুম থেকে উঠেছিলাম।',
    ),
    VerbExample(
      'Tomorrow I will wake up at dawn.',
      'আগামীকাল আমি ভোরে ঘুম থেকে উঠব।',
    ),
  ],
  'sleep': [
    VerbExample(
      'Children sleep early every night.',
      'শিশুরা প্রতি রাতে তাড়াতাড়ি ঘুমায়।',
    ),
    VerbExample('I slept well last night.', 'গত রাতে আমি ভালো ঘুমিয়েছি।'),
    VerbExample('The baby is sleeping now.', 'শিশুটি এখন ঘুমাচ্ছে।'),
  ],
  'walk': [
    VerbExample(
      'We walk to school together.',
      'আমরা একসঙ্গে হেঁটে স্কুলে যাই।',
    ),
    VerbExample(
      'He walked to the market yesterday.',
      'সে গতকাল হেঁটে বাজারে গিয়েছিল।',
    ),
    VerbExample('They are walking in the park now.', 'তারা এখন পার্কে হাঁটছে।'),
  ],
  'run': [
    VerbExample('He runs fast every morning.', 'সে প্রতি সকালে দ্রুত দৌড়ায়।'),
    VerbExample('She ran to catch the bus.', 'সে বাস ধরতে দৌড়েছিল।'),
    VerbExample(
      'I will run in the race tomorrow.',
      'আগামীকাল আমি দৌড় প্রতিযোগিতায় দৌড়াব।',
    ),
  ],
  'read': [
    VerbExample('She reads English every day.', 'সে প্রতিদিন ইংরেজি পড়ে।'),
    VerbExample('I read a story last night.', 'গত রাতে আমি একটি গল্প পড়েছি।'),
    VerbExample('He is reading a newspaper now.', 'সে এখন সংবাদপত্র পড়ছে।'),
  ],
  'write': [
    VerbExample(
      'I write in my diary daily.',
      'আমি প্রতিদিন আমার ডায়েরিতে লিখি।',
    ),
    VerbExample(
      'She wrote a letter to her friend.',
      'সে তার বন্ধুকে একটি চিঠি লিখেছিল।',
    ),
    VerbExample('I am writing an email now.', 'আমি এখন একটি ইমেইল লিখছি।'),
  ],
  'speak': [
    VerbExample('They speak Bangla at home.', 'তারা বাড়িতে বাংলায় কথা বলে।'),
    VerbExample(
      'He spoke politely with the teacher.',
      'সে শিক্ষকের সঙ্গে ভদ্রভাবে কথা বলেছিল।',
    ),
    VerbExample('She is speaking on the phone now.', 'সে এখন ফোনে কথা বলছে।'),
  ],
  'listen': [
    VerbExample(
      'I listen to music every evening.',
      'আমি প্রতি সন্ধ্যায় গান শুনি।',
    ),
    VerbExample(
      'We listened to the teacher carefully.',
      'আমরা মনোযোগ দিয়ে শিক্ষকের কথা শুনেছিলাম।',
    ),
    VerbExample('He is listening to the radio now.', 'সে এখন রেডিও শুনছে।'),
  ],
  'buy': [
    VerbExample(
      'I buy vegetables every Friday.',
      'আমি প্রতি শুক্রবার সবজি কিনি।',
    ),
    VerbExample(
      'She bought a new dress yesterday.',
      'সে গতকাল একটি নতুন পোশাক কিনেছিল।',
    ),
    VerbExample(
      'We will buy a house next year.',
      'আমরা আগামী বছর একটি বাড়ি কিনব।',
    ),
  ],
  'sell': [
    VerbExample(
      'Farmers sell rice in the market.',
      'কৃষকেরা বাজারে চাল বিক্রি করেন।',
    ),
    VerbExample(
      'He sold his old bicycle.',
      'সে তার পুরোনো সাইকেলটি বিক্রি করে দিয়েছিল।',
    ),
    VerbExample(
      'They are selling fresh fish today.',
      'তারা আজ তাজা মাছ বিক্রি করছে।',
    ),
  ],
  'open': [
    VerbExample(
      'I open the window every morning.',
      'আমি প্রতিদিন সকালে জানালাটি খুলি।',
    ),
    VerbExample('She opened the door slowly.', 'সে ধীরে দরজাটি খুলেছিল।'),
    VerbExample(
      'The shop will open at nine tomorrow.',
      'দোকানটি আগামীকাল নয়টায় খুলবে।',
    ),
  ],
  'close': [
    VerbExample(
      'He closes the shop at ten every night.',
      'সে প্রতি রাতে দশটায় দোকান বন্ধ করে।',
    ),
    VerbExample(
      'I closed the window before the rain.',
      'বৃষ্টির আগে আমি জানালাটি বন্ধ করেছিলাম।',
    ),
    VerbExample(
      'The school will close for the Eid holidays.',
      'ঈদের ছুটিতে স্কুল বন্ধ থাকবে।',
    ),
  ],
  'cook': [
    VerbExample(
      'She cooks rice every evening.',
      'সে প্রতি সন্ধ্যায় ভাত রান্না করে।',
    ),
    VerbExample(
      'Mother cooked delicious biryani yesterday.',
      'মা গতকাল মজার বিরিয়ানি রান্না করেছিলেন।',
    ),
    VerbExample('I am cooking dinner now.', 'আমি এখন রাতের খাবার রান্না করছি।'),
  ],
  'eat': [
    VerbExample('We eat together every night.', 'আমরা প্রতি রাতে একসঙ্গে খাই।'),
    VerbExample(
      'I ate an apple this morning.',
      'আজ সকালে আমি একটি আপেল খেয়েছি।',
    ),
    VerbExample('She is eating lunch now.', 'সে এখন দুপুরের খাবার খাচ্ছে।'),
  ],
  'drink': [
    VerbExample(
      'I drink water after every meal.',
      'আমি প্রতিটি খাবারের পর পানি পান করি।',
    ),
    VerbExample('He drank a cup of tea.', 'সে এক কাপ চা পান করেছিল।'),
    VerbExample('They are drinking juice now.', 'তারা এখন জুস পান করছে।'),
  ],
  'taste': [
    VerbExample(
      'I taste the soup before serving.',
      'পরিবেশনের আগে আমি স্যুপের স্বাদ নিই।',
    ),
    VerbExample('The mango tasted very sweet.', 'আমটির স্বাদ খুব মিষ্টি ছিল।'),
    VerbExample(
      'She is tasting the curry now.',
      'সে এখন তরকারির স্বাদ নিচ্ছে।',
    ),
  ],
  'travel': [
    VerbExample(
      'I travel to Dhaka every month.',
      'আমি প্রতি মাসে ঢাকায় ভ্রমণ করি।',
    ),
    VerbExample(
      'We traveled to Cox\'s Bazar last year.',
      'গত বছর আমরা কক্সবাজারে ভ্রমণ করেছিলাম।',
    ),
    VerbExample(
      'They will travel abroad next month.',
      'তারা আগামী মাসে বিদেশ ভ্রমণ করবে।',
    ),
  ],
  'visit': [
    VerbExample(
      'We visit our grandparents every Eid.',
      'আমরা প্রতি ঈদে দাদা-দাদির কাছে বেড়াতে যাই।',
    ),
    VerbExample(
      'I visited my friend yesterday.',
      'গতকাল আমি আমার বন্ধুর কাছে গিয়েছিলাম।',
    ),
    VerbExample(
      'She will visit the museum tomorrow.',
      'সে আগামীকাল জাদুঘর পরিদর্শন করবে।',
    ),
  ],
  'arrive': [
    VerbExample(
      'The train arrives at eight daily.',
      'ট্রেনটি প্রতিদিন আটটায় পৌঁছায়।',
    ),
    VerbExample(
      'They arrived home before sunset.',
      'তারা সূর্যাস্তের আগেই বাড়ি পৌঁছেছিল।',
    ),
    VerbExample(
      'We will arrive in Khulna tomorrow.',
      'আমরা আগামীকাল খুলনায় পৌঁছাব।',
    ),
  ],
  'leave': [
    VerbExample(
      'We leave for school at seven.',
      'আমরা সাতটায় স্কুলের উদ্দেশে রওনা হই।',
    ),
    VerbExample(
      'He left the office early yesterday.',
      'সে গতকাল তাড়াতাড়ি অফিস থেকে বের হয়েছিল।',
    ),
    VerbExample(
      'They will leave for Khulna tomorrow.',
      'তারা আগামীকাল খুলনার উদ্দেশে রওনা হবে।',
    ),
  ],
  'stay': [
    VerbExample('I stay at home on Fridays.', 'শুক্রবারে আমি বাড়িতে থাকি।'),
    VerbExample(
      'We stayed at a hotel last night.',
      'গত রাতে আমরা একটি হোটেলে ছিলাম।',
    ),
    VerbExample(
      'She will stay with us for two days.',
      'সে দুই দিন আমাদের সঙ্গে থাকবে।',
    ),
  ],
  'pack': [
    VerbExample(
      'I pack my bag before school.',
      'স্কুলের আগে আমি আমার ব্যাগ গুছিয়ে নিই।',
    ),
    VerbExample(
      'She packed her clothes last night.',
      'গত রাতে সে তার কাপড় গুছিয়ে নিয়েছিল।',
    ),
    VerbExample(
      'We are packing for the trip now.',
      'আমরা এখন ভ্রমণের জন্য গোছগাছ করছি।',
    ),
  ],
  'carry': [
    VerbExample(
      'He carries a heavy bag daily.',
      'সে প্রতিদিন একটি ভারী ব্যাগ বহন করে।',
    ),
    VerbExample(
      'I carried the box upstairs.',
      'আমি বাক্সটি উপরে নিয়ে গিয়েছিলাম।',
    ),
    VerbExample(
      'She is carrying a baby now.',
      'সে এখন একটি শিশুকে কোলে নিয়েছে।',
    ),
  ],
  'drive': [
    VerbExample(
      'He drives a car very carefully.',
      'সে খুব সাবধানে গাড়ি চালায়।',
    ),
    VerbExample(
      'I drove to Chattogram last week.',
      'গত সপ্তাহে আমি গাড়ি চালিয়ে চট্টগ্রাম গিয়েছিলাম।',
    ),
    VerbExample(
      'She will drive us home tonight.',
      'আজ রাতে সে গাড়ি চালিয়ে আমাদের বাড়ি পৌঁছে দেবে।',
    ),
  ],
  'ride': [
    VerbExample(
      'Children ride bicycles in the village.',
      'গ্রামে শিশুরা সাইকেল চালায়।',
    ),
    VerbExample('He rode a horse yesterday.', 'সে গতকাল ঘোড়ায় চড়েছিল।'),
    VerbExample('We will ride the bus tomorrow.', 'আগামীকাল আমরা বাসে চড়ব।'),
  ],
  'return': [
    VerbExample(
      'I return home before evening daily.',
      'আমি প্রতিদিন সন্ধ্যার আগে বাড়ি ফিরি।',
    ),
    VerbExample(
      'They returned from Dhaka last night.',
      'গত রাতে তারা ঢাকা থেকে ফিরেছে।',
    ),
    VerbExample('She will return next week.', 'সে আগামী সপ্তাহে ফিরে আসবে।'),
  ],
  'explore': [
    VerbExample(
      'Tourists explore the old city daily.',
      'পর্যটকেরা প্রতিদিন পুরনো শহরটি ঘুরে দেখেন।',
    ),
    VerbExample(
      'We explored the forest last year.',
      'গত বছর আমরা বনটি অন্বেষণ করেছিলাম।',
    ),
    VerbExample(
      'They will explore the island tomorrow.',
      'তারা আগামীকাল দ্বীপটি ঘুরে দেখবে।',
    ),
  ],
  'learn': [
    VerbExample(
      'Children learn quickly through play.',
      'শিশুরা খেলার মাধ্যমে দ্রুত শেখে।',
    ),
    VerbExample('I learned English at school.', 'আমি স্কুলে ইংরেজি শিখেছিলাম।'),
    VerbExample('She is learning to drive now.', 'সে এখন গাড়ি চালানো শিখছে।'),
  ],
  'teach': [
    VerbExample(
      'She teaches English at our school.',
      'তিনি আমাদের স্কুলে ইংরেজি শেখান।',
    ),
    VerbExample(
      'He taught me mathematics yesterday.',
      'সে গতকাল আমাকে গণিত শিখিয়েছিল।',
    ),
    VerbExample(
      'They will teach computer skills tomorrow.',
      'তারা আগামীকাল কম্পিউটার দক্ষতা শেখাবে।',
    ),
  ],
  'study': [
    VerbExample(
      'I study English every morning.',
      'আমি প্রতিদিন সকালে ইংরেজি পড়ি।',
    ),
    VerbExample(
      'We studied hard for the exam.',
      'আমরা পরীক্ষার জন্য কঠোর পড়াশোনা করেছিলাম।',
    ),
    VerbExample(
      'She is studying in the library now.',
      'সে এখন লাইব্রেরিতে পড়াশোনা করছে।',
    ),
  ],
  'understand': [
    VerbExample(
      'I understand this lesson well.',
      'আমি এই পাঠটি ভালোভাবে বুঝতে পারি।',
    ),
    VerbExample(
      'He understood the problem quickly.',
      'সে দ্রুত সমস্যাটি বুঝেছিল।',
    ),
    VerbExample(
      'You will understand everything tomorrow.',
      'আগামীকাল তুমি সবকিছু বুঝতে পারবে।',
    ),
  ],
  'remember': [
    VerbExample(
      'I remember my childhood days.',
      'আমার শৈশবের দিনগুলো মনে আছে।',
    ),
    VerbExample(
      'She remembered my birthday yesterday.',
      'গতকাল সে আমার জন্মদিনের কথা মনে রেখেছিল।',
    ),
    VerbExample(
      'I will remember your kindness always.',
      'আমি সবসময় তোমার দয়ার কথা মনে রাখব।',
    ),
  ],
  'forget': [
    VerbExample(
      'I often forget my keys.',
      'আমি প্রায়ই আমার চাবির কথা ভুলে যাই।',
    ),
    VerbExample(
      'He forgot his homework yesterday.',
      'সে গতকাল তার বাড়ির কাজের কথা ভুলে গিয়েছিল।',
    ),
    VerbExample(
      'She will never forget this day.',
      'সে এই দিনটি কখনো ভুলবে না।',
    ),
  ],
  'explain': [
    VerbExample(
      'Our teacher explains lessons clearly.',
      'আমাদের শিক্ষক পাঠ স্পষ্টভাবে বুঝিয়ে দেন।',
    ),
    VerbExample(
      'He explained the rule yesterday.',
      'সে গতকাল নিয়মটি ব্যাখ্যা করেছিল।',
    ),
    VerbExample(
      'I will explain everything tomorrow.',
      'আগামীকাল আমি সবকিছু ব্যাখ্যা করব।',
    ),
  ],
  'pass': [
    VerbExample(
      'She passes every exam easily.',
      'সে প্রতিটি পরীক্ষায় সহজে পাস করে।',
    ),
    VerbExample(
      'I passed my SSC exam last year.',
      'গত বছর আমি এসএসসি পরীক্ষায় পাস করেছি।',
    ),
    VerbExample(
      'He will pass the test tomorrow.',
      'সে আগামীকাল পরীক্ষায় পাস করবে।',
    ),
  ],
  'fail': [
    VerbExample(
      'Lazy students often fail exams.',
      'অলস ছাত্ররা প্রায়ই পরীক্ষায় অকৃতকার্য হয়।',
    ),
    VerbExample(
      'He failed the test last month.',
      'গত মাসে সে পরীক্ষায় অকৃতকার্য হয়েছিল।',
    ),
    VerbExample(
      'Work hard, or you will fail.',
      'কঠোর পরিশ্রম করো, নইলে তুমি অকৃতকার্য হবে।',
    ),
  ],
  'graduate': [
    VerbExample(
      'Many students graduate every year.',
      'প্রতি বছর অনেক ছাত্র স্নাতক হয়।',
    ),
    VerbExample(
      'She graduated from Dhaka University last year.',
      'গত বছর সে ঢাকা বিশ্ববিদ্যালয় থেকে স্নাতক হয়েছে।',
    ),
    VerbExample('They will graduate this year.', 'তারা এই বছর স্নাতক হবে।'),
  ],
  'download': [
    VerbExample(
      'I download songs from the internet.',
      'আমি ইন্টারনেট থেকে গান ডাউনলোড করি।',
    ),
    VerbExample(
      'He downloaded the file yesterday.',
      'সে গতকাল ফাইলটি ডাউনলোড করেছিল।',
    ),
    VerbExample(
      'She is downloading the app now.',
      'সে এখন অ্যাপটি ডাউনলোড করছে।',
    ),
  ],
  'upload': [
    VerbExample(
      'I upload photos every week.',
      'আমি প্রতি সপ্তাহে ছবি আপলোড করি।',
    ),
    VerbExample(
      'She uploaded a video yesterday.',
      'সে গতকাল একটি ভিডিও আপলোড করেছিল।',
    ),
    VerbExample(
      'We will upload the documents tomorrow.',
      'আমরা আগামীকাল নথিগুলো আপলোড করব।',
    ),
  ],
  'search': [
    VerbExample('I search for answers on Google.', 'আমি গুগলে উত্তর খুঁজি।'),
    VerbExample(
      'He searched for his lost phone.',
      'সে তার হারানো ফোনটি খুঁজেছিল।',
    ),
    VerbExample(
      'They are searching for a new house now.',
      'তারা এখন একটি নতুন বাড়ি খুঁজছে।',
    ),
  ],
  'connect': [
    VerbExample(
      'I connect my phone to Wi-Fi daily.',
      'আমি প্রতিদিন আমার ফোন ওয়াই-ফাইয়ে সংযোগ করি।',
    ),
    VerbExample(
      'She connected the cable properly.',
      'সে তারটি ঠিকমতো সংযোগ করেছিল।',
    ),
    VerbExample(
      'We will connect the printer tomorrow.',
      'আমরা আগামীকাল প্রিন্টারটি সংযোগ করব।',
    ),
  ],
  'install': [
    VerbExample(
      'I install useful apps on my phone.',
      'আমি আমার ফোনে দরকারি অ্যাপ ইনস্টল করি।',
    ),
    VerbExample(
      'He installed the software yesterday.',
      'সে গতকাল সফটওয়্যারটি ইনস্টল করেছিল।',
    ),
    VerbExample(
      'They are installing a new fan now.',
      'তারা এখন একটি নতুন ফ্যান লাগাচ্ছে।',
    ),
  ],
  'update': [
    VerbExample(
      'I update my phone software regularly.',
      'আমি নিয়মিত আমার ফোনের সফটওয়্যার হালনাগাদ করি।',
    ),
    VerbExample(
      'She updated the app yesterday.',
      'সে গতকাল অ্যাপটি হালনাগাদ করেছিল।',
    ),
    VerbExample(
      'We will update the list tomorrow.',
      'আমরা আগামীকাল তালিকাটি হালনাগাদ করব।',
    ),
  ],
  'delete': [
    VerbExample(
      'I delete old files every month.',
      'আমি প্রতি মাসে পুরোনো ফাইল মুছে ফেলি।',
    ),
    VerbExample(
      'He deleted the photo by mistake.',
      'সে ভুল করে ছবিটি মুছে ফেলেছিল।',
    ),
    VerbExample(
      'She will delete her account tomorrow.',
      'সে আগামীকাল তার অ্যাকাউন্ট মুছে ফেলবে।',
    ),
  ],
  'save': [
    VerbExample('I save money every month.', 'আমি প্রতি মাসে টাকা সঞ্চয় করি।'),
    VerbExample(
      'She saved her work before leaving.',
      'চলে যাওয়ার আগে সে তার কাজ সংরক্ষণ করেছিল।',
    ),
    VerbExample(
      'We will save the file tomorrow.',
      'আমরা আগামীকাল ফাইলটি সংরক্ষণ করব।',
    ),
  ],
  'click': [
    VerbExample(
      'I click the button to start.',
      'শুরু করতে আমি বোতামে ক্লিক করি।',
    ),
    VerbExample(
      'He clicked the link yesterday.',
      'সে গতকাল লিংকটিতে ক্লিক করেছিল।',
    ),
    VerbExample('She is clicking photos now.', 'সে এখন ছবি তুলছে।'),
  ],
  'type': [
    VerbExample(
      'I type messages on my phone daily.',
      'আমি প্রতিদিন ফোনে বার্তা টাইপ করি।',
    ),
    VerbExample(
      'She typed a long letter yesterday.',
      'সে গতকাল একটি লম্বা চিঠি টাইপ করেছিল।',
    ),
    VerbExample('He is typing his name now.', 'সে এখন তার নাম টাইপ করছে।'),
  ],
  'charge': [
    VerbExample(
      'I charge my phone every night.',
      'আমি প্রতি রাতে আমার ফোন চার্জ করি।',
    ),
    VerbExample(
      'He charged his laptop yesterday.',
      'সে গতকাল তার ল্যাপটপ চার্জ করেছিল।',
    ),
    VerbExample('The phone is charging now.', 'ফোনটি এখন চার্জ হচ্ছে।'),
  ],
  'recycle': [
    VerbExample(
      'We recycle plastic bottles every week.',
      'আমরা প্রতি সপ্তাহে প্লাস্টিকের বোতল পুনর্ব্যবহার করি।',
    ),
    VerbExample(
      'They recycled old newspapers yesterday.',
      'তারা গতকাল পুরোনো সংবাদপত্র পুনর্ব্যবহার করেছিল।',
    ),
    VerbExample(
      'She will recycle glass jars tomorrow.',
      'সে আগামীকাল কাচের বয়াম পুনর্ব্যবহার করবে।',
    ),
  ],
  'protect': [
    VerbExample(
      'We protect trees and wild animals.',
      'আমরা গাছ ও বন্য প্রাণীদের রক্ষা করি।',
    ),
    VerbExample(
      'The fence protected the garden.',
      'বেড়াটি বাগানটিকে রক্ষা করেছিল।',
    ),
    VerbExample(
      'Sunscreen will protect your skin.',
      'সানস্ক্রিন তোমার ত্বক রক্ষা করবে।',
    ),
  ],
  'breathe': [
    VerbExample(
      'I breathe fresh air every morning.',
      'আমি প্রতিদিন সকালে তাজা বাতাসে শ্বাস নিই।',
    ),
    VerbExample(
      'He breathed slowly and stayed calm.',
      'সে ধীরে শ্বাস নিল এবং শান্ত থাকল।',
    ),
    VerbExample(
      'The baby is breathing normally now.',
      'শিশুটি এখন স্বাভাবিকভাবে শ্বাস নিচ্ছে।',
    ),
  ],
  'cure': [
    VerbExample(
      'This medicine cures infection quickly.',
      'এই ওষুধ দ্রুত সংক্রমণ নিরাময় করে।',
    ),
    VerbExample(
      'The doctor cured the patient.',
      'চিকিৎসক রোগীকে নিরাময় করেছিলেন।',
    ),
    VerbExample(
      'Rest will cure your headache.',
      'বিশ্রাম তোমার মাথাব্যথা সারিয়ে দেবে।',
    ),
  ],
  'heal': [
    VerbExample('Wounds heal with proper care.', 'যথাযত যত্নে ক্ষত সেরে ওঠে।'),
    VerbExample(
      'His broken arm healed last month.',
      'গত মাসে তার ভাঙা হাত সেরে উঠেছিল।',
    ),
    VerbExample('The wound will heal soon.', 'ক্ষতটি শীঘ্রই সেরে উঠবে।'),
  ],
  'suffer': [
    VerbExample(
      'Many people suffer from diabetes.',
      'অনেক মানুষ ডায়াবেটিসে কষ্ট পান।',
    ),
    VerbExample(
      'He suffered from fever last week.',
      'গত সপ্তাহে সে জ্বরে কষ্ট পেয়েছিল।',
    ),
    VerbExample(
      'Farmers will suffer without rain.',
      'বৃষ্টি না হলে কৃষকেরা কষ্ট পাবেন।',
    ),
  ],
  'prevent': [
    VerbExample(
      'Washing hands prevents disease.',
      'হাত ধোয়া রোগ প্রতিরোধ করে।',
    ),
    VerbExample(
      'The vaccine prevented many illnesses.',
      'টিকাটি অনেক অসুস্থতা প্রতিরোধ করেছিল।',
    ),
    VerbExample(
      'Regular exercise will prevent heart disease.',
      'নিয়মিত ব্যায়াম হৃদরোগ প্রতিরোধ করবে।',
    ),
  ],
  'diagnose': [
    VerbExample(
      'Doctors diagnose illness through tests.',
      'চিকিৎসকরা পরীক্ষার মাধ্যমে অসুস্থতা নির্ণয় করেন।',
    ),
    VerbExample(
      'She diagnosed the disease correctly.',
      'তিনি রোগটি সঠিকভাবে নির্ণয় করেছিলেন।',
    ),
    VerbExample(
      'The doctor will diagnose the problem tomorrow.',
      'চিকিৎসক আগামীকাল সমস্যাটি নির্ণয় করবেন।',
    ),
  ],
  'examine': [
    VerbExample(
      'The doctor examines patients every day.',
      'চিকিৎসক প্রতিদিন রোগীদের পরীক্ষা করেন।',
    ),
    VerbExample(
      'He examined my eyes yesterday.',
      'গতকাল তিনি আমার চোখ পরীক্ষা করেছিলেন।',
    ),
    VerbExample(
      'They will examine the documents tomorrow.',
      'তারা আগামীকাল নথিগুলো পরীক্ষা করবে।',
    ),
  ],
  'export': [
    VerbExample(
      'Bangladesh exports garments worldwide.',
      'বাংলাদেশ সারা বিশ্বে পোশাক রপ্তানি করে।',
    ),
    VerbExample(
      'The company exported rice last year.',
      'কোম্পানিটি গত বছর চাল রপ্তানি করেছিল।',
    ),
    VerbExample(
      'We will export tea next month.',
      'আমরা আগামী মাসে চা রপ্তানি করব।',
    ),
  ],
  'import': [
    VerbExample(
      'We import machinery from abroad.',
      'আমরা বিদেশ থেকে যন্ত্রপাতি আমদানি করি।',
    ),
    VerbExample(
      'They imported wheat last year.',
      'তারা গত বছর গম আমদানি করেছিল।',
    ),
    VerbExample(
      'The shop will import new phones soon.',
      'দোকানটি শীঘ্রই নতুন ফোন আমদানি করবে।',
    ),
  ],
  'invest': [
    VerbExample(
      'I invest money for the future.',
      'আমি ভবিষ্যতের জন্য টাকা বিনিয়োগ করি।',
    ),
    VerbExample(
      'He invested in a small business.',
      'সে একটি ছোট ব্যবসায় বিনিয়োগ করেছিল।',
    ),
    VerbExample(
      'She will invest wisely next year.',
      'সে আগামী বছর বুদ্ধিমত্তার সঙ্গে বিনিয়োগ করবে।',
    ),
  ],
  'resign': [
    VerbExample(
      'Workers resign for better jobs.',
      'শ্রমিকেরা ভালো চাকরির জন্য পদত্যাগ করেন।',
    ),
    VerbExample(
      'He resigned from his job yesterday.',
      'সে গতকাল তার চাকরি থেকে পদত্যাগ করেছিল।',
    ),
    VerbExample('She will resign next month.', 'সে আগামী মাসে পদত্যাগ করবে।'),
  ],
  'hire': [
    VerbExample(
      'We hire skilled workers regularly.',
      'আমরা নিয়মিত দক্ষ শ্রমিক নিয়োগ দিই।',
    ),
    VerbExample(
      'The company hired ten people last week.',
      'গত সপ্তাহে কোম্পানিটি দশজনকে নিয়োগ দিয়েছিল।',
    ),
    VerbExample(
      'They will hire a new manager tomorrow.',
      'তারা আগামীকাল একজন নতুন ব্যবস্থাপক নিয়োগ দেবে।',
    ),
  ],
  'earn': [
    VerbExample(
      'She earns money through freelancing.',
      'তিনি ফ্রিল্যান্সিং করে টাকা উপার্জন করেন।',
    ),
    VerbExample(
      'I earned some money last month.',
      'গত মাসে আমি কিছু টাকা উপার্জন করেছিলাম।',
    ),
    VerbExample(
      'He will earn more next year.',
      'সে আগামী বছর আরও বেশি উপার্জন করবে।',
    ),
  ],
  'negotiate': [
    VerbExample(
      'We negotiate prices with suppliers.',
      'আমরা সরবরাহকারীদের সঙ্গে দাম নিয়ে আলোচনা করি।',
    ),
    VerbExample(
      'They negotiated a good deal yesterday.',
      'তারা গতকাল একটি ভালো চুক্তি আলোচনা করে ঠিক করেছিল।',
    ),
    VerbExample(
      'I will negotiate with the landlord tomorrow.',
      'আগামীকাল আমি বাড়িওয়ালার সঙ্গে আলোচনা করব।',
    ),
  ],
  'accept': [
    VerbExample(
      'I accept your kind invitation.',
      'আমি তোমার আন্তরিক আমন্ত্রণ গ্রহণ করি।',
    ),
    VerbExample(
      'She accepted the job offer yesterday.',
      'সে গতকাল চাকরির প্রস্তাবটি গ্রহণ করেছিল।',
    ),
    VerbExample(
      'We will accept your proposal tomorrow.',
      'আমরা আগামীকাল তোমার প্রস্তাব গ্রহণ করব।',
    ),
  ],
  'achieve': [
    VerbExample(
      'Hard work helps us achieve success.',
      'কঠোর পরিশ্রম আমাদের সাফল্য অর্জনে সাহায্য করে।',
    ),
    VerbExample(
      'He achieved his goal last year.',
      'গত বছর সে তার লক্ষ্য অর্জন করেছিল।',
    ),
    VerbExample(
      'You will achieve great things one day.',
      'একদিন তুমি বড় কিছু অর্জন করবে।',
    ),
  ],
  'allow': [
    VerbExample(
      'My parents allow me to play daily.',
      'আমার বাবা-মা আমাকে প্রতিদিন খেলতে দেন।',
    ),
    VerbExample(
      'The teacher allowed us to leave early.',
      'শিক্ষক আমাদের তাড়াতাড়ি যেতে দিয়েছিলেন।',
    ),
    VerbExample(
      'They will allow visitors tomorrow.',
      'তারা আগামীকাল দর্শনার্থীদের অনুমতি দেবে।',
    ),
  ],
  'ask': [
    VerbExample('I ask questions in class.', 'আমি ক্লাসে প্রশ্ন জিজ্ঞাসা করি।'),
    VerbExample(
      'She asked me about my family.',
      'সে আমার পরিবার সম্পর্কে জিজ্ঞাসা করেছিল।',
    ),
    VerbExample(
      'I will ask my teacher tomorrow.',
      'আগামীকাল আমি আমার শিক্ষককে জিজ্ঞাসা করব।',
    ),
  ],
  'become': [
    VerbExample('She wants to become a doctor.', 'তিনি ডাক্তার হতে চান।'),
    VerbExample('He became a teacher last year.', 'গত বছর সে শিক্ষক হয়েছিল।'),
    VerbExample('You will become successful one day.', 'একদিন তুমি সফল হবে।'),
  ],
  'begin': [
    VerbExample('Classes begin at nine today.', 'আজ নয়টায় ক্লাস শুরু হয়।'),
    VerbExample(
      'The meeting began late yesterday.',
      'গতকাল সভাটি দেরিতে শুরু হয়েছিল।',
    ),
    VerbExample('The exam will begin tomorrow.', 'আগামীকাল পরীক্ষা শুরু হবে।'),
  ],
  'believe': [
    VerbExample(
      'I believe your honest words.',
      'আমি তোমার সৎ কথায় বিশ্বাস করি।',
    ),
    VerbExample(
      'She believed the story yesterday.',
      'সে গতকাল গল্পটি বিশ্বাস করেছিল।',
    ),
    VerbExample(
      'They will believe the truth soon.',
      'তারা শীঘ্রই সত্যটি বিশ্বাস করবে।',
    ),
  ],
  'borrow': [
    VerbExample(
      'I borrow books from the library.',
      'আমি লাইব্রেরি থেকে বই ধার নিই।',
    ),
    VerbExample(
      'He borrowed my pen yesterday.',
      'সে গতকাল আমার কলমটি ধার নিয়েছিল।',
    ),
    VerbExample(
      'I will borrow your notebook tomorrow.',
      'আগামীকাল আমি তোমার খাতাটি ধার নেব।',
    ),
  ],
  'bring': [
    VerbExample(
      'I bring my lunch to school daily.',
      'আমি প্রতিদিন স্কুলে আমার দুপুরের খাবার নিয়ে আসি।',
    ),
    VerbExample(
      'She brought flowers for mother.',
      'সে মায়ের জন্য ফুল নিয়ে এসেছিল।',
    ),
    VerbExample(
      'He will bring his book tomorrow.',
      'সে আগামীকাল তার বইটি নিয়ে আসবে।',
    ),
  ],
  'build': [
    VerbExample(
      'They build houses in our village.',
      'তারা আমাদের গ্রামে বাড়ি তৈরি করে।',
    ),
    VerbExample(
      'We built a new house last year.',
      'গত বছর আমরা একটি নতুন বাড়ি তৈরি করেছিলাম।',
    ),
    VerbExample(
      'The workers are building a bridge now.',
      'শ্রমিকেরা এখন একটি সেতু তৈরি করছে।',
    ),
  ],
  'call': [
    VerbExample(
      'I call my mother every day.',
      'আমি প্রতিদিন আমার মাকে ফোন করি।',
    ),
    VerbExample('He called me last night.', 'গত রাতে সে আমাকে ফোন করেছিল।'),
    VerbExample('She will call you tomorrow.', 'সে আগামীকাল তোমাকে ফোন করবে।'),
  ],
  'catch': [
    VerbExample(
      'I catch the bus at eight daily.',
      'আমি প্রতিদিন আটটায় বাস ধরি।',
    ),
    VerbExample(
      'He caught a big fish yesterday.',
      'সে গতকাল একটি বড় মাছ ধরেছিল।',
    ),
    VerbExample(
      'She will catch the train tomorrow.',
      'সে আগামীকাল ট্রেনটি ধরবে।',
    ),
  ],
  'change': [
    VerbExample(
      'I change my clothes after school.',
      'স্কুলের পর আমি জামাকাপড় বদলে নিই।',
    ),
    VerbExample(
      'She changed her plan yesterday.',
      'সে গতকাল তার পরিকল্পনা বদলে ফেলেছিল।',
    ),
    VerbExample(
      'The weather will change tomorrow.',
      'আগামীকাল আবহাওয়া বদলে যাবে।',
    ),
  ],
  'choose': [
    VerbExample(
      'I choose fresh vegetables daily.',
      'আমি প্রতিদিন তাজা সবজি বেছে নিই।',
    ),
    VerbExample(
      'He chose the red shirt yesterday.',
      'সে গতকাল লাল শার্টটি বেছে নিয়েছিল।',
    ),
    VerbExample(
      'We will choose a leader tomorrow.',
      'আমরা আগামীকাল একজন নেতা বেছে নেব।',
    ),
  ],
  'decide': [
    VerbExample(
      'We decide everything together.',
      'আমরা সবকিছু একসঙ্গে সিদ্ধান্ত নিই।',
    ),
    VerbExample(
      'She decided to study medicine.',
      'সে চিকিৎসাবিদ্যা পড়ার সিদ্ধান্ত নিয়েছিল।',
    ),
    VerbExample('They will decide tomorrow.', 'তারা আগামীকাল সিদ্ধান্ত নেবে।'),
  ],
  'develop': [
    VerbExample(
      'Reading develops our mind.',
      'পড়াশোনা আমাদের মনকে উন্নত করে।',
    ),
    VerbExample(
      'The city developed quickly last year.',
      'গত বছর শহরটি দ্রুত উন্নত হয়েছিল।',
    ),
    VerbExample(
      'Practice will develop your skills.',
      'অনুশীলন তোমার দক্ষতা বাড়াবে।',
    ),
  ],
  'discover': [
    VerbExample(
      'Scientists discover new things every year.',
      'বিজ্ঞানীরা প্রতি বছর নতুন জিনিস আবিষ্কার করেন।',
    ),
    VerbExample(
      'They discovered a new place yesterday.',
      'তারা গতকাল একটি নতুন জায়গা আবিষ্কার করেছিল।',
    ),
    VerbExample(
      'We will discover the truth soon.',
      'আমরা শীঘ্রই সত্যটি আবিষ্কার করব।',
    ),
  ],
  'find': [
    VerbExample(
      'I always find time to read.',
      'আমি সবসময় পড়ার সময় বের করে নিই।',
    ),
    VerbExample(
      'He found his lost keys yesterday.',
      'সে গতকাল তার হারানো চাবিগুলো খুঁজে পেয়েছিল।',
    ),
    VerbExample(
      'She will find a good job soon.',
      'সে শীঘ্রই একটি ভালো চাকরি পাবে।',
    ),
  ],
  'finish': [
    VerbExample(
      'I finish my homework before dinner.',
      'রাতের খাবারের আগে আমি বাড়ির কাজ শেষ করি।',
    ),
    VerbExample(
      'We finished the work yesterday.',
      'আমরা গতকাল কাজটি শেষ করেছিলাম।',
    ),
    VerbExample(
      'She will finish the book tomorrow.',
      'সে আগামীকাল বইটি শেষ করবে।',
    ),
  ],
  'follow': [
    VerbExample(
      'I follow the school rules.',
      'আমি বিদ্যালয়ের নিয়ম মেনে চলি।',
    ),
    VerbExample(
      'He followed his father\'s advice.',
      'সে তার বাবার উপদেশ মেনে চলেছিল।',
    ),
    VerbExample(
      'We will follow the instructions tomorrow.',
      'আমরা আগামীকাল নির্দেশনা মেনে চলব।',
    ),
  ],
  'give': [
    VerbExample('I give food to the poor.', 'আমি গরিবদের খাবার দিই।'),
    VerbExample(
      'She gave me a gift yesterday.',
      'সে গতকাল আমাকে একটি উপহার দিয়েছিল।',
    ),
    VerbExample(
      'They will give prizes tomorrow.',
      'তারা আগামীকাল পুরস্কার দেবে।',
    ),
  ],
  'grow': [
    VerbExample('Plants grow in sunlight.', 'গাছপালা সূর্যের আলোতে বেড়ে ওঠে।'),
    VerbExample('The tree grew very tall.', 'গাছটি অনেক লম্বা হয়েছিল।'),
    VerbExample('Rice will grow well this season.', 'এই মৌসুমে ধান ভালো হবে।'),
  ],
  'happen': [
    VerbExample(
      'Accidents happen on busy roads.',
      'ব্যস্ত রাস্তায় দুর্ঘটনা ঘটে।',
    ),
    VerbExample(
      'Something strange happened yesterday.',
      'গতকাল অদ্ভুত কিছু ঘটেছিল।',
    ),
    VerbExample(
      'Something good will happen tomorrow.',
      'আগামীকাল ভালো কিছু ঘটবে।',
    ),
  ],
  'help': [
    VerbExample(
      'I help my mother daily.',
      'আমি প্রতিদিন আমার মাকে সাহায্য করি।',
    ),
    VerbExample(
      'He helped the old man yesterday.',
      'সে গতকাল বৃদ্ধ লোকটিকে সাহায্য করেছিল।',
    ),
    VerbExample(
      'We will help you tomorrow.',
      'আমরা আগামীকাল তোমাকে সাহায্য করব।',
    ),
  ],
  'hope': [
    VerbExample('I hope you succeed soon.', 'আমি আশা করি তুমি শীঘ্রই সফল হবে।'),
    VerbExample(
      'We hoped for good weather yesterday.',
      'গতকাল আমরা ভালো আবহাওয়ার আশা করেছিলাম।',
    ),
    VerbExample('I am hoping for good news.', 'আমি ভালো খবরের আশা করছি।'),
  ],
  'improve': [
    VerbExample(
      'Practice improves our English.',
      'অনুশীলন আমাদের ইংরেজি উন্নত করে।',
    ),
    VerbExample(
      'He improved his handwriting last month.',
      'গত মাসে সে তার হাতের লেখা উন্নত করেছিল।',
    ),
    VerbExample(
      'Your health will improve soon.',
      'তোমার স্বাস্থ্য শীঘ্রই উন্নত হবে।',
    ),
  ],
  'include': [
    VerbExample(
      'The price includes breakfast.',
      'দামের মধ্যে সকালের নাশতা অন্তর্ভুক্ত আছে।',
    ),
    VerbExample(
      'She included my name in the list.',
      'সে তালিকায় আমার নাম অন্তর্ভুক্ত করেছিল।',
    ),
    VerbExample(
      'We will include everyone tomorrow.',
      'আমরা আগামীকাল সবাইকে অন্তর্ভুক্ত করব।',
    ),
  ],
  'live': [
    VerbExample('We live in Dhaka city.', 'আমরা ঢাকা শহরে বাস করি।'),
    VerbExample('He lived in a village before.', 'সে আগে একটি গ্রামে বাস করত।'),
    VerbExample(
      'They will live abroad next year.',
      'তারা আগামী বছর বিদেশে বাস করবে।',
    ),
  ],
  'meet': [
    VerbExample(
      'I meet my friends every Friday.',
      'আমি প্রতি শুক্রবার বন্ধুদের সঙ্গে দেখা করি।',
    ),
    VerbExample(
      'She met her teacher yesterday.',
      'সে গতকাল তার শিক্ষকের সঙ্গে দেখা করেছিল।',
    ),
    VerbExample(
      'I will meet you tomorrow.',
      'আগামীকাল আমি তোমার সঙ্গে দেখা করব।',
    ),
  ],
  'need': [
    VerbExample('I need some fresh water.', 'আমার কিছু বিশুদ্ধ পানি প্রয়োজন।'),
    VerbExample(
      'He needed help yesterday.',
      'গতকাল তার সাহায্যের প্রয়োজন হয়েছিল।',
    ),
    VerbExample(
      'We will need more time tomorrow.',
      'আগামীকাল আমাদের আরও সময় লাগবে।',
    ),
  ],
  'play': [
    VerbExample('Children play in the field.', 'শিশুরা মাঠে খেলা করে।'),
    VerbExample(
      'We played cricket yesterday.',
      'আমরা গতকাল ক্রিকেট খেলেছিলাম।',
    ),
    VerbExample('They are playing football now.', 'তারা এখন ফুটবল খেলছে।'),
  ],
  'prepare': [
    VerbExample(
      'I prepare for my exam daily.',
      'আমি প্রতিদিন পরীক্ষার জন্য প্রস্তুতি নিই।',
    ),
    VerbExample(
      'Mother prepared delicious food yesterday.',
      'মা গতকাল মজার খাবার তৈরি করেছিলেন।',
    ),
    VerbExample(
      'We are preparing for Eid now.',
      'আমরা এখন ঈদের জন্য প্রস্তুতি নিচ্ছি।',
    ),
  ],
  'send': [
    VerbExample(
      'I send messages to my friends daily.',
      'আমি প্রতিদিন বন্ধুদের বার্তা পাঠাই।',
    ),
    VerbExample(
      'She sent me a letter yesterday.',
      'সে গতকাল আমাকে একটি চিঠি পাঠিয়েছিল।',
    ),
    VerbExample(
      'He will send the parcel tomorrow.',
      'সে আগামীকাল পার্সেলটি পাঠাবে।',
    ),
  ],
  'start': [
    VerbExample(
      'I start work at nine daily.',
      'আমি প্রতিদিন নয়টায় কাজ শুরু করি।',
    ),
    VerbExample(
      'The class started late yesterday.',
      'গতকাল ক্লাসটি দেরিতে শুরু হয়েছিল।',
    ),
    VerbExample(
      'We will start a new project tomorrow.',
      'আমরা আগামীকাল একটি নতুন প্রকল্প শুরু করব।',
    ),
  ],
  'take': [
    VerbExample('I take the bus to school.', 'আমি বাসে করে স্কুলে যাই।'),
    VerbExample('He took a photo yesterday.', 'সে গতকাল একটি ছবি তুলেছিল।'),
    VerbExample('She will take rest tomorrow.', 'সে আগামীকাল বিশ্রাম নেবে।'),
  ],
  'think': [
    VerbExample('I think English is easy.', 'আমার মনে হয় ইংরেজি সহজ।'),
    VerbExample(
      'He thought about the problem yesterday.',
      'সে গতকাল সমস্যাটি নিয়ে ভেবেছিল।',
    ),
    VerbExample(
      'We will think about it tomorrow.',
      'আমরা আগামীকাল এ নিয়ে ভাবব।',
    ),
  ],
  'use': [
    VerbExample('I use this pen daily.', 'আমি প্রতিদিন এই কলমটি ব্যবহার করি।'),
    VerbExample(
      'She used my phone yesterday.',
      'সে গতকাল আমার ফোনটি ব্যবহার করেছিল।',
    ),
    VerbExample(
      'They are using computers now.',
      'তারা এখন কম্পিউটার ব্যবহার করছে।',
    ),
  ],
  'enjoy': [
    VerbExample('I enjoy reading stories.', 'আমি গল্প পড়তে উপভোগ করি।'),
    VerbExample(
      'We enjoyed the picnic yesterday.',
      'আমরা গতকাল পিকনিকটি উপভোগ করেছিলাম।',
    ),
    VerbExample('She will enjoy the holiday.', 'সে ছুটিটি উপভোগ করবে।'),
  ],
  'avoid': [
    VerbExample(
      'I avoid mistakes during exams.',
      'পরীক্ষার সময় আমি ভুল এড়িয়ে চলি।',
    ),
    VerbExample(
      'He avoided the busy road yesterday.',
      'সে গতকাল ব্যস্ত রাস্তাটি এড়িয়ে গিয়েছিল।',
    ),
    VerbExample('We will avoid junk food.', 'আমরা জাঙ্ক ফুড এড়িয়ে চলব।'),
  ],
  'compare': [
    VerbExample(
      'I compare prices before buying.',
      'কেনার আগে আমি দাম তুলনা করি।',
    ),
    VerbExample(
      'She compared two phones yesterday.',
      'সে গতকাল দুটি ফোন তুলনা করেছিল।',
    ),
    VerbExample(
      'They will compare results tomorrow.',
      'তারা আগামীকাল ফলাফল তুলনা করবে।',
    ),
  ],
  'deliver': [
    VerbExample(
      'The postman delivers letters daily.',
      'ডাকপিয়ন প্রতিদিন চিঠি পৌঁছে দেন।',
    ),
    VerbExample(
      'He delivered the parcel yesterday.',
      'সে গতকাল পার্সেলটি পৌঁছে দিয়েছিল।',
    ),
    VerbExample(
      'We will deliver your order tomorrow.',
      'আমরা আগামীকাল তোমার অর্ডার পৌঁছে দেব।',
    ),
  ],
  'invite': [
    VerbExample(
      'I invite friends for dinner.',
      'আমি বন্ধুদের রাতের খাবারের জন্য আমন্ত্রণ জানাই।',
    ),
    VerbExample(
      'She invited us to her wedding.',
      'সে আমাদের তার বিয়েতে আমন্ত্রণ জানিয়েছিল।',
    ),
    VerbExample(
      'They will invite everyone tomorrow.',
      'তারা আগামীকাল সবাইকে আমন্ত্রণ জানাবে।',
    ),
  ],
};
