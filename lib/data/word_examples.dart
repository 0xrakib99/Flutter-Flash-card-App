import '../models.dart';
import 'degree_forms.dart';
import 'verb_examples.dart';

/// Four extra example sentences for every non-verb built-in word.
/// Together with the word's own example in words.dart, every word
/// in all 8 parts of speech shows 5 sentences on its card back.
/// Verbs keep their form-based 5 sentences in verb_examples.dart.
const extraExamplesById = <String, List<VerbExample>>{
  // ---- noun ----
  'daily-001': [
    VerbExample(
      'The morning is cool and quiet today.',
      'আজ সকালটি ঠান্ডা ও শান্ত।',
    ),
    VerbExample('We drink tea in the morning.', 'আমরা সকালে চা পান করি।'),
    VerbExample(
      'Birds sing early in the morning.',
      'পাখিরা ভোর সকালে গান গায়।',
    ),
    VerbExample(
      'My classes start in the morning.',
      'আমার ক্লাস সকালে শুরু হয়।',
    ),
  ],
  'daily-002': [
    VerbExample(
      'The evening sky looks beautiful today.',
      'আজ সন্ধ্যার আকাশ সুন্দর দেখাচ্ছে।',
    ),
    VerbExample(
      'We play football in the evening.',
      'আমরা সন্ধ্যায় ফুটবল খেলি।',
    ),
    VerbExample(
      'Mother cooks dinner every evening.',
      'মা প্রতি সন্ধ্যায় রাতের খাবার রান্না করেন।',
    ),
    VerbExample('It gets dark in the evening.', 'সন্ধ্যায় অন্ধকার হয়ে যায়।'),
  ],
  'daily-003': [
    VerbExample('The night is very quiet here.', 'এখানে রাত খুব শান্ত।'),
    VerbExample(
      'Stars shine brightly at night.',
      'রাতে তারাগুলো উজ্জ্বলভাবে জ্বলে।',
    ),
    VerbExample(
      'We sleep early every night.',
      'আমরা প্রতি রাতে তাড়াতাড়ি ঘুমাই।',
    ),
    VerbExample('The baby cried last night.', 'শিশুটি গত রাতে কেঁদেছিল।'),
  ],
  'daily-007': [
    VerbExample(
      'Please come to my home tomorrow.',
      'দয়া করে আগামীকাল আমার বাড়িতে এসো।',
    ),
    VerbExample(
      'Our home is small but clean.',
      'আমাদের বাড়ি ছোট হলেও পরিষ্কার।',
    ),
    VerbExample(
      'He returned home after school.',
      'সে স্কুলের পর বাড়ি ফিরেছে।',
    ),
    VerbExample(
      'There is a garden behind our home.',
      'আমাদের বাড়ির পেছনে একটি বাগান আছে।',
    ),
  ],
  'daily-008': [
    VerbExample(
      'My family has five members.',
      'আমার পরিবারে পাঁচজন সদস্য আছে।',
    ),
    VerbExample(
      'We eat together as a family.',
      'আমরা পরিবার হিসেবে একসঙ্গে খাই।',
    ),
    VerbExample(
      'Her family came from Chattogram.',
      'তার পরিবার চট্টগ্রাম থেকে এসেছে।',
    ),
    VerbExample(
      'A happy family helps children grow.',
      'একটি সুখী পরিবার শিশুদের বেড়ে উঠতে সাহায্য করে।',
    ),
  ],
  'daily-009': [
    VerbExample('Rahim is my best friend.', 'রহিম আমার সবচেয়ে ভালো বন্ধু।'),
    VerbExample(
      'I called my friend last night.',
      'আমি গত রাতে আমার বন্ধুকে ফোন করেছিলাম।',
    ),
    VerbExample(
      'A true friend tells the truth.',
      'একজন প্রকৃত বন্ধু সত্য কথা বলে।',
    ),
    VerbExample(
      'My friend lives near the market.',
      'আমার বন্ধু বাজারের কাছে থাকে।',
    ),
  ],
  'daily-010': [
    VerbExample('Our school opens at ten.', 'আমাদের স্কুল দশটায় খোলে।'),
    VerbExample(
      'She walks to school every day.',
      'সে প্রতিদিন হেঁটে স্কুলে যায়।',
    ),
    VerbExample(
      'The school has a big playground.',
      'স্কুলটিতে একটি বড় খেলার মাঠ আছে।',
    ),
    VerbExample('We learn English at school.', 'আমরা স্কুলে ইংরেজি শিখি।'),
  ],
  'daily-011': [
    VerbExample('Our teacher is very kind.', 'আমাদের শিক্ষক খুব দয়ালু।'),
    VerbExample('The teacher wrote on the board.', 'শিক্ষক বোর্ডে লিখলেন।'),
    VerbExample(
      'Ask the teacher if you are confused.',
      'বুঝতে না পারলে শিক্ষককে জিজ্ঞেস করো।',
    ),
    VerbExample(
      'A good teacher inspires students.',
      'একজন ভালো শিক্ষক শিক্ষার্থীদের অনুপ্রাণিত করেন।',
    ),
  ],
  'daily-012': [
    VerbExample('He is a clever student.', 'সে একজন মেধাবী ছাত্র।'),
    VerbExample('The student raised his hand.', 'ছাত্রটি তার হাত তুলল।'),
    VerbExample(
      'Every student needs a notebook.',
      'প্রতিটি ছাত্রের একটি খাতা দরকার।',
    ),
    VerbExample(
      'That student scored the highest marks.',
      'ওই ছাত্রটি সবচেয়ে বেশি নম্বর পেয়েছে।',
    ),
  ],
  'daily-013': [
    VerbExample(
      'I bought a new book yesterday.',
      'আমি গতকাল একটি নতুন বই কিনেছি।',
    ),
    VerbExample(
      'Please open your book to page ten.',
      'দয়া করে তোমার বইয়ের দশ নম্বর পৃষ্ঠা খোলো।',
    ),
    VerbExample('This book has many pictures.', 'এই বইটিতে অনেক ছবি আছে।'),
    VerbExample('She keeps her book in her bag.', 'সে তার বই ব্যাগে রাখে।'),
  ],
  'daily-014': [
    VerbExample('My pen has blue ink.', 'আমার কলমে নীল কালি আছে।'),
    VerbExample('Can I borrow your pen?', 'আমি কি তোমার কলমটি ধার নিতে পারি?'),
    VerbExample('The pen fell on the floor.', 'কলমটি মেঝেতে পড়ে গেল।'),
    VerbExample('Write your name with a pen.', 'কলম দিয়ে তোমার নাম লেখো।'),
  ],
  'daily-015': [
    VerbExample(
      'Please charge your phone tonight.',
      'দয়া করে আজ রাতে তোমার ফোন চার্জ দাও।',
    ),
    VerbExample(
      'His phone rang during class.',
      'ক্লাসের সময় তার ফোন বেজে উঠল।',
    ),
    VerbExample('I left my phone at home.', 'আমি আমার ফোন বাড়িতে রেখে এসেছি।'),
    VerbExample('This phone takes clear photos.', 'এই ফোনে পরিষ্কার ছবি ওঠে।'),
  ],
  'daily-016': [
    VerbExample(
      'We need money to buy rice.',
      'ভাত কেনার জন্য আমাদের টাকা দরকার।',
    ),
    VerbExample('Do not waste money on toys.', 'খেলনায় টাকা নষ্ট করো না।'),
    VerbExample(
      'She keeps money in a small box.',
      'সে একটি ছোট বাক্সে টাকা রাখে।',
    ),
    VerbExample('How much money do you have?', 'তোমার কাছে কত টাকা আছে?'),
  ],
  'daily-017': [
    VerbExample('What time is it now?', 'এখন কয়টা বাজে?'),
    VerbExample('We have little time today.', 'আজ আমাদের সময় কম আছে।'),
    VerbExample(
      'Please come on time tomorrow.',
      'দয়া করে আগামীকাল সময়মতো এসো।',
    ),
    VerbExample(
      'Study time starts after dinner.',
      'রাতের খাবারের পর পড়ার সময় শুরু হয়।',
    ),
  ],
  'daily-018': [
    VerbExample('Today is a sunny day.', 'আজ একটি রৌদ্রোজ্জ্বল দিন।'),
    VerbExample(
      'We rested all day on Friday.',
      'শুক্রবার আমরা সারাদিন বিশ্রাম নিয়েছি।',
    ),
    VerbExample('A day has twenty-four hours.', 'এক দিনে চব্বিশ ঘণ্টা থাকে।'),
    VerbExample('It rained the whole day.', 'সারাদিন বৃষ্টি হয়েছে।'),
  ],
  'daily-019': [
    VerbExample('School is closed this week.', 'এই সপ্তাহে স্কুল বন্ধ আছে।'),
    VerbExample('A week has seven days.', 'এক সপ্তাহে সাত দিন থাকে।'),
    VerbExample('We will travel next week.', 'আমরা আগামী সপ্তাহে ভ্রমণ করব।'),
    VerbExample(
      'He visits us every week.',
      'সে প্রতি সপ্তাহে আমাদের কাছে আসে।',
    ),
  ],
  'daily-020': [
    VerbExample('Ramadan is a holy month.', 'রমজান একটি পবিত্র মাস।'),
    VerbExample('This month has thirty days.', 'এই মাসে ত্রিশ দিন আছে।'),
    VerbExample('We pay rent every month.', 'আমরা প্রতি মাসে ভাড়া দিই।'),
    VerbExample('The exam is next month.', 'পরীক্ষা আগামী মাসে।'),
  ],
  'daily-021': [
    VerbExample(
      'I am twelve years old this year.',
      'এই বছর আমার বয়স বারো বছর।',
    ),
    VerbExample('A year has twelve months.', 'এক বছরে বারো মাস থাকে।'),
    VerbExample('We planted trees last year.', 'আমরা গত বছর গাছ লাগিয়েছিলাম।'),
    VerbExample('Happy new year to everyone.', 'সবাইকে নতুন বছরের শুভেচ্ছা।'),
  ],
  'daily-022': [
    VerbExample(
      'My father goes to work early.',
      'আমার বাবা তাড়াতাড়ি কাজে যান।',
    ),
    VerbExample('This work needs great care.', 'এই কাজে অনেক যত্ন দরকার।'),
    VerbExample(
      'She finished her work quickly.',
      'সে দ্রুত তার কাজ শেষ করেছে।',
    ),
    VerbExample('Hard work brings success.', 'কঠোর পরিশ্রম সাফল্য আনে।'),
  ],
  'daily-023': [
    VerbExample('He is looking for a job.', 'সে একটি চাকরি খুঁজছে।'),
    VerbExample('This job pays well.', 'এই চাকরিতে ভালো বেতন পাওয়া যায়।'),
    VerbExample('My sister loves her job.', 'আমার বোন তার চাকরি ভালোবাসে।'),
    VerbExample('Apply for the job today.', 'আজই চাকরির জন্য আবেদন করো।'),
  ],
  'daily-024': [
    VerbExample(
      'The market is crowded on Friday.',
      'শুক্রবার বাজারে ভিড় থাকে।',
    ),
    VerbExample(
      'We bought fish from the market.',
      'আমরা বাজার থেকে মাছ কিনেছি।',
    ),
    VerbExample(
      'This market sells fresh vegetables.',
      'এই বাজারে তাজা সবজি বিক্রি হয়।',
    ),
    VerbExample(
      'Father went to the market early.',
      'বাবা তাড়াতাড়ি বাজারে গেছেন।',
    ),
  ],
  'daily-025': [
    VerbExample('Be careful on the road.', 'রাস্তায় সাবধানে থাকো।'),
    VerbExample(
      'This road leads to the village.',
      'এই রাস্তাটি গ্রামের দিকে গেছে।',
    ),
    VerbExample('The road is wet after rain.', 'বৃষ্টির পর রাস্তা ভিজে আছে।'),
    VerbExample(
      'Workers are repairing the road.',
      'শ্রমিকরা রাস্তা মেরামত করছে।',
    ),
  ],
  'daily-026': [
    VerbExample('We take a bus to Dhaka.', 'আমরা ঢাকায় যেতে বাসে উঠি।'),
    VerbExample('The bus is full today.', 'আজ বাসটি পূর্ণ।'),
    VerbExample('Wait for the bus here.', 'এখানে বাসের জন্য অপেক্ষা করো।'),
    VerbExample('That bus goes to our school.', 'ওই বাসটি আমাদের স্কুলে যায়।'),
  ],
  'daily-027': [
    VerbExample('We built a new house.', 'আমরা একটি নতুন ঘর তৈরি করেছি।'),
    VerbExample('Their house is beside the river.', 'তাদের ঘর নদীর পাশে।'),
    VerbExample('Please enter the house quietly.', 'দয়া করে চুপচাপ ঘরে ঢোকো।'),
    VerbExample('This house has a tin roof.', 'এই ঘরের চাল টিনের।'),
  ],
  'daily-028': [
    VerbExample(
      'Her room has a small window.',
      'তার কক্ষে একটি ছোট জানালা আছে।',
    ),
    VerbExample(
      'Clean your room before guests arrive.',
      'অতিথি আসার আগে তোমার কক্ষ পরিষ্কার করো।',
    ),
    VerbExample('We study in this room.', 'আমরা এই কক্ষে পড়াশোনা করি।'),
    VerbExample('The room feels cool today.', 'আজ কক্ষটি ঠান্ডা লাগছে।'),
  ],
  'daily-029': [
    VerbExample('Knock on the door first.', 'প্রথমে দরজায় টোকা দাও।'),
    VerbExample('The door is locked now.', 'দরজাটি এখন তালাবদ্ধ আছে।'),
    VerbExample('She opened the door slowly.', 'সে ধীরে ধীরে দরজা খুলল।'),
    VerbExample('Paint the door green.', 'দরজাটি সবুজ রং করো।'),
  ],
  'daily-030': [
    VerbExample('Rain came through the window.', 'জানালা দিয়ে বৃষ্টি ঢুকেছে।'),
    VerbExample(
      'She looked out of the window.',
      'সে জানালা দিয়ে বাইরে তাকাল।',
    ),
    VerbExample('Close the window at night.', 'রাতে জানালাটি বন্ধ করে দাও।'),
    VerbExample(
      'A bird sat near the window.',
      'একটি পাখি জানালার কাছে বসেছিল।',
    ),
  ],
  'daily-031': [
    VerbExample(
      'Make your bed every morning.',
      'প্রতি সকালে তোমার বিছানা গুছিয়ে নাও।',
    ),
    VerbExample('The bed is soft and warm.', 'বিছানাটি নরম ও উষ্ণ।'),
    VerbExample(
      'He lay on the bed to rest.',
      'সে বিশ্রামের জন্য বিছানায় শুয়ে পড়ল।',
    ),
    VerbExample('We bought a new bed.', 'আমরা একটি নতুন বিছানা কিনেছি।'),
  ],
  'daily-032': [
    VerbExample('This chair is broken.', 'এই চেয়ারটি ভাঙা।'),
    VerbExample(
      'Bring a chair for grandmother.',
      'দাদির জন্য একটি চেয়ার আনো।',
    ),
    VerbExample(
      'The chair stands near the desk.',
      'চেয়ারটি ডেস্কের কাছে আছে।',
    ),
    VerbExample('Do not stand on the chair.', 'চেয়ারের ওপর দাঁড়িও না।'),
  ],
  'daily-033': [
    VerbExample('Put the plates on the table.', 'প্লেটগুলো টেবিলের ওপর রাখো।'),
    VerbExample('We eat at this table.', 'আমরা এই টেবিলে খাই।'),
    VerbExample('The table is made of wood.', 'টেবিলটি কাঠের তৈরি।'),
    VerbExample(
      'Clean the table after lunch.',
      'দুপুরের খাবারের পর টেবিলটি পরিষ্কার করো।',
    ),
  ],
  'daily-034': [
    VerbExample('These clothes are dry now.', 'এই কাপড়গুলো এখন শুকনো।'),
    VerbExample(
      'She bought new clothes for Eid.',
      'সে ঈদের জন্য নতুন কাপড় কিনেছে।',
    ),
    VerbExample('Fold your clothes neatly.', 'তোমার কাপড় গুছিয়ে ভাঁজ করো।'),
    VerbExample('Wet clothes smell bad.', 'ভেজা কাপড়ে খারাপ গন্ধ হয়।'),
  ],
  'daily-035': [
    VerbExample(
      'Clean your shoes before school.',
      'স্কুলের আগে তোমার জুতা পরিষ্কার করো।',
    ),
    VerbExample(
      'These shoes hurt my feet.',
      'এই জুতাগুলোতে আমার পা ব্যথা করে।',
    ),
    VerbExample('He left his shoes outside.', 'সে তার জুতা বাইরে রেখেছে।'),
    VerbExample('I need new shoes for Eid.', 'ঈদের জন্য আমার নতুন জুতা দরকার।'),
  ],
  'daily-036': [
    VerbExample('Put your books in the bag.', 'তোমার বইগুলো ব্যাগে রাখো।'),
    VerbExample(
      'This bag costs five hundred taka.',
      'এই ব্যাগটির দাম পাঁচশ টাকা।',
    ),
    VerbExample('She carries a red bag.', 'সে একটি লাল ব্যাগ বহন করে।'),
    VerbExample('My bag is on the chair.', 'আমার ব্যাগ চেয়ারের ওপর আছে।'),
  ],
  'daily-037': [
    VerbExample('Give the key to mother.', 'চাবিটি মাকে দাও।'),
    VerbExample(
      'This key opens the front door.',
      'এই চাবি দিয়ে সামনের দরজা খোলে।',
    ),
    VerbExample('Keep the key in your pocket.', 'চাবিটি তোমার পকেটে রাখো।'),
    VerbExample('We made a spare key.', 'আমরা একটি অতিরিক্ত চাবি বানিয়েছি।'),
  ],
  'daily-038': [
    VerbExample('The wall clock is slow.', 'দেয়াল ঘড়িটি ধীরে চলছে।'),
    VerbExample('Look at the clock, please.', 'দয়া করে ঘড়ির দিকে তাকাও।'),
    VerbExample('Our clock rings at six.', 'আমাদের ঘড়ি ছয়টায় বাজে।'),
    VerbExample('He bought a round clock.', 'সে একটি গোল ঘড়ি কিনেছে।'),
  ],
  'daily-057': [
    VerbExample('My umbrella is black.', 'আমার ছাতা কালো।'),
    VerbExample(
      'She forgot her umbrella at school.',
      'সে তার ছাতা স্কুলে ভুলে গেছে।',
    ),
    VerbExample(
      'Share your umbrella with me.',
      'তোমার ছাতা আমার সঙ্গে ভাগ করো।',
    ),
    VerbExample('The umbrella broke in the wind.', 'বাতাসে ছাতাটি ভেঙে গেছে।'),
  ],
  'daily-058': [
    VerbExample(
      'The doctor gave me an appointment.',
      'ডাক্তার আমাকে একটি সাক্ষাতের সময় দিয়েছেন।',
    ),
    VerbExample(
      'Please cancel my appointment today.',
      'দয়া করে আজ আমার সাক্ষাৎ বাতিল করুন।',
    ),
    VerbExample('Her appointment is at three.', 'তার সাক্ষাতের সময় তিনটায়।'),
    VerbExample(
      'Do not miss your appointment.',
      'তোমার সাক্ষাতের সময় মিস করো না।',
    ),
  ],
  'daily-059': [
    VerbExample(
      'Our neighbour helped us yesterday.',
      'আমাদের প্রতিবেশী গতকাল আমাদের সাহায্য করেছেন।',
    ),
    VerbExample(
      'Be polite to your neighbour.',
      'তোমার প্রতিবেশীর সঙ্গে ভদ্র ব্যবহার করো।',
    ),
    VerbExample(
      'The neighbour has a small shop.',
      'প্রতিবেশীর একটি ছোট দোকান আছে।',
    ),
    VerbExample(
      'We invited our neighbour for tea.',
      'আমরা আমাদের প্রতিবেশীকে চায়ের জন্য আমন্ত্রণ জানিয়েছি।',
    ),
  ],
  'daily-060': [
    VerbExample('Mother did the laundry today.', 'মা আজ কাপড় ধুয়েছেন।'),
    VerbExample(
      'The laundry is drying outside.',
      'ধোয়া কাপড় বাইরে শুকাচ্ছে।',
    ),
    VerbExample(
      'I help with laundry on Friday.',
      'শুক্রবার আমি কাপড় ধোয়ায় সাহায্য করি।',
    ),
    VerbExample('Put the laundry in a basket.', 'ধোয়ার কাপড় ঝুড়িতে রাখো।'),
  ],
  'daily-061': [
    VerbExample(
      'We need grocery for the week.',
      'সপ্তাহের জন্য আমাদের মুদি সামগ্রী দরকার।',
    ),
    VerbExample(
      'Father bought grocery from the shop.',
      'বাবা দোকান থেকে মুদি সামগ্রী কিনেছেন।',
    ),
    VerbExample(
      'Grocery prices rose this month.',
      'এই মাসে মুদি সামগ্রীর দাম বেড়েছে।',
    ),
    VerbExample(
      'Make a grocery list first.',
      'প্রথমে মুদি সামগ্রীর একটি তালিকা বানাও।',
    ),
  ],
  'daily-062': [
    VerbExample('The blanket kept me warm.', 'কম্বলটি আমাকে উষ্ণ রেখেছে।'),
    VerbExample(
      'Fold the blanket in the morning.',
      'সকালে কম্বলটি ভাঁজ করে রাখো।',
    ),
    VerbExample('She bought a soft blanket.', 'সে একটি নরম কম্বল কিনেছে।'),
    VerbExample(
      'We share a blanket in winter.',
      'শীতে আমরা একটি কম্বল ভাগ করে ব্যবহার করি।',
    ),
  ],
  'daily-063': [
    VerbExample('The mirror is on the wall.', 'আয়নাটি দেয়ালে আছে।'),
    VerbExample(
      'She combed her hair before the mirror.',
      'সে আয়নার সামনে চুল আঁচড়াল।',
    ),
    VerbExample(
      'Clean the mirror with a cloth.',
      'কাপড় দিয়ে আয়নাটি পরিষ্কার করো।',
    ),
    VerbExample(
      'This mirror shows my face clearly.',
      'এই আয়নায় আমার মুখ পরিষ্কার দেখা যায়।',
    ),
  ],
  'daily-064': [
    VerbExample(
      'Hang the towel outside to dry.',
      'তোয়ালেটি শুকাতে বাইরে ঝুলিয়ে দাও।',
    ),
    VerbExample(
      'Use a clean towel after bathing.',
      'গোসলের পর পরিষ্কার তোয়ালে ব্যবহার করো।',
    ),
    VerbExample('His towel is blue.', 'তার তোয়ালে নীল।'),
    VerbExample(
      'I forgot my towel at home.',
      'আমি আমার তোয়ালে বাড়িতে ভুলে গেছি।',
    ),
  ],
  'daily-065': [
    VerbExample('This soap smells like lemon.', 'এই সাবানের গন্ধ লেবুর মতো।'),
    VerbExample(
      'We need more soap at home.',
      'বাড়িতে আমাদের আরও সাবান দরকার।',
    ),
    VerbExample(
      'Soap removes dirt from clothes.',
      'সাবান কাপড় থেকে ময়লা দূর করে।',
    ),
    VerbExample('Buy a bar of soap.', 'একটি সাবান কেনো।'),
  ],
  'food-001': [
    VerbExample(
      'Mother cooked rice for lunch.',
      'মা দুপুরের খাবারের জন্য ভাত রান্না করেছেন।',
    ),
    VerbExample('This rice is soft and hot.', 'এই ভাত নরম ও গরম।'),
    VerbExample(
      'Farmers grow rice in our village.',
      'আমাদের গ্রামে কৃষকরা ধান চাষ করেন।',
    ),
    VerbExample('Wash the rice before cooking.', 'রান্নার আগে চাল ধুয়ে নাও।'),
  ],
  'food-002': [
    VerbExample('We eat bread with tea.', 'আমরা চায়ের সঙ্গে রুটি খাই।'),
    VerbExample('The bread is still warm.', 'রুটিটি এখনো গরম আছে।'),
    VerbExample('She made bread at home.', 'সে বাড়িতে রুটি তৈরি করেছে।'),
    VerbExample('Buy two loaves of bread.', 'দুটি রুটি কেনো।'),
  ],
  'food-003': [
    VerbExample('The hen laid an egg.', 'মুরগিটি একটি ডিম পেড়েছে।'),
    VerbExample('I like a fried egg.', 'আমি ভাজা ডিম পছন্দ করি।'),
    VerbExample('Eggs are cheap in the market.', 'বাজারে ডিম সস্তা।'),
    VerbExample('Put the egg in the fridge.', 'ডিমটি ফ্রিজে রাখো।'),
  ],
  'food-004': [
    VerbExample('The cow gives us milk.', 'গরু আমাদের দুধ দেয়।'),
    VerbExample(
      'Warm milk helps me sleep.',
      'গরম দুধ আমাকে ঘুমাতে সাহায্য করে।',
    ),
    VerbExample('There is no milk in the fridge.', 'ফ্রিজে দুধ নেই।'),
    VerbExample('Add milk to your tea.', 'তোমার চায়ে দুধ দাও।'),
  ],
  'food-005': [
    VerbExample('Would you like some tea?', 'তুমি কি কিছু চা খেতে চাও?'),
    VerbExample(
      'Father drinks tea after dinner.',
      'বাবা রাতের খাবারের পর চা পান করেন।',
    ),
    VerbExample('This tea has no sugar.', 'এই চায়ে চিনি নেই।'),
    VerbExample('Make tea for the guests.', 'অতিথিদের জন্য চা বানাও।'),
  ],
  'food-006': [
    VerbExample('I rarely drink coffee.', 'আমি খুব কম কফি পান করি।'),
    VerbExample('This coffee is too strong.', 'এই কফি খুব কড়া।'),
    VerbExample(
      'She ordered coffee at the cafe.',
      'সে ক্যাফেতে কফি অর্ডার করেছে।',
    ),
    VerbExample(
      'Coffee keeps him awake at night.',
      'কফি তাকে রাতে জাগিয়ে রাখে।',
    ),
  ],
  'food-007': [
    VerbExample('There is water in the bottle.', 'বোতলে পানি আছে।'),
    VerbExample(
      'Plants need water to grow.',
      'গাছের বেড়ে ওঠার জন্য পানি দরকার।',
    ),
    VerbExample('The river water is muddy.', 'নদীর পানি ঘোলা।'),
    VerbExample(
      'Please give me a glass of water.',
      'দয়া করে আমাকে এক গ্লাস পানি দাও।',
    ),
  ],
  'food-008': [
    VerbExample('This fruit is ripe and sweet.', 'এই ফলটি পাকা ও মিষ্টি।'),
    VerbExample(
      'We bought fruit for grandmother.',
      'আমরা দাদির জন্য ফল কিনেছি।',
    ),
    VerbExample('Mango is my favourite fruit.', 'আম আমার প্রিয় ফল।'),
    VerbExample('Wash fruit before eating it.', 'ফল খাওয়ার আগে ধুয়ে নাও।'),
  ],
  'food-009': [
    VerbExample('She gave me a red apple.', 'সে আমাকে একটি লাল আপেল দিয়েছে।'),
    VerbExample('This apple tastes sour.', 'এই আপেলটি টক লাগছে।'),
    VerbExample('Apples grow in cold places.', 'আপেল ঠান্ডা জায়গায় জন্মে।'),
    VerbExample('Cut the apple into pieces.', 'আপেলটি টুকরো করে কাটো।'),
  ],
  'food-010': [
    VerbExample('Monkeys love bananas.', 'বানর কলা ভালোবাসে।'),
    VerbExample('This banana is still green.', 'এই কলাটি এখনো কাঁচা।'),
    VerbExample('We bought a bunch of bananas.', 'আমরা এক ছড়া কলা কিনেছি।'),
    VerbExample(
      'Banana trees grow near our house.',
      'আমাদের বাড়ির কাছে কলা গাছ জন্মে।',
    ),
  ],
  'food-011': [
    VerbExample('Rajshahi mangoes are famous.', 'রাজশাহীর আম বিখ্যাত।'),
    VerbExample(
      'We ate mango after lunch.',
      'আমরা দুপুরের খাবারের পর আম খেয়েছি।',
    ),
    VerbExample('This mango is not ripe yet.', 'এই আমটি এখনো পাকেনি।'),
    VerbExample(
      'She made mango juice for us.',
      'সে আমাদের জন্য আমের জুস বানিয়েছে।',
    ),
  ],
  'food-012': [
    VerbExample('Peel the orange carefully.', 'সাবধানে কমলাটির খোসা ছাড়াও।'),
    VerbExample('This orange is full of juice.', 'এই কমলাটি রসে ভরা।'),
    VerbExample('We bought oranges in winter.', 'আমরা শীতে কমলা কিনেছি।'),
    VerbExample(
      'An orange gives us vitamin C.',
      'কমলা আমাদের ভিটামিন সি দেয়।',
    ),
  ],
  'food-013': [
    VerbExample('Eat green vegetables every day.', 'প্রতিদিন সবুজ সবজি খাও।'),
    VerbExample('This vegetable grows in winter.', 'এই সবজি শীতে জন্মে।'),
    VerbExample(
      'Mother bought vegetables from the market.',
      'মা বাজার থেকে সবজি কিনেছেন।',
    ),
    VerbExample(
      'Wash every vegetable before cooking.',
      'রান্নার আগে প্রতিটি সবজি ধুয়ে নাও।',
    ),
  ],
  'food-014': [
    VerbExample(
      'We fry potatoes for breakfast.',
      'আমরা নাস্তার জন্য আলু ভাজি করি।',
    ),
    VerbExample('This potato is very big.', 'এই আলুটি খুব বড়।'),
    VerbExample(
      'Farmers harvest potatoes in winter.',
      'কৃষকরা শীতে আলু তোলেন।',
    ),
    VerbExample(
      'Peel the potato before boiling.',
      'সেদ্ধ করার আগে আলুর খোসা ছাড়াও।',
    ),
  ],
  'food-015': [
    VerbExample('Onions make my eyes water.', 'পেঁয়াজে আমার চোখে পানি আসে।'),
    VerbExample(
      'We need onions for the curry.',
      'তরকারির জন্য আমাদের পেঁয়াজ দরকার।',
    ),
    VerbExample('This onion is rotten.', 'এই পেঁয়াজটি পচা।'),
    VerbExample('Slice the onion thinly.', 'পেঁয়াজটি পাতলা করে কাটো।'),
  ],
  'food-016': [
    VerbExample(
      'Crush the garlic before cooking.',
      'রান্নার আগে রসুন থেঁতো করো।',
    ),
    VerbExample('Garlic has a strong smell.', 'রসুনের গন্ধ তীব্র।'),
    VerbExample('We grow garlic in our garden.', 'আমরা বাগানে রসুন চাষ করি।'),
    VerbExample('Add garlic to the dal.', 'ডালে রসুন দাও।'),
  ],
  'food-017': [
    VerbExample('Ginger grows under the ground.', 'আদা মাটির নিচে জন্মে।'),
    VerbExample('Put ginger in the tea.', 'চায়ে আদা দাও।'),
    VerbExample('This ginger is fresh.', 'এই আদা তাজা।'),
    VerbExample(
      'Ginger helps digestion after meals.',
      'আদা খাবারের পর হজমে সাহায্য করে।',
    ),
  ],
  'food-018': [
    VerbExample('Do not eat too much chili.', 'বেশি মরিচ খেয়ো না।'),
    VerbExample('Green chilies are in the basket.', 'ঝুড়িতে কাঁচা মরিচ আছে।'),
    VerbExample('She put chili in the salad.', 'সে সালাদে মরিচ দিয়েছে।'),
    VerbExample(
      'This chili plant has many fruits.',
      'এই মরিচ গাছে অনেক মরিচ ধরেছে।',
    ),
  ],
  'food-019': [
    VerbExample('There is little salt left.', 'অল্প লবণ বাকি আছে।'),
    VerbExample(
      'Salt comes from sea water.',
      'সমুদ্রের পানি থেকে লবণ পাওয়া যায়।',
    ),
    VerbExample(
      'Taste the soup for salt.',
      'লবণ ঠিক আছে কিনা স্যুপটি চেখে দেখো।',
    ),
    VerbExample('Do not add extra salt.', 'অতিরিক্ত লবণ দিয়ো না।'),
  ],
  'food-020': [
    VerbExample('Ants like sugar very much.', 'পিঁপড়া চিনি খুব পছন্দ করে।'),
    VerbExample(
      'Put sugar in my tea, please.',
      'দয়া করে আমার চায়ে চিনি দাও।',
    ),
    VerbExample(
      'We bought sugar from the shop.',
      'আমরা দোকান থেকে চিনি কিনেছি।',
    ),
    VerbExample('Sugar makes sweets tasty.', 'চিনি মিষ্টিকে সুস্বাদু করে।'),
  ],
  'food-021': [
    VerbExample(
      'Mustard oil is common in Bangladesh.',
      'বাংলাদেশে সরিষার তেল সাধারণ।',
    ),
    VerbExample('The oil is hot in the pan.', 'কড়াইয়ে তেল গরম হয়েছে।'),
    VerbExample(
      'We need oil for frying fish.',
      'মাছ ভাজার জন্য আমাদের তেল দরকার।',
    ),
    VerbExample('Do not spill oil on the floor.', 'মেঝেতে তেল ফেলো না।'),
  ],
  'food-022': [
    VerbExample('We caught fish in the pond.', 'আমরা পুকুরে মাছ ধরেছি।'),
    VerbExample('Hilsa is a famous fish.', 'ইলিশ একটি বিখ্যাত মাছ।'),
    VerbExample('The fish is swimming fast.', 'মাছটি দ্রুত সাঁতার কাটছে।'),
    VerbExample(
      'Mother fried fish for dinner.',
      'মা রাতের খাবারের জন্য মাছ ভেজেছেন।',
    ),
  ],
  'food-023': [
    VerbExample('The chicken lays eggs daily.', 'মুরগিটি প্রতিদিন ডিম পাড়ে।'),
    VerbExample(
      'We bought a chicken from the market.',
      'আমরা বাজার থেকে একটি মুরগি কিনেছি।',
    ),
    VerbExample(
      'Chicken curry goes well with rice.',
      'মুরগির তরকারি ভাতের সঙ্গে ভালো লাগে।',
    ),
    VerbExample(
      'The chicken ran around the yard.',
      'মুরগিটি উঠানে দৌড়াচ্ছিল।',
    ),
  ],
  'food-024': [
    VerbExample('We eat meat on Eid.', 'আমরা ঈদে মাংস খাই।'),
    VerbExample('This meat is fresh today.', 'আজ এই মাংস তাজা।'),
    VerbExample('Cook the meat slowly.', 'মাংস ধীরে ধীরে রান্না করো।'),
    VerbExample(
      'He bought meat for the family.',
      'সে পরিবারের জন্য মাংস কিনেছে।',
    ),
  ],
  'food-025': [
    VerbExample('Beef is expensive now.', 'এখন গরুর মাংসের দাম বেশি।'),
    VerbExample(
      'We cooked beef with potatoes.',
      'আমরা আলু দিয়ে গরুর মাংস রান্না করেছি।',
    ),
    VerbExample('He does not eat beef.', 'সে গরুর মাংস খায় না।'),
    VerbExample(
      'Buy fresh beef from the market.',
      'বাজার থেকে তাজা গরুর মাংস কেনো।',
    ),
  ],
  'food-026': [
    VerbExample('We eat lentils with rice.', 'আমরা ভাতের সঙ্গে ডাল খাই।'),
    VerbExample(
      'Wash the lentils before boiling.',
      'সেদ্ধ করার আগে ডাল ধুয়ে নাও।',
    ),
    VerbExample('Lentils give us protein.', 'ডাল আমাদের প্রোটিন দেয়।'),
    VerbExample('Mother cooked lentils today.', 'মা আজ ডাল রান্না করেছেন।'),
  ],
  'food-027': [
    VerbExample(
      'I made chicken soup yesterday.',
      'আমি গতকাল মুরগির স্যুপ বানিয়েছি।',
    ),
    VerbExample('This soup needs more salt.', 'এই স্যুপে আরও লবণ দরকার।'),
    VerbExample('Drink soup when you are sick.', 'অসুস্থ হলে স্যুপ পান করো।'),
    VerbExample('The soup is too hot.', 'স্যুপটি খুব গরম।'),
  ],
  'food-028': [
    VerbExample('Add cucumber to the salad.', 'সালাদে শসা দাও।'),
    VerbExample(
      'We ate salad with lunch.',
      'আমরা দুপুরের খাবারের সঙ্গে সালাদ খেয়েছি।',
    ),
    VerbExample(
      'This salad has tomato and onion.',
      'এই সালাদে টমেটো ও পেঁয়াজ আছে।',
    ),
    VerbExample('Make salad before dinner.', 'রাতের খাবারের আগে সালাদ বানাও।'),
  ],
  'food-029': [
    VerbExample(
      'We have breakfast at seven.',
      'আমরা সাতটায় সকালের নাস্তা করি।',
    ),
    VerbExample(
      'She skipped breakfast today.',
      'সে আজ সকালের নাস্তা বাদ দিয়েছে।',
    ),
    VerbExample(
      'Bread and egg make a good breakfast.',
      'রুটি ও ডিম ভালো সকালের নাস্তা হয়।',
    ),
    VerbExample(
      'Mother prepared breakfast for everyone.',
      'মা সবার জন্য সকালের নাস্তা তৈরি করেছেন।',
    ),
  ],
  'food-030': [
    VerbExample('Lunch break is at one.', 'দুপুরের খাবারের বিরতি একটায়।'),
    VerbExample('We had rice for lunch.', 'আমরা দুপুরের খাবারে ভাত খেয়েছি।'),
    VerbExample(
      'Pack your lunch for school.',
      'স্কুলের জন্য তোমার দুপুরের খাবার গুছিয়ে নাও।',
    ),
    VerbExample(
      'He came home for lunch.',
      'সে দুপুরের খাবারের জন্য বাড়ি এসেছে।',
    ),
  ],
  'food-031': [
    VerbExample(
      'We invite guests for dinner.',
      'আমরা অতিথিদের রাতের খাবারের জন্য আমন্ত্রণ জানাই।',
    ),
    VerbExample(
      'Dinner starts after Maghrib prayer.',
      'মাগরিবের নামাজের পর রাতের খাবার শুরু হয়।',
    ),
    VerbExample(
      'She cooked dinner early today.',
      'সে আজ তাড়াতাড়ি রাতের খাবার রান্না করেছে।',
    ),
    VerbExample(
      'Do not eat too much at dinner.',
      'রাতের খাবারে বেশি খেয়ো না।',
    ),
  ],
  'food-032': [
    VerbExample(
      'I had a snack after school.',
      'স্কুলের পর আমি হালকা নাস্তা খেয়েছি।',
    ),
    VerbExample(
      'Fruit is a healthy snack.',
      'ফল একটি স্বাস্থ্যকর হালকা নাস্তা।',
    ),
    VerbExample(
      'Mother packed a snack for me.',
      'মা আমার জন্য হালকা নাস্তা গুছিয়ে দিয়েছেন।',
    ),
    VerbExample(
      'Do not eat a snack before lunch.',
      'দুপুরের খাবারের আগে হালকা নাস্তা খেয়ো না।',
    ),
  ],
  'food-033': [
    VerbExample('We cut the cake together.', 'আমরা একসঙ্গে কেকটি কেটেছি।'),
    VerbExample(
      'This cake tastes like vanilla.',
      'এই কেকের স্বাদ ভ্যানিলার মতো।',
    ),
    VerbExample(
      'She ordered a cake for Eid.',
      'সে ঈদের জন্য একটি কেক অর্ডার করেছে।',
    ),
    VerbExample('The cake is in the fridge.', 'কেকটি ফ্রিজে আছে।'),
  ],
  'food-034': [
    VerbExample(
      'Children like sweet biscuits.',
      'শিশুরা মিষ্টি বিস্কুট পছন্দ করে।',
    ),
    VerbExample(
      'Give me two biscuits, please.',
      'দয়া করে আমাকে দুটি বিস্কুট দাও।',
    ),
    VerbExample('This biscuit is very crunchy.', 'এই বিস্কুটটি খুব মুচমুচে।'),
    VerbExample(
      'We bought biscuits for guests.',
      'আমরা অতিথিদের জন্য বিস্কুট কিনেছি।',
    ),
  ],
  'food-035': [
    VerbExample(
      'We put cheese in the sandwich.',
      'আমরা স্যান্ডউইচে পনির দিয়েছি।',
    ),
    VerbExample('This cheese tastes salty.', 'এই পনিরের স্বাদ লবণাক্ত।'),
    VerbExample('Cheese is made from milk.', 'দুধ থেকে পনির তৈরি হয়।'),
    VerbExample(
      'She bought cheese from the supermarket.',
      'সে সুপারমার্কেট থেকে পনির কিনেছে।',
    ),
  ],
  'food-036': [
    VerbExample(
      'Butter melts in hot weather.',
      'গরম আবহাওয়ায় মাখন গলে যায়।',
    ),
    VerbExample('We make butter from cream.', 'আমরা ক্রিম থেকে মাখন তৈরি করি।'),
    VerbExample('Put butter on the bread.', 'রুটির ওপর মাখন দাও।'),
    VerbExample('This butter is fresh.', 'এই মাখন তাজা।'),
  ],
  'food-037': [
    VerbExample('Bees make honey in hives.', 'মৌমাছি চাকে মধু তৈরি করে।'),
    VerbExample(
      'I take honey with warm water.',
      'আমি গরম পানির সঙ্গে মধু খাই।',
    ),
    VerbExample(
      'This honey came from Sundarbans.',
      'এই মধু সুন্দরবন থেকে এসেছে।',
    ),
    VerbExample('Do not give honey to babies.', 'শিশুদের মধু দিয়ো না।'),
  ],
  'food-038': [
    VerbExample(
      'We drank mango juice yesterday.',
      'আমরা গতকাল আমের জুস পান করেছি।',
    ),
    VerbExample('This juice is too sweet.', 'এই জুস খুব মিষ্টি।'),
    VerbExample('Make juice from fresh oranges.', 'তাজা কমলা দিয়ে জুস বানাও।'),
    VerbExample(
      'She sells juice near the school.',
      'সে স্কুলের কাছে জুস বিক্রি করে।',
    ),
  ],
  'food-039': [
    VerbExample(
      'Squeeze a lemon into the water.',
      'পানিতে একটি লেবু চিপে দাও।',
    ),
    VerbExample('This lemon is very sour.', 'এই লেবু খুব টক।'),
    VerbExample(
      'Lemon trees grow in our garden.',
      'আমাদের বাগানে লেবু গাছ জন্মে।',
    ),
    VerbExample(
      'We bought lemons for iftar.',
      'আমরা ইফতারের জন্য লেবু কিনেছি।',
    ),
  ],
  'food-040': [
    VerbExample('Tomatoes are cheap in winter.', 'শীতে টমেটো সস্তা।'),
    VerbExample('Add tomato to the curry.', 'তরকারিতে টমেটো দাও।'),
    VerbExample('This tomato is still green.', 'এই টমেটো এখনো কাঁচা।'),
    VerbExample('She grows tomatoes on the roof.', 'সে ছাদে টমেটো চাষ করে।'),
  ],
  'food-041': [
    VerbExample(
      'Cucumber keeps us cool in summer.',
      'শসা গ্রীষ্মে আমাদের ঠান্ডা রাখে।',
    ),
    VerbExample('Slice the cucumber for salad.', 'সালাদের জন্য শসা কাটো।'),
    VerbExample('This cucumber is long and fresh.', 'এই শসাটি লম্বা ও তাজা।'),
    VerbExample(
      'We bought cucumbers from the market.',
      'আমরা বাজার থেকে শসা কিনেছি।',
    ),
  ],
  'food-042': [
    VerbExample('Rabbits eat carrots happily.', 'খরগোশ আনন্দে গাজর খায়।'),
    VerbExample('Carrots grow under the soil.', 'গাজর মাটির নিচে জন্মে।'),
    VerbExample('She put carrot in the soup.', 'সে স্যুপে গাজর দিয়েছে।'),
    VerbExample('This carrot is sweet.', 'এই গাজর মিষ্টি।'),
  ],
  'food-043': [
    VerbExample(
      'We cook spinach with garlic.',
      'আমরা রসুন দিয়ে পালং শাক রান্না করি।',
    ),
    VerbExample('Spinach is a green vegetable.', 'পালং শাক একটি সবুজ সবজি।'),
    VerbExample(
      'Wash spinach well before cooking.',
      'রান্নার আগে পালং শাক ভালো করে ধোও।',
    ),
    VerbExample('Mother bought spinach today.', 'মা আজ পালং শাক কিনেছেন।'),
  ],
  'food-057': [
    VerbExample(
      'Bangladeshi food uses many spices.',
      'বাংলাদেশি খাবারে অনেক মসলা ব্যবহার হয়।',
    ),
    VerbExample(
      'Add spice slowly to the curry.',
      'তরকারিতে ধীরে ধীরে মসলা দাও।',
    ),
    VerbExample('This spice is ground turmeric.', 'এই মসলা গুঁড়ো হলুদ।'),
    VerbExample('Keep spices in closed jars.', 'মসলা বন্ধ বয়ামে রাখো।'),
  ],
  'travel-001': [
    VerbExample(
      'Our journey to Sylhet was pleasant.',
      'সিলেটে আমাদের যাত্রা আনন্দদায়ক ছিল।',
    ),
    VerbExample(
      'We started the journey early.',
      'আমরা তাড়াতাড়ি যাত্রা শুরু করেছি।',
    ),
    VerbExample(
      'A long journey makes me tired.',
      'দীর্ঘ যাত্রা আমাকে ক্লান্ত করে।',
    ),
    VerbExample(
      'Prepare food for the journey.',
      'যাত্রার জন্য খাবার প্রস্তুত করো।',
    ),
  ],
  'travel-002': [
    VerbExample('Show your ticket at the gate.', 'গেটে তোমার টিকিট দেখাও।'),
    VerbExample(
      'Train tickets sell quickly before Eid.',
      'ঈদের আগে ট্রেনের টিকিট দ্রুত বিক্রি হয়।',
    ),
    VerbExample(
      'I lost my bus ticket.',
      'আমি আমার বাসের টিকিট হারিয়ে ফেলেছি।',
    ),
    VerbExample('Book your ticket online.', 'অনলাইনে তোমার টিকিট বুক করো।'),
  ],
  'travel-003': [
    VerbExample(
      'My passport expires next year.',
      'আমার পাসপোর্টের মেয়াদ আগামী বছর শেষ হবে।',
    ),
    VerbExample(
      'You need a passport to travel abroad.',
      'বিদেশ ভ্রমণের জন্য তোমার পাসপোর্ট দরকার।',
    ),
    VerbExample(
      'She applied for a new passport.',
      'সে নতুন পাসপোর্টের জন্য আবেদন করেছে।',
    ),
    VerbExample(
      'Check your passport before the flight.',
      'ফ্লাইটের আগে তোমার পাসপোর্ট পরীক্ষা করো।',
    ),
  ],
  'travel-004': [
    VerbExample('Put your luggage in the car.', 'তোমার মালপত্র গাড়িতে রাখো।'),
    VerbExample(
      'We waited for our luggage at the airport.',
      'আমরা বিমানবন্দরে আমাদের মালপত্রের জন্য অপেক্ষা করেছি।',
    ),
    VerbExample('Her luggage has two bags.', 'তার মালপত্রে দুটি ব্যাগ আছে।'),
    VerbExample(
      'Do not leave luggage unattended.',
      'মালপত্র অযত্নে রেখে যেয়ো না।',
    ),
  ],
  'travel-005': [
    VerbExample('This suitcase has wheels.', 'এই স্যুটকেসে চাকা আছে।'),
    VerbExample(
      'Open your suitcase for checking.',
      'পরীক্ষার জন্য তোমার স্যুটকেস খোলো।',
    ),
    VerbExample(
      'I packed clothes in my suitcase.',
      'আমি আমার স্যুটকেসে কাপড় গুছিয়েছি।',
    ),
    VerbExample('The suitcase is too heavy.', 'স্যুটকেসটি খুব ভারী।'),
  ],
  'travel-006': [
    VerbExample('Dhaka airport is very busy.', 'ঢাকা বিমানবন্দর খুব ব্যস্ত।'),
    VerbExample(
      'We went to the airport by car.',
      'আমরা গাড়িতে বিমানবন্দরে গেছি।',
    ),
    VerbExample(
      'Planes land at the airport daily.',
      'প্রতিদিন বিমানবন্দরে বিমান অবতরণ করে।',
    ),
    VerbExample(
      'Meet me outside the airport.',
      'বিমানবন্দরের বাইরে আমার সঙ্গে দেখা করো।',
    ),
  ],
  'travel-007': [
    VerbExample(
      'The flight to Chattogram is short.',
      'চট্টগ্রামের ফ্লাইট ছোট।',
    ),
    VerbExample(
      'Our flight was delayed by rain.',
      'বৃষ্টির কারণে আমাদের ফ্লাইট দেরি হয়েছে।',
    ),
    VerbExample(
      'Book a flight for Friday.',
      'শুক্রবারের জন্য একটি ফ্লাইট বুক করো।',
    ),
    VerbExample('She slept during the flight.', 'ফ্লাইটের সময় সে ঘুমিয়েছিল।'),
  ],
  'travel-008': [
    VerbExample('We travel by train to Rajshahi.', 'আমরা ট্রেনে রাজশাহী যাই।'),
    VerbExample('The train has ten coaches.', 'ট্রেনটিতে দশটি বগি আছে।'),
    VerbExample(
      'Wait for the train on the platform.',
      'প্ল্যাটফর্মে ট্রেনের জন্য অপেক্ষা করো।',
    ),
    VerbExample(
      'This train stops at many stations.',
      'এই ট্রেন অনেক স্টেশনে থামে।',
    ),
  ],
  'travel-009': [
    VerbExample('Kamalapur station is in Dhaka.', 'কমলাপুর স্টেশন ঢাকায়।'),
    VerbExample(
      'We reached the station late.',
      'আমরা স্টেশনে দেরি করে পৌঁছেছি।',
    ),
    VerbExample(
      'Buy tickets inside the station.',
      'স্টেশনের ভেতরে টিকিট কেনো।',
    ),
    VerbExample(
      'The station has a waiting room.',
      'স্টেশনে একটি অপেক্ষার কক্ষ আছে।',
    ),
  ],
  'travel-010': [
    VerbExample(
      'The train stopped at the platform.',
      'ট্রেনটি প্ল্যাটফর্মে থামল।',
    ),
    VerbExample('Do not run on the platform.', 'প্ল্যাটফর্মে দৌড়িও না।'),
    VerbExample(
      'Our platform is number three.',
      'আমাদের প্ল্যাটফর্ম তিন নম্বর।',
    ),
    VerbExample(
      'People stood on the platform.',
      'লোকজন প্ল্যাটফর্মে দাঁড়িয়েছিল।',
    ),
  ],
  'travel-011': [
    VerbExample(
      'Passengers waited for the bus.',
      'যাত্রীরা বাসের জন্য অপেক্ষা করছিল।',
    ),
    VerbExample('The passenger sat beside me.', 'যাত্রীটি আমার পাশে বসেছিল।'),
    VerbExample(
      'Help old passengers on the train.',
      'ট্রেনে বয়স্ক যাত্রীদের সাহায্য করো।',
    ),
    VerbExample(
      'Every passenger wore a seatbelt.',
      'প্রতিটি যাত্রী সিটবেল্ট পরেছিল।',
    ),
  ],
  'travel-012': [
    VerbExample(
      'Cox\'s Bazar is a popular destination.',
      'কক্সবাজার একটি জনপ্রিয় গন্তব্য।',
    ),
    VerbExample(
      'We reached our destination safely.',
      'আমরা নিরাপদে গন্তব্যে পৌঁছেছি।',
    ),
    VerbExample(
      'Choose a destination for the trip.',
      'ভ্রমণের জন্য একটি গন্তব্য বেছে নাও।',
    ),
    VerbExample(
      'The bus goes to many destinations.',
      'বাসটি অনেক গন্তব্যে যায়।',
    ),
  ],
  'travel-013': [
    VerbExample(
      'We waited for her arrival.',
      'আমরা তার আগমনের জন্য অপেক্ষা করেছি।',
    ),
    VerbExample('The train arrival was delayed.', 'ট্রেনের আগমন দেরি হয়েছিল।'),
    VerbExample(
      'Guests cheered at his arrival.',
      'তার আগমনে অতিথিরা আনন্দ করল।',
    ),
    VerbExample(
      'Check the arrival time online.',
      'অনলাইনে আগমনের সময় দেখে নাও।',
    ),
  ],
  'travel-014': [
    VerbExample('Departure will be delayed today.', 'আজ প্রস্থান দেরি হবে।'),
    VerbExample('We reached before departure.', 'আমরা প্রস্থানের আগে পৌঁছেছি।'),
    VerbExample('The departure gate is open.', 'প্রস্থানের গেট খোলা আছে।'),
    VerbExample(
      'Announce the departure clearly.',
      'প্রস্থানের কথা স্পষ্টভাবে ঘোষণা করুন।',
    ),
  ],
  'travel-015': [
    VerbExample(
      'This hotel has a restaurant.',
      'এই হোটেলে একটি রেস্তোরাঁ আছে।',
    ),
    VerbExample(
      'Book a hotel near the beach.',
      'সমুদ্রসৈকতের কাছে একটি হোটেল বুক করো।',
    ),
    VerbExample('The hotel room was clean.', 'হোটেলের কক্ষটি পরিষ্কার ছিল।'),
    VerbExample(
      'We left the hotel in the morning.',
      'আমরা সকালে হোটেল ছেড়েছি।',
    ),
  ],
  'travel-016': [
    VerbExample(
      'I made a booking for two rooms.',
      'আমি দুটি কক্ষের জন্য বুকিং করেছি।',
    ),
    VerbExample(
      'Cancel the booking if plans change.',
      'পরিকল্পনা বদলালে বুকিং বাতিল করো।',
    ),
    VerbExample('Your booking number is five.', 'তোমার বুকিং নম্বর পাঁচ।'),
    VerbExample(
      'Booking opens tomorrow morning.',
      'আগামীকাল সকালে বুকিং শুরু হবে।',
    ),
  ],
  'travel-017': [
    VerbExample(
      'We need a reservation for dinner.',
      'রাতের খাবারের জন্য আমাদের রিজার্ভেশন দরকার।',
    ),
    VerbExample(
      'The reservation is under my name.',
      'রিজার্ভেশনটি আমার নামে আছে।',
    ),
    VerbExample(
      'Confirm your reservation by phone.',
      'ফোনে তোমার রিজার্ভেশন নিশ্চিত করো।',
    ),
    VerbExample(
      'No reservation is needed today.',
      'আজ কোনো রিজার্ভেশন দরকার নেই।',
    ),
  ],
  'travel-018': [
    VerbExample(
      'We went on a tour of Sylhet.',
      'আমরা সিলেট ভ্রমণে গিয়েছিলাম।',
    ),
    VerbExample('The tour lasted three days.', 'ভ্রমণটি তিন দিন ধরে চলেছিল।'),
    VerbExample(
      'Join our tour next Friday.',
      'আগামী শুক্রবার আমাদের ভ্রমণে যোগ দাও।',
    ),
    VerbExample(
      'This tour includes lunch.',
      'এই ভ্রমণে দুপুরের খাবার অন্তর্ভুক্ত।',
    ),
  ],
  'travel-019': [
    VerbExample(
      'The guide showed us the museum.',
      'গাইড আমাদের জাদুঘর দেখিয়েছেন।',
    ),
    VerbExample(
      'Hire a guide for the trip.',
      'ভ্রমণের জন্য একজন গাইড ভাড়া করো।',
    ),
    VerbExample(
      'Our guide knew the history well.',
      'আমাদের গাইড ইতিহাস ভালো জানতেন।',
    ),
    VerbExample('Follow the guide carefully.', 'সাবধানে গাইডকে অনুসরণ করো।'),
  ],
  'travel-020': [
    VerbExample(
      'This map shows all districts.',
      'এই মানচিত্রে সব জেলা দেখানো আছে।',
    ),
    VerbExample(
      'Draw a map of your village.',
      'তোমার গ্রামের একটি মানচিত্র আঁকো।',
    ),
    VerbExample('I use a map on my phone.', 'আমি ফোনে মানচিত্র ব্যবহার করি।'),
    VerbExample(
      'The map helped us find the road.',
      'মানচিত্রটি আমাদের রাস্তা খুঁজে পেতে সাহায্য করেছে।',
    ),
  ],
  'travel-021': [
    VerbExample('Padma Bridge is very long.', 'পদ্মা সেতু খুব লম্বা।'),
    VerbExample('We crossed the bridge by bus.', 'আমরা বাসে সেতু পার হয়েছি।'),
    VerbExample(
      'The bridge was built last year.',
      'সেতুটি গত বছর তৈরি হয়েছিল।',
    ),
    VerbExample('Do not stop on the bridge.', 'সেতুর ওপর থামো না।'),
  ],
  'travel-022': [
    VerbExample('I was born in a village.', 'আমি একটি গ্রামে জন্মেছি।'),
    VerbExample(
      'Our village has a primary school.',
      'আমাদের গ্রামে একটি প্রাথমিক বিদ্যালয় আছে।',
    ),
    VerbExample(
      'People in the village are friendly.',
      'গ্রামের মানুষ বন্ধুসুলভ।',
    ),
    VerbExample(
      'We visit the village during Eid.',
      'ঈদের সময় আমরা গ্রামে যাই।',
    ),
  ],
  'travel-023': [
    VerbExample('Chattogram is a port city.', 'চট্টগ্রাম একটি বন্দর শহর।'),
    VerbExample('Life in the city is fast.', 'শহরের জীবন দ্রুতগতির।'),
    VerbExample(
      'Many people move to the city for jobs.',
      'অনেক মানুষ চাকরির জন্য শহরে যায়।',
    ),
    VerbExample('This city has many rickshaws.', 'এই শহরে অনেক রিকশা আছে।'),
  ],
  'travel-024': [
    VerbExample(
      'Bandarban has green mountains.',
      'বান্দরবানে সবুজ পাহাড় আছে।',
    ),
    VerbExample('Snow covers the mountain top.', 'পাহাড়ের চূড়া বরফে ঢাকা।'),
    VerbExample(
      'We saw clouds below the mountain.',
      'আমরা পাহাড়ের নিচে মেঘ দেখেছি।',
    ),
    VerbExample(
      'Climbing a mountain needs strength.',
      'পাহাড়ে ওঠার জন্য শক্তি দরকার।',
    ),
  ],
  'travel-025': [
    VerbExample('The Padma is a big river.', 'পদ্মা একটি বড় নদী।'),
    VerbExample('Boats sail on the river.', 'নদীতে নৌকা চলে।'),
    VerbExample('Children swim in the river.', 'শিশুরা নদীতে সাঁতার কাটে।'),
    VerbExample(
      'The river flooded last monsoon.',
      'গত বর্ষায় নদীতে বন্যা হয়েছিল।',
    ),
  ],
  'travel-026': [
    VerbExample(
      'Cox\'s Bazar beach is very long.',
      'কক্সবাজার সমুদ্রসৈকত খুব লম্বা।',
    ),
    VerbExample(
      'We walked on the beach at sunset.',
      'আমরা সূর্যাস্তের সময় সমুদ্রসৈকতে হেঁটেছি।',
    ),
    VerbExample('Sand covers the beach.', 'সমুদ্রসৈকত বালুতে ঢাকা।'),
    VerbExample(
      'Do not swim alone at the beach.',
      'সমুদ্রসৈকতে একা সাঁতার কেটো না।',
    ),
  ],
  'travel-027': [
    VerbExample(
      'We took a boat to the island.',
      'আমরা নৌকায় দ্বীপে গিয়েছিলাম।',
    ),
    VerbExample('The island has coconut trees.', 'দ্বীপটিতে নারকেল গাছ আছে।'),
    VerbExample('People live on that island.', 'ওই দ্বীপে মানুষ বাস করে।'),
    VerbExample('Saint Martin island is small.', 'সেন্ট মার্টিন দ্বীপ ছোট।'),
  ],
  'travel-028': [
    VerbExample(
      'Sundarbans is a mangrove forest.',
      'সুন্দরবন একটি ম্যানগ্রোভ বন।',
    ),
    VerbExample('Tigers live in the forest.', 'বনে বাঘ বাস করে।'),
    VerbExample('Do not cut trees in the forest.', 'বনের গাছ কেটো না।'),
    VerbExample(
      'We walked through the forest carefully.',
      'আমরা সাবধানে বনের মধ্য দিয়ে হেঁটেছি।',
    ),
  ],
  'travel-029': [
    VerbExample('The museum opens at ten.', 'জাদুঘর দশটায় খোলে।'),
    VerbExample('Old coins are in the museum.', 'জাদুঘরে পুরোনো মুদ্রা আছে।'),
    VerbExample(
      'Students visited the museum yesterday.',
      'শিক্ষার্থীরা গতকাল জাদুঘর পরিদর্শন করেছে।',
    ),
    VerbExample(
      'Do not touch things in the museum.',
      'জাদুঘরের জিনিস স্পর্শ করো না।',
    ),
  ],
  'travel-030': [
    VerbExample('This camera is very expensive.', 'এই ক্যামেরা খুব দামি।'),
    VerbExample(
      'Charge the camera battery tonight.',
      'আজ রাতে ক্যামেরার ব্যাটারি চার্জ দাও।',
    ),
    VerbExample(
      'She carries a camera everywhere.',
      'সে সব জায়গায় ক্যামেরা নিয়ে যায়।',
    ),
    VerbExample('The camera lens is dirty.', 'ক্যামেরার লেন্স ময়লা।'),
  ],
  'travel-031': [
    VerbExample(
      'This photo shows our family.',
      'এই ছবিতে আমাদের পরিবার দেখা যাচ্ছে।',
    ),
    VerbExample('I printed the photo yesterday.', 'আমি গতকাল ছবিটি ছাপিয়েছি।'),
    VerbExample('Send me the photo, please.', 'দয়া করে আমাকে ছবিটি পাঠাও।'),
    VerbExample(
      'Old photos bring back memories.',
      'পুরোনো ছবি স্মৃতি ফিরিয়ে আনে।',
    ),
  ],
  'travel-032': [
    VerbExample('What is the price of rice?', 'ভাতের দাম কত?'),
    VerbExample('Prices rise before Eid.', 'ঈদের আগে দাম বাড়ে।'),
    VerbExample('This price is fair.', 'এই দাম ন্যায্য।'),
    VerbExample('Check the price before buying.', 'কেনার আগে দাম দেখে নাও।'),
  ],
  'travel-052': [
    VerbExample('We live near the border.', 'আমরা সীমান্তের কাছে থাকি।'),
    VerbExample('Soldiers guard the border.', 'সৈনিকরা সীমান্ত পাহারা দেয়।'),
    VerbExample(
      'Crossing the border needs documents.',
      'সীমান্ত পার হতে কাগজপত্র লাগে।',
    ),
    VerbExample('The border river is narrow.', 'সীমান্তের নদীটি সরু।'),
  ],
  'education-001': [
    VerbExample(
      'My brother studies at a college.',
      'আমার ভাই একটি কলেজে পড়াশোনা করে।',
    ),
    VerbExample(
      'College starts after HSC admission.',
      'এইচএসসি ভর্তির পর কলেজ শুরু হয়।',
    ),
    VerbExample(
      'Our college has a big library.',
      'আমাদের কলেজে একটি বড় গ্রন্থাগার আছে।',
    ),
    VerbExample('She goes to college by bus.', 'সে বাসে কলেজে যায়।'),
  ],
  'education-002': [
    VerbExample(
      'He wants to study at a university.',
      'সে একটি বিশ্ববিদ্যালয়ে পড়তে চায়।',
    ),
    VerbExample(
      'The university has many departments.',
      'বিশ্ববিদ্যালয়ে অনেক বিভাগ আছে।',
    ),
    VerbExample(
      'University students live in halls.',
      'বিশ্ববিদ্যালয়ের শিক্ষার্থীরা হলে থাকে।',
    ),
    VerbExample(
      'Admission to university is competitive.',
      'বিশ্ববিদ্যালয়ে ভর্তি প্রতিযোগিতামূলক।',
    ),
  ],
  'education-003': [
    VerbExample(
      'Our classroom has forty benches.',
      'আমাদের শ্রেণিকক্ষে চল্লিশটি বেঞ্চ আছে।',
    ),
    VerbExample('Keep the classroom clean.', 'শ্রেণিকক্ষ পরিষ্কার রাখো।'),
    VerbExample(
      'The teacher entered the classroom.',
      'শিক্ষক শ্রেণিকক্ষে ঢুকলেন।',
    ),
    VerbExample(
      'This classroom gets lots of sunlight.',
      'এই শ্রেণিকক্ষে প্রচুর সূর্যের আলো আসে।',
    ),
  ],
  'education-004': [
    VerbExample(
      'We learned a new lesson today.',
      'আমরা আজ একটি নতুন পাঠ শিখেছি।',
    ),
    VerbExample('Revise the lesson at home.', 'বাড়িতে পাঠটি আবার পড়ো।'),
    VerbExample('This lesson is about rivers.', 'এই পাঠ নদী সম্পর্কে।'),
    VerbExample('The lesson ended at noon.', 'পাঠ দুপুরে শেষ হয়েছে।'),
  ],
  'education-005': [
    VerbExample(
      'Math is a difficult subject for me.',
      'গণিত আমার জন্য কঠিন বিষয়।',
    ),
    VerbExample(
      'We study six subjects at school.',
      'আমরা স্কুলে ছয়টি বিষয় পড়ি।',
    ),
    VerbExample(
      'Choose your favourite subject.',
      'তোমার প্রিয় বিষয় বেছে নাও।',
    ),
    VerbExample(
      'Bangla is an important subject.',
      'বাংলা একটি গুরুত্বপূর্ণ বিষয়।',
    ),
  ],
  'education-006': [
    VerbExample('My notebook is full now.', 'আমার খাতা এখন পূর্ণ।'),
    VerbExample(
      'Buy a new notebook tomorrow.',
      'আগামীকাল একটি নতুন খাতা কেনো।',
    ),
    VerbExample(
      'She writes neatly in her notebook.',
      'সে তার খাতায় সুন্দর করে লেখে।',
    ),
    VerbExample(
      'Do not tear pages from the notebook.',
      'খাতা থেকে পৃষ্ঠা ছিঁড়ো না।',
    ),
  ],
  'education-007': [
    VerbExample(
      'Sharpen your pencil, please.',
      'দয়া করে তোমার পেন্সিল ধার দাও।',
    ),
    VerbExample('This pencil is very short.', 'এই পেন্সিলটি খুব ছোট।'),
    VerbExample('Children draw with pencils.', 'শিশুরা পেন্সিল দিয়ে আঁকে।'),
    VerbExample(
      'I lost my pencil yesterday.',
      'আমি গতকাল আমার পেন্সিল হারিয়েছি।',
    ),
  ],
  'education-008': [
    VerbExample(
      'Our school library has many books.',
      'আমাদের স্কুলের গ্রন্থাগারে অনেক বই আছে।',
    ),
    VerbExample(
      'Borrow a book from the library.',
      'গ্রন্থাগার থেকে একটি বই ধার নাও।',
    ),
    VerbExample('Keep quiet in the library.', 'গ্রন্থাগারে চুপ থাকো।'),
    VerbExample('The library closes at five.', 'গ্রন্থাগার পাঁচটায় বন্ধ হয়।'),
  ],
  'education-009': [
    VerbExample(
      'I studied hard for the exam.',
      'আমি পরীক্ষার জন্য কঠোর পড়াশোনা করেছি।',
    ),
    VerbExample('The exam hall was quiet.', 'পরীক্ষার হল শান্ত ছিল।'),
    VerbExample('Do not cheat in the exam.', 'পরীক্ষায় নকল করো না।'),
    VerbExample(
      'Our final exam is in December.',
      'আমাদের চূড়ান্ত পরীক্ষা ডিসেম্বরে।',
    ),
  ],
  'education-010': [
    VerbExample('Check your result online.', 'অনলাইনে তোমার ফলাফল দেখো।'),
    VerbExample(
      'Good results need hard work.',
      'ভালো ফলাফলের জন্য কঠোর পরিশ্রম দরকার।',
    ),
    VerbExample('The result will come tomorrow.', 'ফলাফল আগামীকাল আসবে।'),
    VerbExample(
      'He was sad about his result.',
      'সে তার ফলাফল নিয়ে দুঃখিত ছিল।',
    ),
  ],
  'education-011': [
    VerbExample(
      'She got full marks in English.',
      'সে ইংরেজিতে পূর্ণ নম্বর পেয়েছে।',
    ),
    VerbExample('Every mark is important.', 'প্রতিটি নম্বর গুরুত্বপূর্ণ।'),
    VerbExample('Check your marks carefully.', 'তোমার নম্বর সাবধানে দেখো।'),
    VerbExample(
      'He lost marks for spelling mistakes.',
      'বানান ভুলের জন্য সে নম্বর হারিয়েছে।',
    ),
  ],
  'education-012': [
    VerbExample('This question is very easy.', 'এই প্রশ্নটি খুব সহজ।'),
    VerbExample('Ask a question if needed.', 'দরকার হলে প্রশ্ন করো।'),
    VerbExample(
      'The teacher asked many questions.',
      'শিক্ষক অনেক প্রশ্ন করেছেন।',
    ),
    VerbExample('Read the question twice.', 'প্রশ্নটি দুবার পড়ো।'),
  ],
  'education-013': [
    VerbExample(
      'Write the answer in your notebook.',
      'তোমার খাতায় উত্তর লেখো।',
    ),
    VerbExample('I do not know the answer.', 'আমি উত্তরটি জানি না।'),
    VerbExample(
      'Her answer surprised the teacher.',
      'তার উত্তর শিক্ষককে অবাক করেছে।',
    ),
    VerbExample(
      'Check your answers before submitting.',
      'জমা দেওয়ার আগে তোমার উত্তরগুলো দেখে নাও।',
    ),
  ],
  'education-014': [
    VerbExample(
      'We have a lot of homework today.',
      'আজ আমাদের অনেক বাড়ির কাজ আছে।',
    ),
    VerbExample(
      'Do your homework after school.',
      'স্কুলের পর তোমার বাড়ির কাজ করো।',
    ),
    VerbExample(
      'The teacher checked our homework.',
      'শিক্ষক আমাদের বাড়ির কাজ দেখেছেন।',
    ),
    VerbExample(
      'I forgot my homework at home.',
      'আমি আমার বাড়ির কাজ বাড়িতে ভুলে গেছি।',
    ),
  ],
  'education-015': [
    VerbExample('I am in class seven.', 'আমি সপ্তম শ্রেণিতে পড়ি।'),
    VerbExample(
      'Our class has fifty students.',
      'আমাদের ক্লাসে পঞ্চাশজন শিক্ষার্থী আছে।',
    ),
    VerbExample('Do not talk during class.', 'ক্লাসের সময় কথা বলো না।'),
    VerbExample('English class is my favourite.', 'ইংরেজি ক্লাস আমার প্রিয়।'),
  ],
  'education-016': [
    VerbExample(
      'I joined an English course.',
      'আমি একটি ইংরেজি কোর্সে যোগ দিয়েছি।',
    ),
    VerbExample(
      'This course lasts three months.',
      'এই কোর্স তিন মাস ধরে চলবে।',
    ),
    VerbExample('The course fee is low.', 'কোর্সের ফি কম।'),
    VerbExample(
      'She completed the computer course.',
      'সে কম্পিউটার কোর্স শেষ করেছে।',
    ),
  ],
  'education-017': [
    VerbExample(
      'A degree helps you get a job.',
      'ডিগ্রি তোমাকে চাকরি পেতে সাহায্য করে।',
    ),
    VerbExample(
      'He is studying for a degree.',
      'সে ডিগ্রির জন্য পড়াশোনা করছে।',
    ),
    VerbExample(
      'She got her degree from Dhaka University.',
      'সে ঢাকা বিশ্ববিদ্যালয় থেকে ডিগ্রি পেয়েছে।',
    ),
    VerbExample(
      'The degree ceremony was joyful.',
      'ডিগ্রি প্রদান অনুষ্ঠান আনন্দময় ছিল।',
    ),
  ],
  'education-018': [
    VerbExample(
      'She received a scholarship for good results.',
      'ভালো ফলাফলের জন্য সে বৃত্তি পেয়েছে।',
    ),
    VerbExample(
      'Apply for a scholarship online.',
      'অনলাইনে বৃত্তির জন্য আবেদন করো।',
    ),
    VerbExample(
      'The scholarship covers tuition fees.',
      'বৃত্তিতে টিউশন ফি অন্তর্ভুক্ত।',
    ),
    VerbExample(
      'Many students compete for scholarships.',
      'অনেক শিক্ষার্থী বৃত্তির জন্য প্রতিযোগিতা করে।',
    ),
  ],
  'education-019': [
    VerbExample(
      'Knowledge helps us make good decisions.',
      'জ্ঞান আমাদের ভালো সিদ্ধান্ত নিতে সাহায্য করে।',
    ),
    VerbExample(
      'Share your knowledge with others.',
      'তোমার জ্ঞান অন্যদের সঙ্গে ভাগ করো।',
    ),
    VerbExample('Books are a source of knowledge.', 'বই জ্ঞানের উৎস।'),
    VerbExample(
      'He has deep knowledge of history.',
      'তার ইতিহাস সম্পর্কে গভীর জ্ঞান আছে।',
    ),
  ],
  'education-020': [
    VerbExample('Typing is a useful skill.', 'টাইপ করা একটি উপকারী দক্ষতা।'),
    VerbExample(
      'Learn a new skill every year.',
      'প্রতি বছর একটি নতুন দক্ষতা শেখো।',
    ),
    VerbExample(
      'Her cooking skill is excellent.',
      'তার রান্নার দক্ষতা চমৎকার।',
    ),
    VerbExample(
      'Practice improves every skill.',
      'অনুশীলন প্রতিটি দক্ষতা উন্নত করে।',
    ),
  ],
  'education-021': [
    VerbExample('We speak Bangla at home.', 'আমরা বাড়িতে বাংলা বলি।'),
    VerbExample(
      'English is an international language.',
      'ইংরেজি একটি আন্তর্জাতিক ভাষা।',
    ),
    VerbExample(
      'Learning a language takes practice.',
      'ভাষা শিখতে অনুশীলন লাগে।',
    ),
    VerbExample('How many languages do you know?', 'তুমি কয়টি ভাষা জানো?'),
  ],
  'education-022': [
    VerbExample(
      'This dictionary has Bangla meanings.',
      'এই অভিধানে বাংলা অর্থ আছে।',
    ),
    VerbExample(
      'Look up the word in a dictionary.',
      'অভিধানে শব্দটি খুঁজে দেখো।',
    ),
    VerbExample(
      'I use a dictionary on my phone.',
      'আমি ফোনে অভিধান ব্যবহার করি।',
    ),
    VerbExample(
      'Keep a dictionary on your desk.',
      'তোমার ডেস্কে একটি অভিধান রাখো।',
    ),
  ],
  'education-023': [
    VerbExample(
      'English grammar has many rules.',
      'ইংরেজি ব্যাকরণে অনেক নিয়ম আছে।',
    ),
    VerbExample('Study grammar every day.', 'প্রতিদিন ব্যাকরণ পড়ো।'),
    VerbExample(
      'Good grammar makes writing clear.',
      'ভালো ব্যাকরণ লেখাকে স্পষ্ট করে।',
    ),
    VerbExample(
      'Our teacher teaches grammar well.',
      'আমাদের শিক্ষক ব্যাকরণ ভালো শেখান।',
    ),
  ],
  'education-024': [
    VerbExample(
      'Reading builds your vocabulary.',
      'পড়াশোনা তোমার শব্দভান্ডার বাড়ায়।',
    ),
    VerbExample(
      'Write new vocabulary in a notebook.',
      'খাতায় নতুন শব্দ লেখো।',
    ),
    VerbExample(
      'Her English vocabulary is large.',
      'তার ইংরেজি শব্দভান্ডার বড়।',
    ),
    VerbExample(
      'Learn five vocabulary words daily.',
      'প্রতিদিন পাঁচটি নতুন শব্দ শেখো।',
    ),
  ],
  'education-025': [
    VerbExample(
      'Practice speaking English with friends.',
      'বন্ধুদের সঙ্গে ইংরেজি বলার অনুশীলন করো।',
    ),
    VerbExample(
      'Music practice takes one hour.',
      'সংগীত অনুশীলনে এক ঘণ্টা লাগে।',
    ),
    VerbExample(
      'Regular practice builds confidence.',
      'নিয়মিত অনুশীলন আত্মবিশ্বাস বাড়ায়।',
    ),
    VerbExample(
      'We need practice before the match.',
      'ম্যাচের আগে আমাদের অনুশীলন দরকার।',
    ),
  ],
  'education-026': [
    VerbExample(
      'Every child deserves education.',
      'প্রতিটি শিশুর শিক্ষা পাওয়ার অধিকার আছে।',
    ),
    VerbExample(
      'Primary education is free in Bangladesh.',
      'বাংলাদেশে প্রাথমিক শিক্ষা বিনামূল্যে।',
    ),
    VerbExample(
      'Education opens many doors.',
      'শিক্ষা অনেক সুযোগের দরজা খুলে দেয়।',
    ),
    VerbExample(
      'Parents value education greatly.',
      'বাবা-মা শিক্ষাকে খুব মূল্য দেন।',
    ),
  ],
  'education-048': [
    VerbExample(
      'Write your roll number on the answer sheet.',
      'উত্তরপত্রে তোমার রোল নম্বর লেখো।',
    ),
    VerbExample(
      'The teacher collected every answer sheet.',
      'শিক্ষক প্রতিটি উত্তরপত্র সংগ্রহ করেছেন।',
    ),
    VerbExample('Do not fold the answer sheet.', 'উত্তরপত্র ভাঁজ করো না।'),
    VerbExample(
      'I need an extra answer sheet.',
      'আমার একটি অতিরিক্ত উত্তরপত্র দরকার।',
    ),
  ],
  'education-049': [
    VerbExample(
      'She received her certificate yesterday.',
      'সে গতকাল তার সনদপত্র পেয়েছে।',
    ),
    VerbExample('Keep your certificate safely.', 'তোমার সনদপত্র নিরাপদে রাখো।'),
    VerbExample(
      'This certificate proves my training.',
      'এই সনদপত্র আমার প্রশিক্ষণের প্রমাণ।',
    ),
    VerbExample(
      'Apply with a copy of the certificate.',
      'সনদপত্রের একটি অনুলিপি দিয়ে আবেদন করো।',
    ),
  ],
  'education-050': [
    VerbExample(
      'This chapter is about Bangladesh.',
      'এই অধ্যায় বাংলাদেশ সম্পর্কে।',
    ),
    VerbExample(
      'We finished chapter three yesterday.',
      'আমরা গতকাল তৃতীয় অধ্যায় শেষ করেছি।',
    ),
    VerbExample('Read the next chapter tonight.', 'আজ রাতে পরের অধ্যায় পড়ো।'),
    VerbExample(
      'Each chapter has exercises.',
      'প্রতিটি অধ্যায়ে অনুশীলনী আছে।',
    ),
  ],
  'education-051': [
    VerbExample(
      'Good pronunciation helps others understand you.',
      'ভালো উচ্চারণ অন্যদের তোমাকে বুঝতে সাহায্য করে।',
    ),
    VerbExample(
      'Listen to improve your pronunciation.',
      'উচ্চারণ উন্নত করতে শোনো।',
    ),
    VerbExample('Her pronunciation is very clear.', 'তার উচ্চারণ খুব স্পষ্ট।'),
    VerbExample(
      'Practice pronunciation with audio lessons.',
      'অডিও পাঠ দিয়ে উচ্চারণ অনুশীলন করো।',
    ),
  ],
  'education-052': [
    VerbExample(
      'Scientists do research on rice.',
      'বিজ্ঞানীরা ধান নিয়ে গবেষণা করেন।',
    ),
    VerbExample(
      'Her research helped many farmers.',
      'তার গবেষণা অনেক কৃষককে সাহায্য করেছে।',
    ),
    VerbExample(
      'Research needs patience and time.',
      'গবেষণায় ধৈর্য ও সময় লাগে।',
    ),
    VerbExample('Read research before writing.', 'লেখার আগে গবেষণা পড়ো।'),
  ],
  'technology-001': [
    VerbExample(
      'Our school has a computer lab.',
      'আমাদের স্কুলে একটি কম্পিউটার ল্যাব আছে।',
    ),
    VerbExample(
      'Turn off the computer after use.',
      'ব্যবহারের পর কম্পিউটার বন্ধ করো।',
    ),
    VerbExample(
      'He repairs computers for a living.',
      'সে জীবিকার জন্য কম্পিউটার মেরামত করে।',
    ),
    VerbExample('This computer is very fast.', 'এই কম্পিউটার খুব দ্রুত।'),
  ],
  'technology-002': [
    VerbExample(
      'Update the software regularly.',
      'নিয়মিত সফটওয়্যার আপডেট করো।',
    ),
    VerbExample(
      'This software is free to use.',
      'এই সফটওয়্যার বিনামূল্যে ব্যবহার করা যায়।',
    ),
    VerbExample(
      'We learned new software yesterday.',
      'আমরা গতকাল নতুন সফটওয়্যার শিখেছি।',
    ),
    VerbExample('Software runs on a computer.', 'কম্পিউটারে সফটওয়্যার চলে।'),
  ],
  'technology-003': [
    VerbExample(
      'Computer hardware includes the keyboard.',
      'কম্পিউটার হার্ডওয়্যারের মধ্যে কীবোর্ড অন্তর্ভুক্ত।',
    ),
    VerbExample('This hardware is old now.', 'এই হার্ডওয়্যার এখন পুরোনো।'),
    VerbExample(
      'He bought new hardware for gaming.',
      'সে গেমিংয়ের জন্য নতুন হার্ডওয়্যার কিনেছে।',
    ),
    VerbExample(
      'Hardware problems can slow a computer.',
      'হার্ডওয়্যার সমস্যা কম্পিউটার ধীর করতে পারে।',
    ),
  ],
  'technology-004': [
    VerbExample(
      'We use the internet for study.',
      'আমরা পড়াশোনার জন্য ইন্টারনেট ব্যবহার করি।',
    ),
    VerbExample(
      'The internet stopped during rain.',
      'বৃষ্টির সময় ইন্টারনেট বন্ধ হয়ে গিয়েছিল।',
    ),
    VerbExample(
      'Children should use the internet safely.',
      'শিশুদের নিরাপদে ইন্টারনেট ব্যবহার করা উচিত।',
    ),
    VerbExample(
      'I found this lesson on the internet.',
      'আমি ইন্টারনেটে এই পাঠটি পেয়েছি।',
    ),
  ],
  'technology-005': [
    VerbExample(
      'Our school website shows exam results.',
      'আমাদের স্কুলের ওয়েবসাইটে পরীক্ষার ফলাফল দেখানো হয়।',
    ),
    VerbExample(
      'This website teaches English free.',
      'এই ওয়েবসাইট বিনামূল্যে ইংরেজি শেখায়।',
    ),
    VerbExample(
      'He built a website for his shop.',
      'সে তার দোকানের জন্য একটি ওয়েবসাইট তৈরি করেছে।',
    ),
    VerbExample(
      'Check the website for admission news.',
      'ভর্তির খবরের জন্য ওয়েবসাইট দেখো।',
    ),
  ],
  'technology-006': [
    VerbExample(
      'My smartphone battery lasts all day.',
      'আমার স্মার্টফোনের ব্যাটারি সারাদিন চলে।',
    ),
    VerbExample(
      'Do not use a smartphone during class.',
      'ক্লাসের সময় স্মার্টফোন ব্যবহার করো না।',
    ),
    VerbExample(
      'She bought a new smartphone.',
      'সে একটি নতুন স্মার্টফোন কিনেছে।',
    ),
    VerbExample(
      'A smartphone can take photos.',
      'স্মার্টফোন দিয়ে ছবি তোলা যায়।',
    ),
  ],
  'technology-007': [
    VerbExample(
      'This application helps learn English.',
      'এই অ্যাপ্লিকেশন ইংরেজি শিখতে সাহায্য করে।',
    ),
    VerbExample(
      'Update the application today.',
      'আজ অ্যাপ্লিকেশনটি আপডেট করো।',
    ),
    VerbExample(
      'I deleted an old application.',
      'আমি একটি পুরোনো অ্যাপ্লিকেশন মুছে ফেলেছি।',
    ),
    VerbExample(
      'The application is easy to use.',
      'অ্যাপ্লিকেশনটি ব্যবহার করা সহজ।',
    ),
  ],
  'technology-010': [
    VerbExample(
      'I forgot my email password yesterday.',
      'আমি গতকাল আমার ইমেইলের পাসওয়ার্ড ভুলে গিয়েছিলাম।',
    ),
    VerbExample(
      'Please change your password every month.',
      'অনুগ্রহ করে প্রতি মাসে আপনার পাসওয়ার্ড পরিবর্তন করুন।',
    ),
    VerbExample(
      'A strong password protects your account.',
      'একটি শক্তিশালী পাসওয়ার্ড আপনার অ্যাকাউন্ট রক্ষা করে।',
    ),
    VerbExample(
      'He typed the wrong password twice.',
      'সে দুইবার ভুল পাসওয়ার্ড লিখেছিল।',
    ),
  ],
  'technology-011': [
    VerbExample(
      'My keyboard has Bangla letters on it.',
      'আমার কিবোর্ডে বাংলা অক্ষর আছে।',
    ),
    VerbExample(
      'She bought a new keyboard for her office.',
      'সে তার অফিসের জন্য একটি নতুন কিবোর্ড কিনেছে।',
    ),
    VerbExample(
      'Some keys on this keyboard do not work.',
      'এই কিবোর্ডের কিছু কী কাজ করে না।',
    ),
    VerbExample(
      'He types very fast on a keyboard.',
      'সে কিবোর্ডে খুব দ্রুত টাইপ করে।',
    ),
  ],
  'technology-012': [
    VerbExample(
      'My mouse stopped working this morning.',
      'আমার মাউস আজ সকালে কাজ করা বন্ধ করে দিয়েছে।',
    ),
    VerbExample(
      'She uses a wireless mouse at work.',
      'সে কর্মস্থলে একটি ওয়্যারলেস মাউস ব্যবহার করে।',
    ),
    VerbExample(
      'Move the mouse to the top corner.',
      'মাউসটি উপরের কোণায় নিয়ে যান।',
    ),
    VerbExample(
      'He bought a mouse from the computer market.',
      'সে কম্পিউটার মার্কেট থেকে একটি মাউস কিনেছে।',
    ),
  ],
  'technology-013': [
    VerbExample(
      'The phone screen cracked after the fall.',
      'পড়ে যাওয়ার পর ফোনের পর্দা ফেটে গেছে।',
    ),
    VerbExample(
      'Please clean the screen with a soft cloth.',
      'অনুগ্রহ করে নরম কাপড় দিয়ে পর্দাটি পরিষ্কার করুন।',
    ),
    VerbExample(
      'A big screen is good for watching movies.',
      'সিনেমা দেখার জন্য বড় পর্দা ভালো।',
    ),
    VerbExample(
      'The words on the screen are too small.',
      'পর্দার লেখাগুলো খুব ছোট।',
    ),
  ],
  'technology-014': [
    VerbExample(
      'Charge the battery before your trip.',
      'ভ্রমণের আগে ব্যাটারি চার্জ দিন।',
    ),
    VerbExample('This battery lasts for two days.', 'এই ব্যাটারি দুই দিন চলে।'),
    VerbExample(
      'The car battery is very old now.',
      'গাড়ির ব্যাটারিটি এখন অনেক পুরনো।',
    ),
    VerbExample(
      'He replaced the battery in his torch.',
      'সে তার টর্চের ব্যাটারি বদলেছে।',
    ),
  ],
  'technology-015': [
    VerbExample('My charger is at home today.', 'আমার চার্জার আজ বাড়িতে আছে।'),
    VerbExample(
      'This charger works with my phone.',
      'এই চার্জারটি আমার ফোনের সঙ্গে কাজ করে।',
    ),
    VerbExample(
      'She lost her charger on the bus.',
      'সে বাসে তার চার্জার হারিয়ে ফেলেছে।',
    ),
    VerbExample(
      'Please plug in the charger now.',
      'অনুগ্রহ করে এখন চার্জারটি প্লাগে লাগান।',
    ),
  ],
  'technology-016': [
    VerbExample(
      'Keep your device away from water.',
      'আপনার ডিভাইসটি পানি থেকে দূরে রাখুন।',
    ),
    VerbExample(
      'This small device measures blood pressure.',
      'এই ছোট ডিভাইসটি রক্তচাপ মাপে।',
    ),
    VerbExample(
      'Students use a device for online classes.',
      'শিক্ষার্থীরা অনলাইন ক্লাসের জন্য একটি ডিভাইস ব্যবহার করে।',
    ),
    VerbExample(
      'The device needs a new battery.',
      'ডিভাইসটির একটি নতুন ব্যাটারি প্রয়োজন।',
    ),
  ],
  'technology-017': [
    VerbExample(
      'Our office network is very fast.',
      'আমাদের অফিসের নেটওয়ার্ক খুব দ্রুত।',
    ),
    VerbExample(
      'The mobile network is weak in our village.',
      'আমাদের গ্রামে মোবাইল নেটওয়ার্ক দুর্বল।',
    ),
    VerbExample(
      'She connected her phone to the network.',
      'সে তার ফোনটি নেটওয়ার্কের সঙ্গে সংযুক্ত করেছে।',
    ),
    VerbExample(
      'A strong network helps online classes.',
      'শক্তিশালী নেটওয়ার্ক অনলাইন ক্লাসে সাহায্য করে।',
    ),
  ],
  'technology-018': [
    VerbExample(
      'Our company server stays on all day.',
      'আমাদের কোম্পানির সার্ভার সারাদিন চালু থাকে।',
    ),
    VerbExample(
      'The server is slow this morning.',
      'সার্ভারটি আজ সকালে ধীরগতির।',
    ),
    VerbExample(
      'He keeps all files on the server.',
      'সে সব ফাইল সার্ভারে রাখে।',
    ),
    VerbExample(
      'A new server will improve our website.',
      'একটি নতুন সার্ভার আমাদের ওয়েবসাইটের উন্নতি করবে।',
    ),
  ],
  'technology-019': [
    VerbExample(
      'The database contains student information.',
      'ডাটাবেসে শিক্ষার্থীদের তথ্য আছে।',
    ),
    VerbExample(
      'She searched the database for his name.',
      'সে ডাটাবেসে তার নাম খুঁজেছে।',
    ),
    VerbExample(
      'We update the database every week.',
      'আমরা প্রতি সপ্তাহে ডাটাবেস হালনাগাদ করি।',
    ),
    VerbExample(
      'A secure database protects customer data.',
      'একটি নিরাপদ ডাটাবেস গ্রাহকের তথ্য রক্ষা করে।',
    ),
  ],
  'technology-020': [
    VerbExample(
      'I sent an email to my teacher.',
      'আমি আমার শিক্ষককে একটি ইমেইল পাঠিয়েছি।',
    ),
    VerbExample(
      'Please check your email in the evening.',
      'অনুগ্রহ করে সন্ধ্যায় আপনার ইমেইল দেখুন।',
    ),
    VerbExample(
      'Her email address is very long.',
      'তার ইমেইল ঠিকানা খুব লম্বা।',
    ),
    VerbExample(
      'He reads email every morning at office.',
      'সে অফিসে প্রতিদিন সকালে ইমেইল পড়ে।',
    ),
  ],
  'technology-021': [
    VerbExample(
      'Please send me a message after reaching home.',
      'বাড়িতে পৌঁছানোর পর অনুগ্রহ করে আমাকে একটি বার্তা পাঠান।',
    ),
    VerbExample(
      'Her message made me very happy.',
      'তার বার্তা আমাকে খুব খুশি করেছে।',
    ),
    VerbExample(
      'I did not see your message last night.',
      'আমি গত রাতে আপনার বার্তাটি দেখিনি।',
    ),
    VerbExample(
      'The teacher left a message for parents.',
      'শিক্ষক অভিভাবকদের জন্য একটি বার্তা রেখে গেছেন।',
    ),
  ],
  'technology-022': [
    VerbExample(
      'She made a video of our village fair.',
      'সে আমাদের গ্রামের মেলার একটি ভিডিও বানিয়েছে।',
    ),
    VerbExample(
      'This video teaches simple English grammar.',
      'এই ভিডিওটি সহজ ইংরেজি ব্যাকরণ শেখায়।',
    ),
    VerbExample(
      'Please pause the video for a minute.',
      'অনুগ্রহ করে এক মিনিটের জন্য ভিডিওটি থামান।',
    ),
    VerbExample(
      'He shared the video with his friends.',
      'সে তার বন্ধুদের সঙ্গে ভিডিওটি শেয়ার করেছে।',
    ),
  ],
  'technology-023': [
    VerbExample(
      'The audio in this lesson is not clear.',
      'এই পাঠের অডিও স্পষ্ট নয়।',
    ),
    VerbExample(
      'She recorded audio on her phone.',
      'সে তার ফোনে অডিও রেকর্ড করেছে।',
    ),
    VerbExample(
      'Please increase the audio volume a little.',
      'অনুগ্রহ করে অডিওর শব্দ একটু বাড়ান।',
    ),
    VerbExample('Good audio makes learning easier.', 'ভালো অডিও শেখা সহজ করে।'),
  ],
  'technology-024': [
    VerbExample(
      'Our office printer prints very fast.',
      'আমাদের অফিসের প্রিন্টার খুব দ্রুত ছাপে।',
    ),
    VerbExample(
      'Please put paper in the printer.',
      'অনুগ্রহ করে প্রিন্টারে কাগজ দিন।',
    ),
    VerbExample(
      'She bought a printer for her shop.',
      'সে তার দোকানের জন্য একটি প্রিন্টার কিনেছে।',
    ),
    VerbExample(
      'The printer made a strange sound.',
      'প্রিন্টারটি একটি অদ্ভুত শব্দ করেছিল।',
    ),
  ],
  'technology-025': [
    VerbExample(
      'She carries her laptop to university daily.',
      'সে প্রতিদিন বিশ্ববিদ্যালয়ে তার ল্যাপটপ নিয়ে যায়।',
    ),
    VerbExample(
      'My laptop battery lasts six hours.',
      'আমার ল্যাপটপের ব্যাটারি ছয় ঘণ্টা চলে।',
    ),
    VerbExample(
      'He works on a laptop from home.',
      'সে বাড়ি থেকে ল্যাপটপে কাজ করে।',
    ),
    VerbExample(
      'Please close the laptop after work.',
      'কাজের পর অনুগ্রহ করে ল্যাপটপটি বন্ধ করুন।',
    ),
  ],
  'technology-026': [
    VerbExample(
      'My daughter draws pictures on a tablet.',
      'আমার মেয়ে ট্যাবলেটে ছবি আঁকে।',
    ),
    VerbExample(
      'The tablet screen is bigger than a phone.',
      'ট্যাবলেটের পর্দা ফোনের চেয়ে বড়।',
    ),
    VerbExample(
      'He bought a tablet for online classes.',
      'সে অনলাইন ক্লাসের জন্য একটি ট্যাবলেট কিনেছে।',
    ),
    VerbExample(
      'Please charge the tablet before class.',
      'ক্লাসের আগে অনুগ্রহ করে ট্যাবলেটটি চার্জ দিন।',
    ),
  ],
  'technology-027': [
    VerbExample(
      'A robot can work without rest.',
      'একটি রোবট বিশ্রাম ছাড়া কাজ করতে পারে।',
    ),
    VerbExample(
      'The robot moved its arms slowly.',
      'রোবটটি ধীরে ধীরে তার হাত নাড়িয়েছিল।',
    ),
    VerbExample(
      'Factories use robots to make cars.',
      'কারখানায় গাড়ি তৈরিতে রোবট ব্যবহার করা হয়।',
    ),
    VerbExample(
      'Children love watching the dancing robot.',
      'শিশুরা নাচের রোবট দেখতে ভালোবাসে।',
    ),
  ],
  'technology-033': [
    VerbExample(
      'She wrote a program for the school.',
      'সে স্কুলের জন্য একটি প্রোগ্রাম লিখেছে।',
    ),
    VerbExample(
      'This program helps farmers check weather.',
      'এই প্রোগ্রামটি কৃষকদের আবহাওয়া জানতে সাহায্য করে।',
    ),
    VerbExample(
      'Please install the program on your computer.',
      'অনুগ্রহ করে আপনার কম্পিউটারে প্রোগ্রামটি ইনস্টল করুন।',
    ),
    VerbExample(
      'The program stopped suddenly at noon.',
      'প্রোগ্রামটি দুপুরে হঠাৎ বন্ধ হয়ে গিয়েছিল।',
    ),
  ],
  'technology-034': [
    VerbExample(
      'He learned code from online lessons.',
      'সে অনলাইন পাঠ থেকে কোড শিখেছে।',
    ),
    VerbExample(
      'Please check my code for mistakes.',
      'অনুগ্রহ করে আমার কোডে ভুল আছে কি না দেখুন।',
    ),
    VerbExample('Good code is easy to read.', 'ভালো কোড পড়া সহজ।'),
    VerbExample(
      'She wrote code for a mobile app.',
      'সে একটি মোবাইল অ্যাপের জন্য কোড লিখেছে।',
    ),
  ],
  'technology-035': [
    VerbExample(
      'Mobile data is expensive for students.',
      'শিক্ষার্থীদের জন্য মোবাইল ডেটা ব্যয়বহুল।',
    ),
    VerbExample(
      'The data shows rain tomorrow in Dhaka.',
      'তথ্য অনুযায়ী আগামীকাল ঢাকায় বৃষ্টি হবে।',
    ),
    VerbExample(
      'Please save the data before closing.',
      'বন্ধ করার আগে অনুগ্রহ করে তথ্য সংরক্ষণ করুন।',
    ),
    VerbExample(
      'Wrong data can cause big problems.',
      'ভুল তথ্য বড় সমস্যা তৈরি করতে পারে।',
    ),
  ],
  'technology-036': [
    VerbExample(
      'I saved the file on my laptop.',
      'আমি আমার ল্যাপটপে ফাইলটি সংরক্ষণ করেছি।',
    ),
    VerbExample(
      'This file is too large to send.',
      'এই ফাইলটি পাঠানোর জন্য খুব বড়।',
    ),
    VerbExample(
      'Please rename the file before sharing.',
      'শেয়ার করার আগে অনুগ্রহ করে ফাইলটির নাম বদলান।',
    ),
    VerbExample(
      'She deleted the old file yesterday.',
      'সে গতকাল পুরনো ফাইলটি মুছে ফেলেছে।',
    ),
  ],
  'technology-037': [
    VerbExample(
      'Create a folder for your photos.',
      'আপনার ছবির জন্য একটি ফোল্ডার তৈরি করুন।',
    ),
    VerbExample(
      'The folder contains important office documents.',
      'ফোল্ডারটিতে গুরুত্বপূর্ণ অফিসের নথি আছে।',
    ),
    VerbExample(
      'He moved the file to another folder.',
      'সে ফাইলটি অন্য ফোল্ডারে সরিয়েছে।',
    ),
    VerbExample(
      'Please name the folder clearly.',
      'অনুগ্রহ করে ফোল্ডারটির নাম স্পষ্টভাবে দিন।',
    ),
  ],
  'technology-038': [
    VerbExample(
      'Share the link with your classmates.',
      'আপনার সহপাঠীদের সঙ্গে লিংকটি শেয়ার করুন।',
    ),
    VerbExample(
      'This link does not open on my phone.',
      'এই লিংকটি আমার ফোনে খোলে না।',
    ),
    VerbExample(
      'She sent me a link to the class.',
      'সে আমাকে ক্লাসের একটি লিংক পাঠিয়েছে।',
    ),
    VerbExample(
      'Please copy the link carefully.',
      'অনুগ্রহ করে লিংকটি সাবধানে কপি করুন।',
    ),
  ],
  'technology-039': [
    VerbExample(
      'My browser opens websites very quickly.',
      'আমার ব্রাউজার খুব দ্রুত ওয়েবসাইট খোলে।',
    ),
    VerbExample(
      'Please update your browser this week.',
      'অনুগ্রহ করে এই সপ্তাহে আপনার ব্রাউজার হালনাগাদ করুন।',
    ),
    VerbExample(
      'She uses a browser to read news.',
      'সে খবর পড়তে ব্রাউজার ব্যবহার করে।',
    ),
    VerbExample(
      'The browser closed all my tabs.',
      'ব্রাউজারটি আমার সব ট্যাব বন্ধ করে দিয়েছিল।',
    ),
  ],
  'technology-049': [
    VerbExample(
      'We got no signal on the train.',
      'ট্রেনে আমরা কোনো সংকেত পাইনি।',
    ),
    VerbExample(
      'The traffic signal turned green.',
      'ট্রাফিক সংকেত সবুজ হয়েছে।',
    ),
    VerbExample(
      'She raised her hand as a signal.',
      'সে সংকেত হিসেবে হাত তুলেছিল।',
    ),
    VerbExample(
      'A strong signal helps clear calls.',
      'শক্তিশালী সংকেত স্পষ্ট কলে সাহায্য করে।',
    ),
  ],
  'technology-050': [
    VerbExample(
      'Farmers now use technology in fields.',
      'কৃষকরা এখন মাঠে প্রযুক্তি ব্যবহার করেন।',
    ),
    VerbExample(
      'New technology makes banking easier.',
      'নতুন প্রযুক্তি ব্যাংকিং সহজ করে।',
    ),
    VerbExample(
      'Students learn technology at school.',
      'শিক্ষার্থীরা স্কুলে প্রযুক্তি শেখে।',
    ),
    VerbExample(
      'Technology helps doctors treat patients better.',
      'প্রযুক্তি চিকিৎসকদের রোগীদের আরও ভালো চিকিৎসা দিতে সাহায্য করে।',
    ),
  ],
  'technology-051': [
    VerbExample(
      'The washing machine is broken today.',
      'ওয়াশিং মেশিনটি আজ নষ্ট।',
    ),
    VerbExample(
      'Farmers use a machine to cut rice.',
      'কৃষকরা ধান কাটতে যন্ত্র ব্যবহার করেন।',
    ),
    VerbExample(
      'Please switch off the machine now.',
      'অনুগ্রহ করে এখন যন্ত্রটি বন্ধ করুন।',
    ),
    VerbExample(
      'This machine works without electricity.',
      'এই যন্ত্রটি বিদ্যুৎ ছাড়া কাজ করে।',
    ),
  ],
  'technology-052': [
    VerbExample(
      'The telephone was a great invention.',
      'টেলিফোন একটি মহান আবিষ্কার ছিল।',
    ),
    VerbExample(
      'Her invention saves water in villages.',
      'তার আবিষ্কার গ্রামে পানি সাশ্রয় করে।',
    ),
    VerbExample(
      'Students presented an invention at the fair.',
      'শিক্ষার্থীরা মেলায় একটি আবিষ্কার উপস্থাপন করেছে।',
    ),
    VerbExample(
      'Every invention begins with an idea.',
      'প্রতিটি আবিষ্কার একটি ধারণা দিয়ে শুরু হয়।',
    ),
  ],
  'technology-053': [
    VerbExample(
      'My brother wants to become an engineer.',
      'আমার ভাই প্রকৌশলী হতে চায়।',
    ),
    VerbExample(
      'An engineer designed this new road.',
      'একজন প্রকৌশলী এই নতুন রাস্তাটি নকশা করেছেন।',
    ),
    VerbExample(
      'The engineer visited our factory yesterday.',
      'প্রকৌশলী গতকাল আমাদের কারখানা পরিদর্শন করেছেন।',
    ),
    VerbExample(
      'She is a software engineer in Dhaka.',
      'সে ঢাকায় একজন সফটওয়্যার প্রকৌশলী।',
    ),
  ],
  'technology-054': [
    VerbExample(
      'A scientist studies plants in our country.',
      'একজন বিজ্ঞানী আমাদের দেশে উদ্ভিদ নিয়ে গবেষণা করেন।',
    ),
    VerbExample(
      'The scientist wrote a book for children.',
      'বিজ্ঞানী শিশুদের জন্য একটি বই লিখেছেন।',
    ),
    VerbExample(
      'Young scientists joined the research team.',
      'তরুণ বিজ্ঞানীরা গবেষণা দলে যোগ দিয়েছেন।',
    ),
    VerbExample(
      'She dreams of becoming a scientist.',
      'সে বিজ্ঞানী হওয়ার স্বপ্ন দেখে।',
    ),
  ],
  'nature-001': [
    VerbExample(
      'We planted a mango tree behind our house.',
      'আমরা আমাদের বাড়ির পেছনে একটি আমগাছ লাগিয়েছি।',
    ),
    VerbExample('Birds make nests in this tree.', 'পাখিরা এই গাছে বাসা বাঁধে।'),
    VerbExample(
      'The old tree fell during the storm.',
      'ঝড়ের সময় পুরনো গাছটি পড়ে গিয়েছিল।',
    ),
    VerbExample(
      'Children play under the tree every afternoon.',
      'শিশুরা প্রতিদিন বিকেলে গাছের নিচে খেলে।',
    ),
  ],
  'nature-002': [
    VerbExample('She gave me a red flower.', 'সে আমাকে একটি লাল ফুল দিয়েছে।'),
    VerbExample(
      'Flowers bloom in our garden in winter.',
      'শীতকালে আমাদের বাগানে ফুল ফোটে।',
    ),
    VerbExample(
      'Please do not pick flowers from the park.',
      'অনুগ্রহ করে পার্ক থেকে ফুল ছিঁড়বেন না।',
    ),
    VerbExample(
      'The flower opened in the morning sun.',
      'সকালের রোদে ফুলটি ফুটেছিল।',
    ),
  ],
  'nature-003': [
    VerbExample(
      'The ocean is very deep and wide.',
      'মহাসাগর খুব গভীর ও প্রশস্ত।',
    ),
    VerbExample(
      'Waves rolled across the ocean all day.',
      'সারাদিন মহাসাগরে ঢেউ গড়িয়েছে।',
    ),
    VerbExample('Many fish live in the ocean.', 'মহাসাগরে অনেক মাছ বাস করে।'),
    VerbExample(
      'We watched the sunset over the ocean.',
      'আমরা মহাসাগরের উপরে সূর্যাস্ত দেখেছি।',
    ),
  ],
  'nature-004': [
    VerbExample(
      'Cox\'s Bazar is beside the sea.',
      'কক্সবাজার সমুদ্রের পাশে অবস্থিত।',
    ),
    VerbExample(
      'Fishermen go to the sea early morning.',
      'জেলেরা ভোরে সমুদ্রে যান।',
    ),
    VerbExample(
      'The sea became rough during the storm.',
      'ঝড়ের সময় সমুদ্র উত্তাল হয়ে উঠেছিল।',
    ),
    VerbExample('Salt comes from sea water.', 'লবণ সমুদ্রের পানি থেকে আসে।'),
  ],
  'nature-005': [
    VerbExample(
      'We went boating on the lake.',
      'আমরা হ্রদে নৌকা চালাতে গিয়েছিলাম।',
    ),
    VerbExample(
      'The lake is full of water in monsoon.',
      'বর্ষায় হ্রদটি পানিতে ভরে যায়।',
    ),
    VerbExample(
      'Ducks swim happily in the lake.',
      'হাঁসগুলো হ্রদে আনন্দে সাঁতার কাটে।',
    ),
    VerbExample(
      'A small village stands beside the lake.',
      'হ্রদের পাশে একটি ছোট গ্রাম আছে।',
    ),
  ],
  'nature-006': [
    VerbExample(
      'Rain made the roads wet and muddy.',
      'বৃষ্টিতে রাস্তাগুলো ভেজা ও কাদাময় হয়ে গেছে।',
    ),
    VerbExample(
      'Farmers wait for rain in summer.',
      'গ্রীষ্মকালে কৃষকরা বৃষ্টির জন্য অপেক্ষা করেন।',
    ),
    VerbExample('Take an umbrella in case of rain.', 'বৃষ্টি হলে ছাতা নিন।'),
    VerbExample(
      'Children love playing in the rain.',
      'শিশুরা বৃষ্টিতে খেলতে ভালোবাসে।',
    ),
  ],
  'nature-007': [
    VerbExample(
      'Children in cold countries play with snow.',
      'ঠান্ডা দেশের শিশুরা তুষার নিয়ে খেলে।',
    ),
    VerbExample(
      'Snow fell on the mountains last week.',
      'গত সপ্তাহে পাহাড়ে তুষার পড়েছিল।',
    ),
    VerbExample(
      'The road was white with snow.',
      'রাস্তাটি তুষারে সাদা হয়ে গিয়েছিল।',
    ),
    VerbExample(
      'We made a snowman from fresh snow.',
      'আমরা তাজা তুষার দিয়ে একটি তুষারমানব বানিয়েছি।',
    ),
  ],
  'nature-008': [
    VerbExample(
      'The wind moved the curtains gently.',
      'বাতাস পর্দাগুলোকে আলতোভাবে নাড়িয়েছিল।',
    ),
    VerbExample(
      'A cool wind came from the river.',
      'নদী থেকে ঠান্ডা বাতাস এসেছিল।',
    ),
    VerbExample(
      'Wind helps dry our wet clothes.',
      'বাতাস আমাদের ভেজা কাপড় শুকাতে সাহায্য করে।',
    ),
    VerbExample(
      'The kite rose high in the wind.',
      'ঘুড়িটি বাতাসে অনেক উঁচুতে উঠেছিল।',
    ),
  ],
  'nature-009': [
    VerbExample(
      'The sun gives us light and heat.',
      'সূর্য আমাদের আলো ও তাপ দেয়।',
    ),
    VerbExample(
      'Do not look directly at the sun.',
      'সরাসরি সূর্যের দিকে তাকাবেন না।',
    ),
    VerbExample(
      'The sun set behind the hills.',
      'সূর্য পাহাড়ের পেছনে অস্ত গিয়েছিল।',
    ),
    VerbExample(
      'Plants need the sun to grow.',
      'উদ্ভিদের বেড়ে ওঠার জন্য সূর্য প্রয়োজন।',
    ),
  ],
  'nature-010': [
    VerbExample(
      'The full moon looked beautiful last night.',
      'গত রাতে পূর্ণিমার চাঁদ সুন্দর দেখাচ্ছিল।',
    ),
    VerbExample(
      'We saw the moon above the river.',
      'আমরা নদীর উপরে চাঁদ দেখেছি।',
    ),
    VerbExample(
      'The moon changes shape every night.',
      'চাঁদ প্রতি রাতে আকার বদলায়।',
    ),
    VerbExample(
      'Children pointed at the bright moon.',
      'শিশুরা উজ্জ্বল চাঁদের দিকে ইশারা করেছিল।',
    ),
  ],
  'nature-011': [
    VerbExample(
      'Stars shine brightly in a clear sky.',
      'পরিষ্কার আকাশে তারারা উজ্জ্বলভাবে জ্বলে।',
    ),
    VerbExample(
      'She counted stars from the roof.',
      'সে ছাদ থেকে তারা গুনেছিল।',
    ),
    VerbExample(
      'The brightest star guided the sailors.',
      'সবচেয়ে উজ্জ্বল তারাটি নাবিকদের পথ দেখিয়েছিল।',
    ),
    VerbExample(
      'We saw a shooting star at night.',
      'আমরা রাতে একটি উল্কা দেখেছি।',
    ),
  ],
  'nature-012': [
    VerbExample(
      'Birds fly freely in the sky.',
      'পাখিরা আকাশে স্বাধীনভাবে ওড়ে।',
    ),
    VerbExample(
      'Dark clouds filled the sky before rain.',
      'বৃষ্টির আগে কালো মেঘে আকাশ ভরে গিয়েছিল।',
    ),
    VerbExample(
      'The evening sky turned orange and pink.',
      'সন্ধ্যার আকাশ কমলা ও গোলাপি হয়ে গিয়েছিল।',
    ),
    VerbExample(
      'An aeroplane crossed the blue sky.',
      'একটি বিমান নীল আকাশ পাড়ি দিয়েছিল।',
    ),
  ],
  'nature-013': [
    VerbExample(
      'White clouds floated over the village.',
      'গ্রামের উপরে সাদা মেঘ ভেসে বেড়াচ্ছিল।',
    ),
    VerbExample(
      'A dark cloud brought heavy rain.',
      'একটি কালো মেঘ ভারী বৃষ্টি এনেছিল।',
    ),
    VerbExample(
      'The cloud slowly moved towards the hills.',
      'মেঘটি ধীরে ধীরে পাহাড়ের দিকে এগিয়েছিল।',
    ),
    VerbExample(
      'Children imagine animals in the clouds.',
      'শিশুরা মেঘে প্রাণীর আকার কল্পনা করে।',
    ),
  ],
  'nature-014': [
    VerbExample(
      'We must keep the earth clean and green.',
      'আমাদের পৃথিবীকে পরিষ্কার ও সবুজ রাখতে হবে।',
    ),
    VerbExample(
      'The earth moves around the sun.',
      'পৃথিবী সূর্যের চারদিকে ঘোরে।',
    ),
    VerbExample(
      'Many animals share the earth with us.',
      'অনেক প্রাণী আমাদের সঙ্গে পৃথিবীতে বাস করে।',
    ),
    VerbExample(
      'Planting trees protects the earth.',
      'গাছ লাগানো পৃথিবীকে রক্ষা করে।',
    ),
  ],
  'nature-015': [
    VerbExample(
      'We should respect nature and animals.',
      'আমাদের প্রকৃতি ও প্রাণীদের সম্মান করা উচিত।',
    ),
    VerbExample(
      'Nature looks fresh after the rain.',
      'বৃষ্টির পর প্রকৃতি সতেজ দেখায়।',
    ),
    VerbExample(
      'She loves spending time in nature.',
      'সে প্রকৃতিতে সময় কাটাতে ভালোবাসে।',
    ),
    VerbExample(
      'Nature provides food, water and air.',
      'প্রকৃতি খাদ্য, পানি ও বাতাস দেয়।',
    ),
  ],
  'nature-016': [
    VerbExample(
      'The cow is a useful domestic animal.',
      'গরু একটি উপকারী গৃহপালিত প্রাণী।',
    ),
    VerbExample(
      'Wild animals live in the Sundarbans forest.',
      'বন্য প্রাণীরা সুন্দরবন বনে বাস করে।',
    ),
    VerbExample(
      'Please do not hurt any animal.',
      'অনুগ্রহ করে কোনো প্রাণীকে আঘাত করবেন না।',
    ),
    VerbExample(
      'That animal runs very fast.',
      'ওই প্রাণীটি খুব দ্রুত দৌড়ায়।',
    ),
  ],
  'nature-017': [
    VerbExample(
      'A small bird sat on the window.',
      'একটি ছোট পাখি জানালায় বসেছিল।',
    ),
    VerbExample(
      'Birds fly south in winter season.',
      'শীতকালে পাখিরা দক্ষিণে উড়ে যায়।',
    ),
    VerbExample(
      'We feed birds with rice every morning.',
      'আমরা প্রতিদিন সকালে পাখিদের চাল খাওয়াই।',
    ),
    VerbExample(
      'The bird built a nest in our tree.',
      'পাখিটি আমাদের গাছে বাসা বেঁধেছে।',
    ),
  ],
  'nature-018': [
    VerbExample(
      'Green leaves cover the mango tree.',
      'সবুজ পাতা আমগাছটিকে ঢেকে রেখেছে।',
    ),
    VerbExample(
      'The leaf turned yellow in winter.',
      'শীতকালে পাতাটি হলুদ হয়ে গিয়েছিল।',
    ),
    VerbExample(
      'She pressed a leaf inside her book.',
      'সে তার বইয়ের ভিতরে একটি পাতা চেপে রেখেছিল।',
    ),
    VerbExample(
      'Dry leaves covered the village road.',
      'শুকনো পাতা গ্রামের রাস্তা ঢেকে রেখেছিল।',
    ),
  ],
  'nature-019': [
    VerbExample('Cows eat grass in the open field.', 'গরু খোলা মাঠে ঘাস খায়।'),
    VerbExample(
      'Please do not walk on the grass.',
      'অনুগ্রহ করে ঘাসের উপর হাঁটবেন না।',
    ),
    VerbExample(
      'The grass felt soft under our feet.',
      'আমাদের পায়ের নিচে ঘাস নরম লেগেছিল।',
    ),
    VerbExample(
      'Rain made the grass fresh and green.',
      'বৃষ্টিতে ঘাস সতেজ ও সবুজ হয়েছে।',
    ),
  ],
  'nature-020': [
    VerbExample(
      'My mother grows vegetables in the garden.',
      'আমার মা বাগানে সবজি চাষ করেন।',
    ),
    VerbExample(
      'We planted roses in the school garden.',
      'আমরা স্কুলের বাগানে গোলাপ লাগিয়েছি।',
    ),
    VerbExample(
      'The garden smells sweet in spring.',
      'বসন্তে বাগানে মিষ্টি গন্ধ আসে।',
    ),
    VerbExample(
      'Children help water the garden plants.',
      'শিশুরা বাগানের গাছে পানি দিতে সাহায্য করে।',
    ),
  ],
  'nature-021': [
    VerbExample(
      'Water is scarce in a desert.',
      'মরুভূমিতে পানি কম পাওয়া যায়।',
    ),
    VerbExample(
      'The desert becomes cold at night.',
      'মরুভূমি রাতে ঠান্ডা হয়ে যায়।',
    ),
    VerbExample(
      'Travelers crossed the desert on camels.',
      'ভ্রমণকারীরা উটে চড়ে মরুভূমি পাড়ি দিয়েছিল।',
    ),
    VerbExample(
      'Few plants grow in the dry desert.',
      'শুকনো মরুভূমিতে কম উদ্ভিদ জন্মে।',
    ),
  ],
  'nature-022': [
    VerbExample(
      'A river flows through the valley.',
      'উপত্যকার মধ্য দিয়ে একটি নদী বয়ে যায়।',
    ),
    VerbExample(
      'Farmers grow rice in the fertile valley.',
      'কৃষকরা উর্বর উপত্যকায় ধান চাষ করেন।',
    ),
    VerbExample(
      'We saw small houses in the valley.',
      'আমরা উপত্যকায় ছোট ছোট বাড়ি দেখেছি।',
    ),
    VerbExample(
      'The valley was covered with morning fog.',
      'উপত্যকাটি সকালের কুয়াশায় ঢাকা ছিল।',
    ),
  ],
  'nature-023': [
    VerbExample(
      'We visited a waterfall in Sylhet.',
      'আমরা সিলেটে একটি ঝরনা দেখতে গিয়েছিলাম।',
    ),
    VerbExample(
      'Cold water falls from the waterfall.',
      'ঝরনা থেকে ঠান্ডা পানি পড়ে।',
    ),
    VerbExample(
      'The waterfall is taller than our house.',
      'ঝরনাটি আমাদের বাড়ির চেয়ে উঁচু।',
    ),
    VerbExample(
      'Tourists take photos near the waterfall.',
      'পর্যটকরা ঝরনার কাছে ছবি তোলেন।',
    ),
  ],
  'nature-024': [
    VerbExample(
      'Bangladesh has a warm and humid climate.',
      'বাংলাদেশের জলবায়ু উষ্ণ ও আর্দ্র।',
    ),
    VerbExample(
      'Climate change affects farmers badly.',
      'জলবায়ু পরিবর্তন কৃষকদের মারাত্মকভাবে প্রভাবিত করে।',
    ),
    VerbExample(
      'Rice grows well in this climate.',
      'এই জলবায়ুতে ধান ভালো জন্মে।',
    ),
    VerbExample(
      'The mountain climate is cool all year.',
      'পাহাড়ের জলবায়ু সারা বছর ঠান্ডা থাকে।',
    ),
  ],
  'nature-025': [
    VerbExample(
      'Check the weather before going out.',
      'বাইরে যাওয়ার আগে আবহাওয়া দেখে নিন।',
    ),
    VerbExample(
      'Today\'s weather is perfect for a picnic.',
      'আজকের আবহাওয়া পিকনিকের জন্য উপযুক্ত।',
    ),
    VerbExample(
      'Bad weather delayed our train journey.',
      'খারাপ আবহাওয়ায় আমাদের ট্রেন যাত্রা দেরি হয়েছিল।',
    ),
    VerbExample(
      'Farmers listen to weather news daily.',
      'কৃষকরা প্রতিদিন আবহাওয়ার খবর শোনেন।',
    ),
  ],
  'nature-026': [
    VerbExample(
      'Bangladesh has six seasons in a year.',
      'বাংলাদেশে বছরে ছয়টি ঋতু আছে।',
    ),
    VerbExample(
      'Each season brings different fruits.',
      'প্রতিটি ঋতু ভিন্ন ভিন্ন ফল আনে।',
    ),
    VerbExample(
      'The rainy season fills our rivers.',
      'বর্ষা ঋতু আমাদের নদীগুলো ভরে দেয়।',
    ),
    VerbExample(
      'My favourite season is winter for pitha.',
      'পিঠার জন্য আমার প্রিয় ঋতু শীতকাল।',
    ),
  ],
  'nature-027': [
    VerbExample(
      'We wear warm clothes in winter.',
      'শীতকালে আমরা গরম কাপড় পরি।',
    ),
    VerbExample(
      'Winter brings fresh vegetables to markets.',
      'শীতকালে বাজারে তাজা সবজি আসে।',
    ),
    VerbExample(
      'Fog covers roads on winter mornings.',
      'শীতের সকালে কুয়াশা রাস্তা ঢেকে ফেলে।',
    ),
    VerbExample(
      'My grandmother makes pitha in winter.',
      'আমার দাদি শীতকালে পিঠা বানান।',
    ),
  ],
  'nature-028': [
    VerbExample(
      'Mangoes and jackfruits ripen in summer.',
      'গ্রীষ্মকালে আম ও কাঁঠাল পাকে।',
    ),
    VerbExample(
      'We drink cold water often in summer.',
      'গ্রীষ্মকালে আমরা প্রায়ই ঠান্ডা পানি পান করি।',
    ),
    VerbExample(
      'School closes for summer holidays soon.',
      'শীঘ্রই গ্রীষ্মের ছুটিতে স্কুল বন্ধ হবে।',
    ),
    VerbExample(
      'Summer heat makes people tired quickly.',
      'গ্রীষ্মের গরমে মানুষ দ্রুত ক্লান্ত হয়ে পড়ে।',
    ),
  ],
  'nature-029': [
    VerbExample(
      'Spring brings new leaves on trees.',
      'বসন্ত গাছে নতুন পাতা আনে।',
    ),
    VerbExample(
      'People celebrate spring with colorful clothes.',
      'মানুষ রঙিন পোশাকে বসন্ত উদ্‌যাপন করে।',
    ),
    VerbExample(
      'The air feels pleasant in spring.',
      'বসন্তে বাতাস মনোরম লাগে।',
    ),
    VerbExample(
      'Birds sing more during spring days.',
      'বসন্তের দিনে পাখিরা বেশি গান গায়।',
    ),
  ],
  'nature-030': [
    VerbExample(
      'Autumn sky in Bangladesh looks clear.',
      'বাংলাদেশে শরৎকালের আকাশ পরিষ্কার দেখায়।',
    ),
    VerbExample(
      'White kash flowers bloom in autumn.',
      'শরৎকালে সাদা কাশফুল ফোটে।',
    ),
    VerbExample(
      'The weather becomes cooler in autumn.',
      'শরৎকালে আবহাওয়া ঠান্ডা হতে শুরু করে।',
    ),
    VerbExample(
      'Farmers harvest some crops in autumn.',
      'কৃষকরা শরৎকালে কিছু ফসল কাটেন।',
    ),
  ],
  'nature-031': [
    VerbExample(
      'This plant needs sunlight and water.',
      'এই উদ্ভিদের সূর্যালোক ও পানি প্রয়োজন।',
    ),
    VerbExample(
      'She keeps small plants on the balcony.',
      'সে বারান্দায় ছোট ছোট উদ্ভিদ রাখে।',
    ),
    VerbExample(
      'A healthy plant has green leaves.',
      'সুস্থ উদ্ভিদের পাতা সবুজ হয়।',
    ),
    VerbExample(
      'We bought a plant from the nursery.',
      'আমরা নার্সারি থেকে একটি উদ্ভিদ কিনেছি।',
    ),
  ],
  'nature-032': [
    VerbExample(
      'Farmers sow rice seeds in the field.',
      'কৃষকরা মাঠে ধানের বীজ বোনেন।',
    ),
    VerbExample(
      'The seed needs water to sprout.',
      'বীজের অঙ্কুরোদ্‌গমের জন্য পানি প্রয়োজন।',
    ),
    VerbExample(
      'Keep the seeds in a dry place.',
      'বীজগুলো শুকনো জায়গায় রাখুন।',
    ),
    VerbExample(
      'Birds ate seeds from the ground.',
      'পাখিরা মাটি থেকে বীজ খেয়েছে।',
    ),
  ],
  'nature-033': [
    VerbExample(
      'Clay soil holds water for long.',
      'এঁটেল মাটি দীর্ঘ সময় পানি ধরে রাখে।',
    ),
    VerbExample(
      'Farmers plough the soil before sowing.',
      'বীজ বোনার আগে কৃষকরা মাটি চাষ করেন।',
    ),
    VerbExample('The soil in our garden is soft.', 'আমাদের বাগানের মাটি নরম।'),
    VerbExample(
      'Wet soil stuck to his shoes.',
      'ভেজা মাটি তার জুতায় লেগে গিয়েছিল।',
    ),
  ],
  'nature-034': [
    VerbExample(
      'A big stone blocked the village road.',
      'একটি বড় পাথর গ্রামের রাস্তা বন্ধ করে দিয়েছিল।',
    ),
    VerbExample(
      'They built the wall with stone.',
      'তারা পাথর দিয়ে দেয়ালটি তৈরি করেছিল।',
    ),
    VerbExample(
      'Please do not throw stones at birds.',
      'অনুগ্রহ করে পাখিদের দিকে পাথর ছুড়বেন না।',
    ),
    VerbExample(
      'The stone felt smooth and cold.',
      'পাথরটি মসৃণ ও ঠান্ডা লেগেছিল।',
    ),
  ],
  'nature-035': [
    VerbExample(
      'Sand covers the river bank in winter.',
      'শীতকালে বালি নদীর তীর ঢেকে ফেলে।',
    ),
    VerbExample(
      'Workers carry sand for building houses.',
      'শ্রমিকরা বাড়ি তৈরির জন্য বালি বহন করেন।',
    ),
    VerbExample(
      'Hot sand burned our feet at noon.',
      'দুপুরে গরম বালি আমাদের পা পুড়িয়ে দিয়েছিল।',
    ),
    VerbExample(
      'Children built a castle with sand.',
      'শিশুরা বালি দিয়ে একটি দুর্গ বানিয়েছিল।',
    ),
  ],
  'nature-036': [
    VerbExample(
      'Please keep children away from fire.',
      'অনুগ্রহ করে শিশুদের আগুন থেকে দূরে রাখুন।',
    ),
    VerbExample(
      'The fire spread quickly through dry leaves.',
      'শুকনো পাতার মধ্য দিয়ে আগুন দ্রুত ছড়িয়ে পড়েছিল।',
    ),
    VerbExample(
      'Mother cooks rice over a wood fire.',
      'মা কাঠের আগুনে ভাত রান্না করেন।',
    ),
    VerbExample(
      'Firefighters put out the fire in time.',
      'দমকলকর্মীরা সময়মতো আগুন নিভিয়েছেন।',
    ),
  ],
  'nature-037': [
    VerbExample(
      'Clean air is important for good health.',
      'ভালো স্বাস্থ্যের জন্য পরিষ্কার বায়ু গুরুত্বপূর্ণ।',
    ),
    VerbExample(
      'Open the window for fresh air.',
      'তাজা বাতাসের জন্য জানালা খুলুন।',
    ),
    VerbExample(
      'City air is often full of dust.',
      'শহরের বায়ু প্রায়ই ধুলায় ভরা থাকে।',
    ),
    VerbExample(
      'Trees clean the air around us.',
      'গাছ আমাদের চারপাশের বায়ু পরিষ্কার করে।',
    ),
  ],
  'nature-038': [
    VerbExample(
      'Sunlight entered the room through the window.',
      'জানালা দিয়ে ঘরে সূর্যালোক ঢুকেছিল।',
    ),
    VerbExample(
      'Dry clothes in sunlight to kill germs.',
      'জীবাণু মারতে সূর্যালোকে কাপড় শুকান।',
    ),
    VerbExample(
      'Morning sunlight feels warm and pleasant.',
      'সকালের সূর্যালোক উষ্ণ ও মনোরম লাগে।',
    ),
    VerbExample(
      'Our body needs sunlight for vitamin D.',
      'ভিটামিন ডি-এর জন্য আমাদের শরীরের সূর্যালোক প্রয়োজন।',
    ),
  ],
  'nature-039': [
    VerbExample(
      'Loud thunder woke me at midnight.',
      'মাঝরাতে প্রচণ্ড বজ্রের শব্দে আমার ঘুম ভেঙেছিল।',
    ),
    VerbExample(
      'We heard thunder before the rain started.',
      'বৃষ্টি শুরুর আগে আমরা বজ্রের শব্দ শুনেছিলাম।',
    ),
    VerbExample(
      'Thunder rolled over the dark hills.',
      'অন্ধকার পাহাড়ের উপরে বজ্র গর্জন করেছিল।',
    ),
    VerbExample(
      'The baby cried at the thunder sound.',
      'বজ্রের শব্দে শিশুটি কেঁদেছিল।',
    ),
  ],
  'nature-040': [
    VerbExample(
      'Lightning struck a tree near our house.',
      'আমাদের বাড়ির কাছে একটি গাছে বজ্রপাত হয়েছিল।',
    ),
    VerbExample(
      'Do not stand under trees during lightning.',
      'বিদ্যুৎ চমকের সময় গাছের নিচে দাঁড়াবেন না।',
    ),
    VerbExample(
      'Bright lightning lit up the night sky.',
      'উজ্জ্বল বিদ্যুৎ চমক রাতের আকাশ আলোকিত করেছিল।',
    ),
    VerbExample(
      'Farmers fear lightning in open fields.',
      'খোলা মাঠে কৃষকরা বজ্রপাতকে ভয় পান।',
    ),
  ],
  'nature-041': [
    VerbExample(
      'Flood water entered many village houses.',
      'বন্যার পানি অনেক গ্রামের বাড়িতে ঢুকেছিল।',
    ),
    VerbExample(
      'People moved to shelters during the flood.',
      'বন্যার সময় মানুষ আশ্রয়কেন্দ্রে গিয়েছিল।',
    ),
    VerbExample(
      'The flood destroyed rice fields this year.',
      'এ বছর বন্যা ধানক্ষেত ধ্বংস করেছে।',
    ),
    VerbExample(
      'Boats helped people during the flood.',
      'বন্যার সময় নৌকা মানুষকে সাহায্য করেছিল।',
    ),
  ],
  'nature-042': [
    VerbExample(
      'Farmers pray for rain during drought.',
      'খরার সময় কৃষকরা বৃষ্টির জন্য প্রার্থনা করেন।',
    ),
    VerbExample(
      'Drought dried up ponds and wells.',
      'খরায় পুকুর ও কূপ শুকিয়ে গিয়েছিল।',
    ),
    VerbExample(
      'A long drought causes food shortage.',
      'দীর্ঘ খরা খাদ্য সংকট সৃষ্টি করে।',
    ),
    VerbExample(
      'The village suffered from drought last summer.',
      'গত গ্রীষ্মে গ্রামটি খরায় ভুগেছিল।',
    ),
  ],
  'nature-043': [
    VerbExample(
      'Planting trees improves our environment.',
      'গাছ লাগানো আমাদের পরিবেশের উন্নতি করে।',
    ),
    VerbExample(
      'Plastic waste harms the environment greatly.',
      'প্লাস্টিক বর্জ্য পরিবেশের অনেক ক্ষতি করে।',
    ),
    VerbExample(
      'A clean environment keeps children healthy.',
      'পরিষ্কার পরিবেশ শিশুদের সুস্থ রাখে।',
    ),
    VerbExample(
      'Students cleaned the school environment together.',
      'শিক্ষার্থীরা একসঙ্গে স্কুলের পরিবেশ পরিষ্কার করেছে।',
    ),
  ],
  'nature-044': [
    VerbExample(
      'Air pollution is serious in Dhaka city.',
      'ঢাকা শহরে বায়ুদূষণ গুরুতর।',
    ),
    VerbExample(
      'Factory waste causes river pollution.',
      'কারখানার বর্জ্য নদীদূষণ ঘটায়।',
    ),
    VerbExample(
      'We can reduce pollution by planting trees.',
      'গাছ লাগিয়ে আমরা দূষণ কমাতে পারি।',
    ),
    VerbExample(
      'Noise pollution disturbs students at night.',
      'শব্দদূষণ রাতে শিক্ষার্থীদের বিরক্ত করে।',
    ),
  ],
  'health-001': [
    VerbExample(
      'My uncle is a doctor in a village hospital.',
      'আমার চাচা একটি গ্রামের হাসপাতালে চিকিৎসক।',
    ),
    VerbExample(
      'Please see a doctor if fever continues.',
      'জ্বর চলতে থাকলে অনুগ্রহ করে চিকিৎসক দেখান।',
    ),
    VerbExample(
      'The doctor advised me to drink more water.',
      'চিকিৎসক আমাকে বেশি পানি পান করার পরামর্শ দিয়েছেন।',
    ),
    VerbExample(
      'She wants to become a doctor one day.',
      'সে একদিন চিকিৎসক হতে চায়।',
    ),
  ],
  'health-002': [
    VerbExample(
      'The nurse checked my blood pressure carefully.',
      'সেবিকা যত্নসহকারে আমার রক্তচাপ পরীক্ষা করেছেন।',
    ),
    VerbExample(
      'A kind nurse helped the old patient.',
      'একজন দয়ালু সেবিকা বৃদ্ধ রোগীকে সাহায্য করেছেন।',
    ),
    VerbExample(
      'Nurses work day and night in hospitals.',
      'সেবিকারা হাসপাতালে দিনরাত কাজ করেন।',
    ),
    VerbExample(
      'My sister is training to be a nurse.',
      'আমার বোন সেবিকা হওয়ার প্রশিক্ষণ নিচ্ছে।',
    ),
  ],
  'health-003': [
    VerbExample(
      'The patient is feeling better today.',
      'রোগী আজ ভালো বোধ করছেন।',
    ),
    VerbExample(
      'Doctors visited every patient in the ward.',
      'চিকিৎসকরা ওয়ার্ডের প্রতিটি রোগীকে দেখেছেন।',
    ),
    VerbExample(
      'Please speak softly near the patient.',
      'অনুগ্রহ করে রোগীর কাছে আস্তে কথা বলুন।',
    ),
    VerbExample(
      'The patient drank soup and slept.',
      'রোগী স্যুপ খেয়ে ঘুমিয়েছেন।',
    ),
  ],
  'health-004': [
    VerbExample(
      'The new hospital opened near our town.',
      'আমাদের শহরের কাছে নতুন হাসপাতালটি খুলেছে।',
    ),
    VerbExample(
      'She took her father to the hospital.',
      'সে তার বাবাকে হাসপাতালে নিয়ে গিয়েছিল।',
    ),
    VerbExample(
      'This hospital treats poor patients free.',
      'এই হাসপাতাল গরিব রোগীদের বিনামূল্যে চিকিৎসা দেয়।',
    ),
    VerbExample(
      'Ambulances wait outside the hospital gate.',
      'হাসপাতালের গেটের বাইরে অ্যাম্বুলেন্স অপেক্ষা করে।',
    ),
  ],
  'health-005': [
    VerbExample(
      'Keep medicine away from small children.',
      'ছোট শিশুদের থেকে ওষুধ দূরে রাখুন।',
    ),
    VerbExample(
      'This medicine will reduce your fever.',
      'এই ওষুধ আপনার জ্বর কমাবে।',
    ),
    VerbExample(
      'He bought medicine for his mother.',
      'সে তার মায়ের জন্য ওষুধ কিনেছে।',
    ),
    VerbExample(
      'Please finish the medicine as advised.',
      'পরামর্শ অনুযায়ী অনুগ্রহ করে ওষুধ শেষ করুন।',
    ),
  ],
  'health-006': [
    VerbExample(
      'Clean water prevents many diseases.',
      'পরিষ্কার পানি অনেক রোগ প্রতিরোধ করে।',
    ),
    VerbExample(
      'Dengue is a dangerous disease in monsoon.',
      'বর্ষায় ডেঙ্গু একটি বিপজ্জনক রোগ।',
    ),
    VerbExample(
      'Early care can cure this disease.',
      'শুরুতেই যত্ন নিলে এই রোগ সারতে পারে।',
    ),
    VerbExample(
      'The disease affected many children in the village.',
      'রোগটি গ্রামের অনেক শিশুকে আক্রান্ত করেছিল।',
    ),
  ],
  'health-007': [
    VerbExample(
      'His fever went down after medicine.',
      'ওষুধের পর তার জ্বর কমেছে।',
    ),
    VerbExample(
      'Please check her fever with a thermometer.',
      'অনুগ্রহ করে থার্মোমিটার দিয়ে তার জ্বর মাপুন।',
    ),
    VerbExample(
      'A fever often comes with cold and cough.',
      'সর্দি ও কাশির সঙ্গে প্রায়ই জ্বর আসে।',
    ),
    VerbExample(
      'She stayed home because of fever.',
      'জ্বরের কারণে সে বাড়িতে ছিল।',
    ),
  ],
  'health-008': [
    VerbExample(
      'Warm water helps reduce a cough.',
      'গরম পানি কাশি কমাতে সাহায্য করে।',
    ),
    VerbExample(
      'Her cough kept her awake all night.',
      'তার কাশি তাকে সারারাত জাগিয়ে রেখেছিল।',
    ),
    VerbExample(
      'Please cover your mouth when you cough.',
      'কাশি দেওয়ার সময় অনুগ্রহ করে মুখ ঢাকুন।',
    ),
    VerbExample(
      'A long cough needs a doctor\'s check.',
      'দীর্ঘদিনের কাশির জন্য চিকিৎসকের পরীক্ষা প্রয়োজন।',
    ),
  ],
  'health-009': [
    VerbExample(
      'Loud noise gives me a headache.',
      'প্রচণ্ড শব্দে আমার মাথাব্যথা হয়।',
    ),
    VerbExample(
      'She rested because of a headache.',
      'মাথাব্যথার কারণে সে বিশ্রাম নিয়েছিল।',
    ),
    VerbExample(
      'Drinking water sometimes eases a headache.',
      'পানি পান করলে কখনো কখনো মাথাব্যথা কমে।',
    ),
    VerbExample(
      'His headache started after long screen time.',
      'দীর্ঘক্ষণ পর্দার দিকে তাকানোর পর তার মাথাব্যথা শুরু হয়েছিল।',
    ),
  ],
  'health-010': [
    VerbExample(
      'She felt pain in her back.',
      'সে তার পিঠে ব্যথা অনুভব করেছিল।',
    ),
    VerbExample(
      'The medicine reduced his pain slowly.',
      'ওষুধটি ধীরে ধীরে তার ব্যথা কমিয়েছিল।',
    ),
    VerbExample(
      'Please tell the doctor about your pain.',
      'অনুগ্রহ করে চিকিৎসককে আপনার ব্যথার কথা বলুন।',
    ),
    VerbExample(
      'Pain in the chest needs urgent care.',
      'বুকে ব্যথার জন্য জরুরি যত্ন প্রয়োজন।',
    ),
  ],
  'health-011': [
    VerbExample(
      'He donated blood to save a patient.',
      'সে একজন রোগীকে বাঁচাতে রক্ত দান করেছে।',
    ),
    VerbExample(
      'Blood tests help doctors find diseases.',
      'রক্ত পরীক্ষা চিকিৎসকদের রোগ খুঁজতে সাহায্য করে।',
    ),
    VerbExample(
      'She lost blood after the accident.',
      'দুর্ঘটনার পর তার রক্তক্ষরণ হয়েছিল।',
    ),
    VerbExample(
      'Healthy food keeps our blood strong.',
      'স্বাস্থ্যকর খাবার আমাদের রক্ত শক্তিশালী রাখে।',
    ),
  ],
  'health-012': [
    VerbExample(
      'His heart beats fast after running.',
      'দৌড়ানোর পর তার হৃদস্পন্দন দ্রুত হয়।',
    ),
    VerbExample(
      'Walking daily is good for the heart.',
      'প্রতিদিন হাঁটা হৃদয়ের জন্য ভালো।',
    ),
    VerbExample(
      'The doctor listened to her heart carefully.',
      'চিকিৎসক যত্নসহকারে তার হৃদস্পন্দন শুনেছেন।',
    ),
    VerbExample(
      'Too much salt harms the heart.',
      'অতিরিক্ত লবণ হৃদয়ের ক্ষতি করে।',
    ),
  ],
  'health-013': [
    VerbExample(
      'Reading books keeps the brain active.',
      'বই পড়া মস্তিষ্ককে সক্রিয় রাখে।',
    ),
    VerbExample(
      'The brain needs sleep to work well.',
      'ভালোভাবে কাজ করতে মস্তিষ্কের ঘুম প্রয়োজন।',
    ),
    VerbExample(
      'Children\'s brains grow quickly in early years.',
      'প্রথম বছরগুলোতে শিশুদের মস্তিষ্ক দ্রুত বাড়ে।',
    ),
    VerbExample(
      'He solved puzzles to train his brain.',
      'সে মস্তিষ্কের অনুশীলনের জন্য ধাঁধা সমাধান করত।',
    ),
  ],
  'health-014': [
    VerbExample(
      'Milk makes our bones strong and healthy.',
      'দুধ আমাদের হাড় শক্তিশালী ও সুস্থ করে।',
    ),
    VerbExample(
      'The X-ray showed a broken bone.',
      'এক্স-রেতে একটি ভাঙা হাড় দেখা গেছে।',
    ),
    VerbExample(
      'Old people often have weak bones.',
      'বৃদ্ধদের প্রায়ই হাড় দুর্বল থাকে।',
    ),
    VerbExample(
      'Calcium is important for bone health.',
      'হাড়ের স্বাস্থ্যের জন্য ক্যালসিয়াম গুরুত্বপূর্ণ।',
    ),
  ],
  'health-015': [
    VerbExample(
      'Strong muscles help us lift heavy things.',
      'শক্তিশালী পেশী আমাদের ভারী জিনিস তুলতে সাহায্য করে।',
    ),
    VerbExample(
      'He stretched his muscles before the game.',
      'খেলার আগে সে পেশী টানটান করেছিল।',
    ),
    VerbExample(
      'Protein helps build muscles in the body.',
      'প্রোটিন শরীরে পেশী গঠনে সাহায্য করে।',
    ),
    VerbExample(
      'Her leg muscles ached after climbing stairs.',
      'সিঁড়ি ওঠার পর তার পায়ের পেশীতে ব্যথা করেছিল।',
    ),
  ],
  'health-016': [
    VerbExample(
      'Sunlight can burn fair skin quickly.',
      'সূর্যালোক ফর্সা ত্বক দ্রুত পুড়িয়ে দিতে পারে।',
    ),
    VerbExample(
      'She uses cream to protect her skin.',
      'সে তার ত্বক রক্ষা করতে ক্রিম ব্যবহার করে।',
    ),
    VerbExample(
      'Dry skin feels rough in winter.',
      'শীতকালে শুকনো ত্বক খসখসে লাগে।',
    ),
    VerbExample(
      'Wash your skin with clean water daily.',
      'প্রতিদিন পরিষ্কার পানি দিয়ে ত্বক ধুয়ে নিন।',
    ),
  ],
  'health-017': [
    VerbExample(
      'Do not eat too much on an empty stomach.',
      'খালি পেটে অতিরিক্ত খাবেন না।',
    ),
    VerbExample(
      'Her stomach felt full after dinner.',
      'রাতের খাবারের পর তার পেট ভরা লেগেছিল।',
    ),
    VerbExample(
      'Spicy food upsets my stomach sometimes.',
      'মশলাদার খাবার কখনো কখনো আমার পেট খারাপ করে।',
    ),
    VerbExample(
      'The doctor pressed his stomach gently.',
      'চিকিৎসক আলতোভাবে তার পেট চেপেছিলেন।',
    ),
  ],
  'health-018': [
    VerbExample(
      'She received treatment at the district hospital.',
      'সে জেলা হাসপাতালে চিকিৎসা পেয়েছে।',
    ),
    VerbExample(
      'Free treatment helped many poor patients.',
      'বিনামূল্যে চিকিৎসা অনেক গরিব রোগীকে সাহায্য করেছে।',
    ),
    VerbExample(
      'The treatment will continue for one month.',
      'চিকিৎসা এক মাস চলবে।',
    ),
    VerbExample(
      'Good treatment needs correct diagnosis first.',
      'ভালো চিকিৎসার জন্য প্রথমে সঠিক রোগ নির্ণয় প্রয়োজন।',
    ),
  ],
  'health-019': [
    VerbExample(
      'We pray for her quick recovery.',
      'আমরা তার দ্রুত সুস্থতার জন্য প্রার্থনা করি।',
    ),
    VerbExample(
      'Good food speeds up recovery after illness.',
      'ভালো খাবার অসুস্থতার পর সুস্থতা ত্বরান্বিত করে।',
    ),
    VerbExample(
      'His recovery surprised the doctors happily.',
      'তার সুস্থতা চিকিৎসকদের আনন্দের সঙ্গে অবাক করেছিল।',
    ),
    VerbExample(
      'Rest is essential for full recovery.',
      'সম্পূর্ণ সুস্থতার জন্য বিশ্রাম অপরিহার্য।',
    ),
  ],
  'health-020': [
    VerbExample(
      'The surgery was successful yesterday morning.',
      'গতকাল সকালে অস্ত্রোপচার সফল হয়েছিল।',
    ),
    VerbExample(
      'He is resting after eye surgery.',
      'চোখের অস্ত্রোপচারের পর সে বিশ্রাম নিচ্ছে।',
    ),
    VerbExample(
      'Doctors prepared the patient for surgery.',
      'চিকিৎসকরা রোগীকে অস্ত্রোপচারের জন্য প্রস্তুত করেছেন।',
    ),
    VerbExample(
      'Surgery can remove the harmful growth.',
      'অস্ত্রোপচার ক্ষতিকর বৃদ্ধি অপসারণ করতে পারে।',
    ),
  ],
  'health-021': [
    VerbExample(
      'He missed the match due to injury.',
      'আঘাতের কারণে সে ম্যাচটি খেলতে পারেনি।',
    ),
    VerbExample(
      'Wear a helmet to avoid head injury.',
      'মাথার আঘাত এড়াতে হেলমেট পরুন।',
    ),
    VerbExample(
      'The injury healed within two weeks.',
      'আঘাতটি দুই সপ্তাহের মধ্যে সেরে গিয়েছিল।',
    ),
    VerbExample(
      'She got a leg injury while playing.',
      'খেলার সময় সে পায়ে আঘাত পেয়েছিল।',
    ),
  ],
  'health-022': [
    VerbExample(
      'The nurse bandaged the wound carefully.',
      'সেবিকা যত্নসহকারে ক্ষতটি বেঁধে দিয়েছেন।',
    ),
    VerbExample(
      'Keep the wound dry and clean.',
      'ক্ষতটি শুকনো ও পরিষ্কার রাখুন।',
    ),
    VerbExample(
      'His wound stopped bleeding after pressure.',
      'চাপ দেওয়ার পর তার ক্ষত থেকে রক্ত পড়া বন্ধ হয়েছিল।',
    ),
    VerbExample(
      'A deep wound may need stitches.',
      'গভীর ক্ষতে সেলাই লাগতে পারে।',
    ),
  ],
  'health-023': [
    VerbExample(
      'Wash hands to prevent infection.',
      'সংক্রমণ প্রতিরোধে হাত ধুয়ে নিন।',
    ),
    VerbExample(
      'The doctor gave antibiotics for the infection.',
      'চিকিৎসক সংক্রমণের জন্য অ্যান্টিবায়োটিক দিয়েছেন।',
    ),
    VerbExample(
      'Ear infection causes pain in children.',
      'কানের সংক্রমণ শিশুদের ব্যথা ঘটায়।',
    ),
    VerbExample(
      'Clean water reduces infection in villages.',
      'পরিষ্কার পানি গ্রামে সংক্রমণ কমায়।',
    ),
  ],
  'health-024': [
    VerbExample(
      'This virus spreads through coughing and sneezing.',
      'এই ভাইরাস কাশি ও হাঁচির মাধ্যমে ছড়ায়।',
    ),
    VerbExample(
      'Scientists study the virus in laboratories.',
      'বিজ্ঞানীরা গবেষণাগারে ভাইরাসটি নিয়ে গবেষণা করেন।',
    ),
    VerbExample(
      'A vaccine can protect against some viruses.',
      'টিকা কিছু ভাইরাস থেকে রক্ষা করতে পারে।',
    ),
    VerbExample(
      'The flu virus changes every year.',
      'ফ্লু ভাইরাস প্রতি বছর বদলায়।',
    ),
  ],
  'health-025': [
    VerbExample(
      'Some bacteria help us digest food.',
      'কিছু ব্যাকটেরিয়া আমাদের খাবার হজমে সাহায্য করে।',
    ),
    VerbExample(
      'Boiling water kills harmful bacteria.',
      'পানি ফোটালে ক্ষতিকর ব্যাকটেরিয়া মারা যায়।',
    ),
    VerbExample(
      'Bacteria grow fast in warm food.',
      'গরম খাবারে ব্যাকটেরিয়া দ্রুত বাড়ে।',
    ),
    VerbExample(
      'Soap removes bacteria from our hands.',
      'সাবান আমাদের হাত থেকে ব্যাকটেরিয়া দূর করে।',
    ),
  ],
  'health-026': [
    VerbExample(
      'The baby received a vaccine today.',
      'শিশুটি আজ টিকা পেয়েছে।',
    ),
    VerbExample(
      'Vaccines protect children from dangerous diseases.',
      'টিকা শিশুদের বিপজ্জনক রোগ থেকে রক্ষা করে।',
    ),
    VerbExample(
      'Please keep the vaccine card safe.',
      'অনুগ্রহ করে টিকার কার্ডটি নিরাপদে রাখুন।',
    ),
    VerbExample(
      'Health workers give vaccines in villages.',
      'স্বাস্থ্যকর্মীরা গ্রামে টিকা দেন।',
    ),
  ],
  'health-027': [
    VerbExample(
      'Walking improves both health and mood.',
      'হাঁটা স্বাস্থ্য ও মন দুটোই ভালো করে।',
    ),
    VerbExample(
      'She cares about her family\'s health.',
      'সে তার পরিবারের স্বাস্থ্যের যত্ন নেয়।',
    ),
    VerbExample(
      'Poor health affects studies and work.',
      'খারাপ স্বাস্থ্য পড়াশোনা ও কাজকে প্রভাবিত করে।',
    ),
    VerbExample(
      'Regular checkups protect our health.',
      'নিয়মিত পরীক্ষা আমাদের স্বাস্থ্য রক্ষা করে।',
    ),
  ],
  'health-032': [
    VerbExample(
      'Morning exercise keeps me fresh all day.',
      'সকালের ব্যায়াম আমাকে সারাদিন সতেজ রাখে।',
    ),
    VerbExample(
      'Children need exercise through play daily.',
      'শিশুদের প্রতিদিন খেলার মাধ্যমে ব্যায়াম প্রয়োজন।',
    ),
    VerbExample(
      'Swimming is a good exercise for everyone.',
      'সাঁতার সবার জন্য ভালো ব্যায়াম।',
    ),
    VerbExample(
      'He does light exercise after dinner.',
      'সে রাতের খাবারের পর হালকা ব্যায়াম করে।',
    ),
  ],
  'health-033': [
    VerbExample(
      'Her diet includes fish, rice and vegetables.',
      'তার খাদ্যাভ্যাসে মাছ, ভাত ও সবজি আছে।',
    ),
    VerbExample(
      'Too much sugar is bad in any diet.',
      'যেকোনো খাদ্যাভ্যাসে অতিরিক্ত চিনি খারাপ।',
    ),
    VerbExample(
      'A healthy diet gives energy for work.',
      'স্বাস্থ্যকর খাদ্যাভ্যাস কাজের শক্তি দেয়।',
    ),
    VerbExample(
      'Doctors advised a low-salt diet for him.',
      'চিকিৎসকরা তার জন্য কম লবণের খাদ্যাভ্যাসের পরামর্শ দিয়েছেন।',
    ),
  ],
  'health-034': [
    VerbExample(
      'Children need nutrition for brain development.',
      'মস্তিষ্কের বিকাশের জন্য শিশুদের পুষ্টি প্রয়োজন।',
    ),
    VerbExample(
      'Eggs and milk provide good nutrition.',
      'ডিম ও দুধ ভালো পুষ্টি দেয়।',
    ),
    VerbExample(
      'Poor nutrition makes children weak.',
      'খারাপ পুষ্টি শিশুদের দুর্বল করে।',
    ),
    VerbExample(
      'Schools teach nutrition to young students.',
      'স্কুলে ছোট শিক্ষার্থীদের পুষ্টি শেখানো হয়।',
    ),
  ],
  'health-035': [
    VerbExample(
      'Vitamin D comes from morning sunlight.',
      'ভিটামিন ডি সকালের সূর্যালোক থেকে আসে।',
    ),
    VerbExample(
      'Oranges are rich in vitamin C.',
      'কমলায় প্রচুর ভিটামিন সি থাকে।',
    ),
    VerbExample(
      'Each vitamin has a special role.',
      'প্রতিটি ভিটামিনের একটি বিশেষ ভূমিকা আছে।',
    ),
    VerbExample(
      'She takes a vitamin tablet every day.',
      'সে প্রতিদিন একটি ভিটামিন ট্যাবলেট খায়।',
    ),
  ],
  'health-036': [
    VerbExample(
      'Take some rest after a long journey.',
      'দীর্ঘ ভ্রমণের পর কিছুটা বিশ্রাম নিন।',
    ),
    VerbExample(
      'A short rest refreshed the workers.',
      'সংক্ষিপ্ত বিশ্রাম শ্রমিকদের সতেজ করেছিল।',
    ),
    VerbExample(
      'Sunday is a day of rest for us.',
      'রবিবার আমাদের বিশ্রামের দিন।',
    ),
    VerbExample(
      'The patient needs bed rest this week.',
      'রোগীর এই সপ্তাহে বিছানায় বিশ্রাম প্রয়োজন।',
    ),
  ],
  'health-044': [
    VerbExample(
      'The doctor wrote a prescription for fever.',
      'চিকিৎসক জ্বরের জন্য একটি ব্যবস্থাপত্র লিখেছেন।',
    ),
    VerbExample(
      'Please read the prescription before buying medicine.',
      'ওষুধ কেনার আগে অনুগ্রহ করে ব্যবস্থাপত্রটি পড়ুন।',
    ),
    VerbExample(
      'She kept the prescription in her bag.',
      'সে ব্যবস্থাপত্রটি তার ব্যাগে রেখেছিল।',
    ),
    VerbExample(
      'This prescription is valid for one month.',
      'এই ব্যবস্থাপত্রটি এক মাসের জন্য বৈধ।',
    ),
  ],
  'health-045': [
    VerbExample(
      'The pharmacy near our house opens early.',
      'আমাদের বাড়ির কাছের ফার্মেসি ভোরে খোলে।',
    ),
    VerbExample(
      'She works at a pharmacy in town.',
      'সে শহরের একটি ফার্মেসিতে কাজ করে।',
    ),
    VerbExample(
      'Please ask the pharmacy for this medicine.',
      'অনুগ্রহ করে ফার্মেসিতে এই ওষুধটি চান।',
    ),
    VerbExample(
      'A good pharmacy keeps medicines properly stored.',
      'ভালো ফার্মেসি ওষুধ যথাযথভাবে সংরক্ষণ করে।',
    ),
  ],
  'health-046': [
    VerbExample(
      'Stay calm during any emergency at home.',
      'বাড়িতে যেকোনো জরুরি অবস্থায় শান্ত থাকুন।',
    ),
    VerbExample(
      'Keep emergency numbers saved in your phone.',
      'আপনার ফোনে জরুরি নম্বর সংরক্ষণ করে রাখুন।',
    ),
    VerbExample(
      'The hospital has an emergency department.',
      'হাসপাতালে একটি জরুরি বিভাগ আছে।',
    ),
    VerbExample(
      'Fire is an emergency that needs quick action.',
      'আগুন একটি জরুরি অবস্থা যাতে দ্রুত ব্যবস্থা প্রয়োজন।',
    ),
  ],
  'health-047': [
    VerbExample(
      'Call an ambulance if someone is seriously ill.',
      'কেউ গুরুতর অসুস্থ হলে অ্যাম্বুলেন্স ডাকুন।',
    ),
    VerbExample(
      'The ambulance carried the patient to hospital.',
      'অ্যাম্বুলেন্সটি রোগীকে হাসপাতালে নিয়ে গিয়েছিল।',
    ),
    VerbExample(
      'Please give way to an ambulance.',
      'অনুগ্রহ করে অ্যাম্বুলেন্সকে পথ দিন।',
    ),
    VerbExample(
      'Our village needs an ambulance service.',
      'আমাদের গ্রামে অ্যাম্বুলেন্স সেবা প্রয়োজন।',
    ),
  ],
  'health-048': [
    VerbExample(
      'She visited the clinic for a checkup.',
      'সে পরীক্ষার জন্য ক্লিনিকে গিয়েছিল।',
    ),
    VerbExample(
      'The village clinic gives free vaccines.',
      'গ্রামের ক্লিনিক বিনামূল্যে টিকা দেয়।',
    ),
    VerbExample(
      'Doctors at the clinic are very kind.',
      'ক্লিনিকের চিকিৎসকরা খুব দয়ালু।',
    ),
    VerbExample(
      'Please register at the clinic desk first.',
      'অনুগ্রহ করে প্রথমে ক্লিনিকের ডেস্কে নিবন্ধন করুন।',
    ),
  ],
  'health-049': [
    VerbExample(
      'Seafood allergy makes her skin itchy.',
      'সামুদ্রিক খাবারে অ্যালার্জিতে তার ত্বকে চুলকানি হয়।',
    ),
    VerbExample(
      'Please tell the doctor about any allergy.',
      'অনুগ্রহ করে চিকিৎসককে যেকোনো অ্যালার্জির কথা বলুন।',
    ),
    VerbExample(
      'Pollen allergy increases in spring season.',
      'বসন্তকালে পরাগে অ্যালার্জি বাড়ে।',
    ),
    VerbExample(
      'Medicine helped control his allergy quickly.',
      'ওষুধ তার অ্যালার্জি দ্রুত নিয়ন্ত্রণে সাহায্য করেছে।',
    ),
  ],
  'health-050': [
    VerbExample(
      'Regular walking helps control diabetes well.',
      'নিয়মিত হাঁটা ডায়াবেটিস ভালোভাবে নিয়ন্ত্রণে সাহায্য করে।',
    ),
    VerbExample(
      'People with diabetes should eat less sugar.',
      'ডায়াবেটিস রোগীদের কম চিনি খাওয়া উচিত।',
    ),
    VerbExample(
      'My grandfather has diabetes for ten years.',
      'আমার দাদার দশ বছর ধরে ডায়াবেটিস আছে।',
    ),
    VerbExample(
      'Early testing can detect diabetes sooner.',
      'শুরুতেই পরীক্ষা করলে ডায়াবেটিস আগে ধরা পড়তে পারে।',
    ),
  ],
  'health-051': [
    VerbExample(
      'Exam pressure makes students nervous sometimes.',
      'পরীক্ষার চাপ কখনো কখনো শিক্ষার্থীদের উদ্বিগ্ন করে।',
    ),
    VerbExample(
      'Water pressure is low in our building.',
      'আমাদের ভবনে পানির চাপ কম।',
    ),
    VerbExample(
      'Do not put pressure on the wound.',
      'ক্ষতের উপর চাপ দেবেন না।',
    ),
    VerbExample(
      'High blood pressure can harm the heart.',
      'উচ্চ রক্তচাপ হৃদয়ের ক্ষতি করতে পারে।',
    ),
  ],
  'health-052': [
    VerbExample(
      'Room temperature feels comfortable today.',
      'আজ ঘরের তাপমাত্রা আরামদায়ক লাগছে।',
    ),
    VerbExample(
      'The temperature drops at night in winter.',
      'শীতকালে রাতে তাপমাত্রা কমে যায়।',
    ),
    VerbExample(
      'Please measure the baby\'s temperature now.',
      'অনুগ্রহ করে এখন শিশুটির তাপমাত্রা মাপুন।',
    ),
    VerbExample(
      'High temperature can damage phone batteries.',
      'উচ্চ তাপমাত্রা ফোনের ব্যাটারি নষ্ট করতে পারে।',
    ),
  ],
  'health-053': [
    VerbExample(
      'Her weight increased after the holidays.',
      'ছুটির পর তার ওজন বেড়েছে।',
    ),
    VerbExample(
      'Please check the weight of this bag.',
      'অনুগ্রহ করে এই ব্যাগের ওজন দেখুন।',
    ),
    VerbExample(
      'Healthy food helps maintain proper weight.',
      'স্বাস্থ্যকর খাবার সঠিক ওজন বজায় রাখতে সাহায্য করে।',
    ),
    VerbExample(
      'The baby\'s weight is normal now.',
      'শিশুটির ওজন এখন স্বাভাবিক।',
    ),
  ],
  'health-055': [
    VerbExample(
      'Hand hygiene is important before eating.',
      'খাওয়ার আগে হাতের স্বাস্থ্যবিধি গুরুত্বপূর্ণ।',
    ),
    VerbExample(
      'Schools teach hygiene to young children.',
      'স্কুলে ছোট শিশুদের স্বাস্থ্যবিধি শেখানো হয়।',
    ),
    VerbExample(
      'Poor hygiene spreads stomach diseases quickly.',
      'খারাপ স্বাস্থ্যবিধি পেটের রোগ দ্রুত ছড়ায়।',
    ),
    VerbExample(
      'Kitchen hygiene keeps family food safe.',
      'রান্নাঘরের স্বাস্থ্যবিধি পরিবারের খাবার নিরাপদ রাখে।',
    ),
  ],
  'health-056': [
    VerbExample(
      'His breath smelled of mint after brushing.',
      'দাঁত মাজার পর তার নিঃশ্বাসে পুদিনার গন্ধ ছিল।',
    ),
    VerbExample(
      'She held her breath under water briefly.',
      'সে পানির নিচে সংক্ষেপে নিঃশ্বাস ধরে রেখেছিল।',
    ),
    VerbExample(
      'Cold air made my breath visible.',
      'ঠান্ডা বাতাসে আমার নিঃশ্বাস দেখা যাচ্ছিল।',
    ),
    VerbExample(
      'Slow breath calms the mind during stress.',
      'ধীর নিঃশ্বাস মানসিক চাপের সময় মন শান্ত করে।',
    ),
  ],
  'business-001': [
    VerbExample(
      'Her business sells clothes online across Bangladesh.',
      'তার ব্যবসা সারা বাংলাদেশে অনলাইনে পোশাক বিক্রি করে।',
    ),
    VerbExample(
      'Good planning helps a business grow.',
      'ভালো পরিকল্পনা ব্যবসা বাড়তে সাহায্য করে।',
    ),
    VerbExample(
      'He learned business from his father.',
      'সে তার বাবার কাছ থেকে ব্যবসা শিখেছে।',
    ),
    VerbExample(
      'Small businesses create jobs in villages.',
      'ছোট ব্যবসা গ্রামে কর্মসংস্থান সৃষ্টি করে।',
    ),
  ],
  'business-002': [
    VerbExample(
      'She joined a software company last year.',
      'সে গত বছর একটি সফটওয়্যার কোম্পানিতে যোগ দিয়েছে।',
    ),
    VerbExample(
      'The company opened a branch in Chattogram.',
      'কোম্পানিটি চট্টগ্রামে একটি শাখা খুলেছে।',
    ),
    VerbExample(
      'Our company values honesty and teamwork.',
      'আমাদের কোম্পানি সততা ও দলগত কাজকে মূল্য দেয়।',
    ),
    VerbExample(
      'A big company employs thousands of people.',
      'একটি বড় কোম্পানি হাজার হাজার মানুষকে নিয়োগ দেয়।',
    ),
  ],
  'business-003': [
    VerbExample(
      'Our office is near the bus stand.',
      'আমাদের অফিস বাসস্ট্যান্ডের কাছে।',
    ),
    VerbExample(
      'Please come to the office at nine.',
      'অনুগ্রহ করে নয়টায় অফিসে আসুন।',
    ),
    VerbExample(
      'She decorated her office with plants.',
      'সে তার অফিস গাছ দিয়ে সাজিয়েছে।',
    ),
    VerbExample(
      'The office closes early on Friday.',
      'শুক্রবারে অফিস তাড়াতাড়ি বন্ধ হয়।',
    ),
  ],
  'business-004': [
    VerbExample(
      'A new employee joined our team today.',
      'আজ একজন নতুন কর্মচারী আমাদের দলে যোগ দিয়েছেন।',
    ),
    VerbExample(
      'The company trained every employee carefully.',
      'কোম্পানিটি প্রতিটি কর্মচারীকে যত্নসহকারে প্রশিক্ষণ দিয়েছে।',
    ),
    VerbExample('Employees get a holiday on Eid.', 'ঈদে কর্মচারীরা ছুটি পান।'),
    VerbExample(
      'She is a hardworking and honest employee.',
      'সে একজন পরিশ্রমী ও সৎ কর্মচারী।',
    ),
  ],
  'business-005': [
    VerbExample(
      'The employer paid salaries before Eid.',
      'নিয়োগকর্তা ঈদের আগে বেতন দিয়েছেন।',
    ),
    VerbExample(
      'Every employer should ensure worker safety.',
      'প্রতিটি নিয়োগকর্তার শ্রমিকের নিরাপত্তা নিশ্চিত করা উচিত।',
    ),
    VerbExample(
      'Her employer allowed leave for family reasons.',
      'তার নিয়োগকর্তা পারিবারিক কারণে ছুটি দিয়েছেন।',
    ),
    VerbExample(
      'A responsible employer listens to employees.',
      'দায়িত্বশীল নিয়োগকর্তা কর্মচারীদের কথা শোনেন।',
    ),
  ],
  'business-006': [
    VerbExample(
      'Our manager holds a meeting every Monday.',
      'আমাদের ব্যবস্থাপক প্রতি সোমবার সভা করেন।',
    ),
    VerbExample(
      'She became manager after five years.',
      'পাঁচ বছর পর সে ব্যবস্থাপক হয়েছে।',
    ),
    VerbExample(
      'Please inform the manager about the problem.',
      'অনুগ্রহ করে সমস্যাটি সম্পর্কে ব্যবস্থাপককে জানান।',
    ),
    VerbExample(
      'A good manager guides the whole team.',
      'একজন ভালো ব্যবস্থাপক পুরো দলকে পথ দেখান।',
    ),
  ],
  'business-007': [
    VerbExample(
      'Factory workers wear safety gloves daily.',
      'কারখানার শ্রমিকরা প্রতিদিন নিরাপত্তা গ্লাভস পরেন।',
    ),
    VerbExample(
      'The worker repaired the road quickly.',
      'শ্রমিকটি দ্রুত রাস্তা মেরামত করেছেন।',
    ),
    VerbExample(
      'Garment workers support Bangladesh\'s economy greatly.',
      'পোশাক শ্রমিকরা বাংলাদেশের অর্থনীতিকে অনেক সহায়তা করেন।',
    ),
    VerbExample(
      'Every worker needs rest and fair wages.',
      'প্রতিটি শ্রমিকের বিশ্রাম ও ন্যায্য মজুরি প্রয়োজন।',
    ),
  ],
  'business-008': [
    VerbExample(
      'Her salary helps support her family.',
      'তার বেতন তার পরিবারকে সহায়তা করতে সাহায্য করে।',
    ),
    VerbExample(
      'The company increased salary this year.',
      'কোম্পানিটি এ বছর বেতন বাড়িয়েছে।',
    ),
    VerbExample(
      'Please check your salary in the bank account.',
      'অনুগ্রহ করে ব্যাংক অ্যাকাউন্টে আপনার বেতন দেখুন।',
    ),
    VerbExample(
      'A good salary attracts skilled workers.',
      'ভালো বেতন দক্ষ শ্রমিকদের আকৃষ্ট করে।',
    ),
  ],
  'business-009': [
    VerbExample(
      'Daily wage workers gather near the market.',
      'দৈনিক মজুরির শ্রমিকরা বাজারের কাছে জড়ো হন।',
    ),
    VerbExample(
      'The wage increased after long discussion.',
      'দীর্ঘ আলোচনার পর মজুরি বেড়েছে।',
    ),
    VerbExample(
      'He earns a wage by repairing rickshaws.',
      'সে রিকশা মেরামত করে মজুরি আয় করে।',
    ),
    VerbExample(
      'Fair wage improves workers\' family life.',
      'ন্যায্য মজুরি শ্রমিকদের পারিবারিক জীবন উন্নত করে।',
    ),
  ],
  'business-010': [
    VerbExample(
      'Farmers\' income depends on good harvests.',
      'কৃষকদের আয় ভালো ফসলের উপর নির্ভর করে।',
    ),
    VerbExample(
      'She saves part of her income monthly.',
      'সে প্রতি মাসে তার আয়ের একটি অংশ সঞ্চয় করে।',
    ),
    VerbExample(
      'Extra income helped pay school fees.',
      'অতিরিক্ত আয় স্কুলের ফি দিতে সাহায্য করেছে।',
    ),
    VerbExample(
      'His income comes from a small shop.',
      'তার আয় একটি ছোট দোকান থেকে আসে।',
    ),
  ],
  'business-011': [
    VerbExample(
      'Profit increased during the Eid season.',
      'ঈদের মৌসুমে লাভ বেড়েছে।',
    ),
    VerbExample(
      'He shared the profit with his partners.',
      'সে তার অংশীদারদের সঙ্গে লাভ ভাগ করেছে।',
    ),
    VerbExample(
      'Honest business brings long-term profit.',
      'সৎ ব্যবসা দীর্ঘমেয়াদি লাভ আনে।',
    ),
    VerbExample(
      'The farmer made profit selling vegetables.',
      'কৃষক সবজি বিক্রি করে লাভ করেছেন।',
    ),
  ],
  'business-012': [
    VerbExample(
      'Flood caused a heavy loss to farmers.',
      'বন্যা কৃষকদের ভারী ক্ষতি করেছে।',
    ),
    VerbExample(
      'The shop reduced loss by cutting costs.',
      'দোকানটি খরচ কমিয়ে ক্ষতি হ্রাস করেছে।',
    ),
    VerbExample(
      'He accepted the loss and started again.',
      'সে ক্ষতি মেনে নিয়ে আবার শুরু করেছে।',
    ),
    VerbExample(
      'Careless storage can cause product loss.',
      'অসতর্ক সংরক্ষণে পণ্যের ক্ষতি হতে পারে।',
    ),
  ],
  'business-013': [
    VerbExample(
      'Transport cost rose due to fuel prices.',
      'জ্বালানির দামের কারণে পরিবহন খরচ বেড়েছে।',
    ),
    VerbExample(
      'Please calculate the cost of materials.',
      'অনুগ্রহ করে উপকরণের খরচ হিসাব করুন।',
    ),
    VerbExample(
      'Low cost products attract many buyers.',
      'কম খরচের পণ্য অনেক ক্রেতাকে আকৃষ্ট করে।',
    ),
    VerbExample(
      'The cost of living is rising in Dhaka.',
      'ঢাকায় জীবনযাত্রার খরচ বাড়ছে।',
    ),
  ],
  'business-014': [
    VerbExample(
      'A happy customer returns to the shop.',
      'খুশি ক্রেতা দোকানে ফিরে আসেন।',
    ),
    VerbExample(
      'Please listen carefully to the customer.',
      'অনুগ্রহ করে ক্রেতার কথা মনোযোগ দিয়ে শুনুন।',
    ),
    VerbExample(
      'Customers complained about late delivery yesterday.',
      'ক্রেতারা গতকাল দেরিতে ডেলিভারির অভিযোগ করেছেন।',
    ),
    VerbExample(
      'Good behaviour wins customer trust quickly.',
      'ভালো আচরণ দ্রুত ক্রেতার আস্থা অর্জন করে।',
    ),
  ],
  'business-015': [
    VerbExample(
      'The lawyer met his client in court.',
      'আইনজীবী আদালতে তার মক্কেলের সঙ্গে দেখা করেছেন।',
    ),
    VerbExample(
      'Our client approved the design yesterday.',
      'আমাদের মক্কেল গতকাল নকশাটি অনুমোদন করেছেন।',
    ),
    VerbExample(
      'Please call the client about payment.',
      'অনুগ্রহ করে পেমেন্ট সম্পর্কে মক্কেলকে ফোন করুন।',
    ),
    VerbExample(
      'A satisfied client recommends our service.',
      'সন্তুষ্ট মক্কেল আমাদের সেবার সুপারিশ করেন।',
    ),
  ],
  'business-016': [
    VerbExample(
      'Farmers sell fresh products in local markets.',
      'কৃষকরা স্থানীয় বাজারে তাজা পণ্য বিক্রি করেন।',
    ),
    VerbExample(
      'Please check the product quality before buying.',
      'কেনার আগে অনুগ্রহ করে পণ্যের মান দেখুন।',
    ),
    VerbExample(
      'Our new product launched last month.',
      'আমাদের নতুন পণ্য গত মাসে চালু হয়েছে।',
    ),
    VerbExample(
      'A useful product solves people\'s problems.',
      'উপকারী পণ্য মানুষের সমস্যা সমাধান করে।',
    ),
  ],
  'business-017': [
    VerbExample(
      'Bus service is frequent in Dhaka city.',
      'ঢাকা শহরে বাস সেবা ঘন ঘন পাওয়া যায়।',
    ),
    VerbExample(
      'The hotel service was polite and quick.',
      'হোটেলের সেবা ভদ্র ও দ্রুত ছিল।',
    ),
    VerbExample(
      'Mobile banking service helps village people.',
      'মোবাইল ব্যাংকিং সেবা গ্রামের মানুষকে সাহায্য করে।',
    ),
    VerbExample(
      'Please rate our service after delivery.',
      'ডেলিভারির পর অনুগ্রহ করে আমাদের সেবার মূল্যায়ন করুন।',
    ),
  ],
  'business-018': [
    VerbExample(
      'Garment trade earns foreign money for Bangladesh.',
      'পোশাক বাণিজ্য বাংলাদেশের জন্য বৈদেশিক অর্থ আনে।',
    ),
    VerbExample(
      'Trade between villages and cities is growing.',
      'গ্রাম ও শহরের মধ্যে বাণিজ্য বাড়ছে।',
    ),
    VerbExample(
      'He studied trade and commerce at university.',
      'সে বিশ্ববিদ্যালয়ে বাণিজ্য নিয়ে পড়াশোনা করেছে।',
    ),
    VerbExample(
      'Fair trade protects small farmers\' rights.',
      'ন্যায্য বাণিজ্য ছোট কৃষকদের অধিকার রক্ষা করে।',
    ),
  ],
  'business-022': [
    VerbExample(
      'Investment in education benefits future generations.',
      'শিক্ষায় বিনিয়োগ ভবিষ্যৎ প্রজন্মকে উপকৃত করে।',
    ),
    VerbExample(
      'She made a small investment in shares.',
      'সে শেয়ারে ছোট বিনিয়োগ করেছে।',
    ),
    VerbExample(
      'Safe investment needs careful research first.',
      'নিরাপদ বিনিয়োগের জন্য প্রথমে সতর্ক গবেষণা প্রয়োজন।',
    ),
    VerbExample(
      'The factory investment created many jobs.',
      'কারখানায় বিনিয়োগ অনেক কর্মসংস্থান সৃষ্টি করেছে।',
    ),
  ],
  'business-023': [
    VerbExample(
      'The bank opens at ten in the morning.',
      'ব্যাংক সকাল দশটায় খোলে।',
    ),
    VerbExample(
      'He opened a bank account for savings.',
      'সে সঞ্চয়ের জন্য একটি ব্যাংক অ্যাকাউন্ট খুলেছে।',
    ),
    VerbExample(
      'Please queue properly inside the bank.',
      'অনুগ্রহ করে ব্যাংকের ভিতরে ঠিকভাবে লাইনে দাঁড়ান।',
    ),
    VerbExample(
      'Mobile banking reduces visits to the bank.',
      'মোবাইল ব্যাংকিং ব্যাংকে যাওয়া কমায়।',
    ),
  ],
  'business-024': [
    VerbExample(
      'Farmers take loans before planting season.',
      'রোপণের মৌসুমের আগে কৃষকরা ঋণ নেন।',
    ),
    VerbExample(
      'Please repay the loan on time.',
      'অনুগ্রহ করে সময়মতো ঋণ পরিশোধ করুন।',
    ),
    VerbExample(
      'A small loan helped her start business.',
      'ছোট ঋণ তাকে ব্যবসা শুরু করতে সাহায্য করেছে।',
    ),
    VerbExample(
      'Bank loan interest can be high.',
      'ব্যাংক ঋণের সুদ বেশি হতে পারে।',
    ),
  ],
  'business-025': [
    VerbExample(
      'Income tax supports schools and hospitals.',
      'আয়কর স্কুল ও হাসপাতালকে সহায়তা করে।',
    ),
    VerbExample(
      'Please file your tax before the deadline.',
      'শেষ সময়ের আগে অনুগ্রহ করে আপনার কর জমা দিন।',
    ),
    VerbExample(
      'Shop owners pay tax to the government.',
      'দোকান মালিকরা সরকারকে কর দেন।',
    ),
    VerbExample(
      'Tax money builds roads and bridges.',
      'করের অর্থে রাস্তা ও সেতু তৈরি হয়।',
    ),
  ],
  'business-026': [
    VerbExample(
      'A family budget controls monthly spending well.',
      'পারিবারিক বাজেট মাসিক খরচ ভালোভাবে নিয়ন্ত্রণ করে।',
    ),
    VerbExample(
      'Please follow the budget during shopping.',
      'কেনাকাটার সময় অনুগ্রহ করে বাজেট মেনে চলুন।',
    ),
    VerbExample(
      'The school budget includes books and repairs.',
      'স্কুলের বাজেটে বই ও মেরামত অন্তর্ভুক্ত আছে।',
    ),
    VerbExample(
      'Our travel budget is ten thousand taka.',
      'আমাদের ভ্রমণ বাজেট দশ হাজার টাকা।',
    ),
  ],
  'business-027': [
    VerbExample(
      'Please read the contract before signing it.',
      'স্বাক্ষর করার আগে অনুগ্রহ করে চুক্তিটি পড়ুন।',
    ),
    VerbExample(
      'The contract lasts for two years.',
      'চুক্তিটি দুই বছর স্থায়ী হবে।',
    ),
    VerbExample(
      'Both companies honoured the contract fully.',
      'উভয় কোম্পানি চুক্তিটি সম্পূর্ণভাবে মেনেছে।',
    ),
    VerbExample(
      'A written contract prevents future disputes.',
      'লিখিত চুক্তি ভবিষ্যৎ বিরোধ প্রতিরোধ করে।',
    ),
  ],
  'business-028': [
    VerbExample(
      'They made an agreement to share costs.',
      'তারা খরচ ভাগ করার সমঝোতা করেছে।',
    ),
    VerbExample(
      'Please respect the agreement between partners.',
      'অনুগ্রহ করে অংশীদারদের মধ্যকার সমঝোতা সম্মান করুন।',
    ),
    VerbExample(
      'The agreement was signed in presence of witnesses.',
      'সাক্ষীদের উপস্থিতিতে সমঝোতাটি স্বাক্ষরিত হয়েছিল।',
    ),
    VerbExample(
      'A clear agreement builds business trust.',
      'স্পষ্ট সমঝোতা ব্যবসায়িক আস্থা তৈরি করে।',
    ),
  ],
  'business-029': [
    VerbExample(
      'Parents attended a meeting at school.',
      'অভিভাবকরা স্কুলে একটি সভায় যোগ দিয়েছেন।',
    ),
    VerbExample(
      'The meeting discussed flood relief plans.',
      'সভায় বন্যা ত্রাণ পরিকল্পনা নিয়ে আলোচনা হয়েছে।',
    ),
    VerbExample(
      'Please arrive early for the meeting.',
      'অনুগ্রহ করে সভার জন্য তাড়াতাড়ি আসুন।',
    ),
    VerbExample(
      'Our weekly meeting ends before lunch.',
      'আমাদের সাপ্তাহিক সভা দুপুরের খাবারের আগে শেষ হয়।',
    ),
  ],
  'business-030': [
    VerbExample(
      'Students completed a science project together.',
      'শিক্ষার্থীরা একসঙ্গে একটি বিজ্ঞান প্রকল্প শেষ করেছে।',
    ),
    VerbExample(
      'The road project will help village farmers.',
      'রাস্তা প্রকল্পটি গ্রামের কৃষকদের সাহায্য করবে।',
    ),
    VerbExample(
      'Please update the project progress every Friday.',
      'অনুগ্রহ করে প্রতি শুক্রবার প্রকল্পের অগ্রগতি জানান।',
    ),
    VerbExample(
      'A careful plan makes any project successful.',
      'সতর্ক পরিকল্পনা যেকোনো প্রকল্প সফল করে।',
    ),
  ],
  'business-031': [
    VerbExample(
      'The application deadline is next Sunday.',
      'আবেদনের শেষ সময়সীমা আগামী রবিবার।',
    ),
    VerbExample(
      'She submitted homework before the deadline.',
      'সে শেষ সময়সীমার আগে বাড়ির কাজ জমা দিয়েছে।',
    ),
    VerbExample(
      'Missing the deadline may cancel your chance.',
      'শেষ সময়সীমা মিস করলে আপনার সুযোগ বাতিল হতে পারে।',
    ),
    VerbExample(
      'Please note the deadline in your diary.',
      'অনুগ্রহ করে আপনার ডায়েরিতে শেষ সময়সীমা লিখে রাখুন।',
    ),
  ],
  'business-032': [
    VerbExample(
      'The weather report warned of heavy rain.',
      'আবহাওয়া প্রতিবেদনে ভারী বৃষ্টির সতর্কতা দেওয়া হয়েছে।',
    ),
    VerbExample(
      'Please prepare a report on sales.',
      'অনুগ্রহ করে বিক্রির উপর একটি প্রতিবেদন তৈরি করুন।',
    ),
    VerbExample(
      'Her report helped managers decide quickly.',
      'তার প্রতিবেদন ব্যবস্থাপকদের দ্রুত সিদ্ধান্ত নিতে সাহায্য করেছে।',
    ),
    VerbExample(
      'We read the annual report at office.',
      'আমরা অফিসে বার্ষিক প্রতিবেদন পড়েছি।',
    ),
  ],
  'business-033': [
    VerbExample(
      'Keep important documents in a safe place.',
      'গুরুত্বপূর্ণ নথি নিরাপদ জায়গায় রাখুন।',
    ),
    VerbExample(
      'Please attach the document to your email.',
      'অনুগ্রহ করে আপনার ইমেইলের সঙ্গে নথিটি সংযুক্ত করুন।',
    ),
    VerbExample(
      'The document proves his land ownership.',
      'নথিটি তার জমির মালিকানা প্রমাণ করে।',
    ),
    VerbExample(
      'She photocopied the document for admission.',
      'সে ভর্তির জন্য নথিটির ফটোকপি করেছে।',
    ),
  ],
  'business-034': [
    VerbExample(
      'She prepared well for the job interview.',
      'সে চাকরির সাক্ষাৎকারের জন্য ভালোভাবে প্রস্তুতি নিয়েছে।',
    ),
    VerbExample(
      'The interview will be held tomorrow morning.',
      'সাক্ষাৎকারটি আগামীকাল সকালে অনুষ্ঠিত হবে।',
    ),
    VerbExample(
      'Please dress neatly for the interview.',
      'অনুগ্রহ করে সাক্ষাৎকারের জন্য পরিপাটি পোশাক পরুন।',
    ),
    VerbExample(
      'A journalist took his interview after victory.',
      'জয়ের পর একজন সাংবাদিক তার সাক্ষাৎকার নিয়েছেন।',
    ),
  ],
  'business-035': [
    VerbExample(
      'Teaching experience helps her manage classes.',
      'শিক্ষকতার অভিজ্ঞতা তাকে ক্লাস পরিচালনায় সাহায্য করে।',
    ),
    VerbExample(
      'Travel experience broadens our knowledge greatly.',
      'ভ্রমণের অভিজ্ঞতা আমাদের জ্ঞান অনেক বাড়ায়।',
    ),
    VerbExample(
      'He has ten years of farming experience.',
      'তার দশ বছরের কৃষিকাজের অভিজ্ঞতা আছে।',
    ),
    VerbExample(
      'Share your experience with new students.',
      'নতুন শিক্ষার্থীদের সঙ্গে আপনার অভিজ্ঞতা ভাগ করুন।',
    ),
  ],
  'business-036': [
    VerbExample(
      'Teachers received training on new curriculum.',
      'শিক্ষকরা নতুন পাঠ্যক্রমের উপর প্রশিক্ষণ পেয়েছেন।',
    ),
    VerbExample(
      'Computer training improves job opportunities greatly.',
      'কম্পিউটার প্রশিক্ষণ চাকরির সুযোগ অনেক বাড়ায়।',
    ),
    VerbExample(
      'She completed sewing training last month.',
      'সে গত মাসে সেলাই প্রশিক্ষণ শেষ করেছে।',
    ),
    VerbExample(
      'Regular training keeps workers skilled and safe.',
      'নিয়মিত প্রশিক্ষণ শ্রমিকদের দক্ষ ও নিরাপদ রাখে।',
    ),
  ],
  'business-037': [
    VerbExample(
      'Hard work earned him a promotion.',
      'কঠোর পরিশ্রম তাকে পদোন্নতি এনে দিয়েছে।',
    ),
    VerbExample(
      'The promotion increased her salary and responsibility.',
      'পদোন্নতিতে তার বেতন ও দায়িত্ব বেড়েছে।',
    ),
    VerbExample(
      'Please congratulate her on the promotion.',
      'অনুগ্রহ করে পদোন্নতির জন্য তাকে অভিনন্দন জানান।',
    ),
    VerbExample(
      'Promotion should depend on skill and honesty.',
      'পদোন্নতি দক্ষতা ও সততার উপর নির্ভর করা উচিত।',
    ),
  ],
  'business-042': [
    VerbExample(
      'A reliable supplier ensures timely goods delivery.',
      'নির্ভরযোগ্য সরবরাহকারী সময়মতো পণ্য সরবরাহ নিশ্চিত করেন।',
    ),
    VerbExample(
      'Please pay the supplier after checking goods.',
      'পণ্য পরীক্ষা করার পর অনুগ্রহ করে সরবরাহকারীকে অর্থ দিন।',
    ),
    VerbExample(
      'Local suppliers provide vegetables to restaurants.',
      'স্থানীয় সরবরাহকারীরা রেস্তোরাঁয় সবজি সরবরাহ করেন।',
    ),
    VerbExample(
      'The supplier raised prices this month.',
      'সরবরাহকারী এ মাসে দাম বাড়িয়েছেন।',
    ),
  ],
  'business-043': [
    VerbExample(
      'Home delivery saves time for busy families.',
      'হোম ডেলিভারি ব্যস্ত পরিবারের সময় বাঁচায়।',
    ),
    VerbExample(
      'The delivery arrived before noon today.',
      'ডেলিভারিটি আজ দুপুরের আগে পৌঁছেছে।',
    ),
    VerbExample(
      'Please check the parcel upon delivery.',
      'ডেলিভারির সময় অনুগ্রহ করে পার্সেলটি পরীক্ষা করুন।',
    ),
    VerbExample(
      'Fast delivery makes online customers happy.',
      'দ্রুত ডেলিভারি অনলাইন ক্রেতাদের খুশি করে।',
    ),
  ],
  'business-044': [
    VerbExample(
      'Please confirm my order by phone.',
      'অনুগ্রহ করে ফোনে আমার অর্ডার নিশ্চিত করুন।',
    ),
    VerbExample(
      'She placed an order for school books.',
      'সে স্কুলের বইয়ের জন্য অর্ডার দিয়েছে।',
    ),
    VerbExample(
      'The order will arrive within two days.',
      'অর্ডারটি দুই দিনের মধ্যে পৌঁছবে।',
    ),
    VerbExample(
      'Keep the order receipt for future reference.',
      'ভবিষ্যতের জন্য অর্ডারের রসিদ রাখুন।',
    ),
  ],
  'business-045': [
    VerbExample(
      'A colorful advertisement caught children\'s attention.',
      'একটি রঙিন বিজ্ঞাপন শিশুদের মনোযোগ আকৃষ্ট করেছে।',
    ),
    VerbExample(
      'Please do not trust every advertisement blindly.',
      'অনুগ্রহ করে প্রতিটি বিজ্ঞাপন অন্ধভাবে বিশ্বাস করবেন না।',
    ),
    VerbExample(
      'Online advertisements reach customers very quickly.',
      'অনলাইন বিজ্ঞাপন ক্রেতাদের কাছে খুব দ্রুত পৌঁছায়।',
    ),
    VerbExample(
      'The newspaper advertisement announced a job vacancy.',
      'সংবাদপত্রের বিজ্ঞাপনে চাকরির শূন্যপদ ঘোষণা করা হয়েছে।',
    ),
  ],
  'business-046': [
    VerbExample(
      'Customers trust a brand with good quality.',
      'ক্রেতারা ভালো মানের ব্র্যান্ডকে বিশ্বাস করেন।',
    ),
    VerbExample(
      'She built her own clothing brand slowly.',
      'সে ধীরে ধীরে তার নিজের পোশাকের ব্র্যান্ড তৈরি করেছে।',
    ),
    VerbExample(
      'A famous brand may charge higher prices.',
      'বিখ্যাত ব্র্যান্ড বেশি দাম নিতে পারে।',
    ),
    VerbExample(
      'Please choose a brand known for durability.',
      'অনুগ্রহ করে স্থায়িত্বের জন্য পরিচিত ব্র্যান্ড বেছে নিন।',
    ),
  ],
  'business-049': [
    VerbExample(
      'Please send the invoice by email today.',
      'অনুগ্রহ করে আজ ইমেইলে চালানটি পাঠান।',
    ),
    VerbExample(
      'The invoice shows total price with tax.',
      'চালানে করসহ মোট দাম দেখানো হয়েছে।',
    ),
    VerbExample(
      'She paid the invoice through mobile banking.',
      'সে মোবাইল ব্যাংকিংয়ের মাধ্যমে চালান পরিশোধ করেছে।',
    ),
    VerbExample(
      'Keep every invoice for business records.',
      'ব্যবসায়িক রেকর্ডের জন্য প্রতিটি চালান রাখুন।',
    ),
  ],
  // ---- pronoun ----
  'pronoun-001': [
    VerbExample('I live in a small village.', 'আমি একটি ছোট গ্রামে থাকি।'),
    VerbExample('I drink tea every morning.', 'আমি প্রতিদিন সকালে চা পান করি।'),
    VerbExample(
      'I can speak Bangla and English.',
      'আমি বাংলা ও ইংরেজি বলতে পারি।',
    ),
    VerbExample(
      'I will help you tomorrow.',
      'আমি আগামীকাল তোমাকে সাহায্য করব।',
    ),
  ],
  'pronoun-002': [
    VerbExample('You look very happy today.', 'আজ তোমাকে খুব খুশি দেখাচ্ছে।'),
    VerbExample('You should drink more water.', 'তোমার আরও পানি পান করা উচিত।'),
    VerbExample('You speak English very well.', 'তুমি খুব ভালো ইংরেজি বলো।'),
    VerbExample('Can you open the window?', 'তুমি কি জানালাটি খুলতে পারবে?'),
  ],
  'pronoun-003': [
    VerbExample('He works in a bank.', 'সে একটি ব্যাংকে কাজ করে।'),
    VerbExample('He is my elder brother.', 'সে আমার বড় ভাই।'),
    VerbExample('He bought a new bicycle.', 'সে একটি নতুন সাইকেল কিনেছে।'),
    VerbExample(
      'He speaks slowly and clearly.',
      'সে ধীরে ও স্পষ্টভাবে কথা বলে।',
    ),
  ],
  'pronoun-004': [
    VerbExample(
      'She cooks rice for dinner.',
      'সে রাতের খাবারের জন্য ভাত রান্না করে।',
    ),
    VerbExample('She is a good teacher.', 'সে একজন ভালো শিক্ষিকা।'),
    VerbExample(
      'She went to the market yesterday.',
      'সে গতকাল বাজারে গিয়েছিল।',
    ),
    VerbExample('She sings very sweetly.', 'সে খুব মিষ্টি করে গান গায়।'),
  ],
  'pronoun-005': [
    VerbExample('It is raining outside now.', 'এখন বাইরে বৃষ্টি হচ্ছে।'),
    VerbExample(
      'It looks like a small cat.',
      'এটি দেখতে একটি ছোট বিড়ালের মতো।',
    ),
    VerbExample('It costs five hundred taka.', 'এটির দাম পাঁচশ টাকা।'),
    VerbExample('It was very hot yesterday.', 'গতকাল খুব গরম ছিল।'),
  ],
  'pronoun-006': [
    VerbExample('We eat lunch at noon.', 'আমরা দুপুরে খাবার খাই।'),
    VerbExample('We are good friends.', 'আমরা ভালো বন্ধু।'),
    VerbExample(
      'We visited the river last week.',
      'আমরা গত সপ্তাহে নদী দেখতে গিয়েছিলাম।',
    ),
    VerbExample(
      'We must keep our room clean.',
      'আমাদের অবশ্যই আমাদের ঘর পরিষ্কার রাখতে হবে।',
    ),
  ],
  'pronoun-007': [
    VerbExample('They play cricket in the field.', 'তারা মাঠে ক্রিকেট খেলে।'),
    VerbExample('They are coming home tonight.', 'তারা আজ রাতে বাড়ি আসছে।'),
    VerbExample('They speak Bangla at home.', 'তারা বাড়িতে বাংলা বলে।'),
    VerbExample(
      'They helped the old man.',
      'তারা বৃদ্ধ লোকটিকে সাহায্য করেছিল।',
    ),
  ],
  'pronoun-008': [
    VerbExample(
      'My mother loves me very much.',
      'আমার মা আমাকে খুব ভালোবাসেন।',
    ),
    VerbExample('Please give me some water.', 'দয়া করে আমাকে কিছু পানি দাও।'),
    VerbExample(
      'Can you hear me clearly?',
      'তুমি কি আমার কথা স্পষ্ট শুনতে পাচ্ছ?',
    ),
    VerbExample(
      'Wait for me at the gate.',
      'গেটের কাছে আমার জন্য অপেক্ষা করো।',
    ),
  ],
  'pronoun-009': [
    VerbExample('I know him very well.', 'আমি তাকে খুব ভালোভাবে চিনি।'),
    VerbExample('Please call him now.', 'দয়া করে এখন তাকে ফোন করো।'),
    VerbExample('She gave him a nice book.', 'সে তাকে একটি সুন্দর বই দিল।'),
    VerbExample(
      'We waited for him for an hour.',
      'আমরা এক ঘণ্টা তার জন্য অপেক্ষা করেছিলাম।',
    ),
  ],
  'pronoun-010': [
    VerbExample('I met her at school.', 'আমি স্কুলে তার সাথে দেখা করেছিলাম।'),
    VerbExample('Please tell her the news.', 'দয়া করে তাকে খবরটি বলো।'),
    VerbExample(
      'He helped her carry the bag.',
      'সে তাকে ব্যাগটি বহন করতে সাহায্য করল।',
    ),
    VerbExample('Do you know her name?', 'তুমি কি তার নাম জানো?'),
  ],
  'pronoun-011': [
    VerbExample(
      'Please join us for lunch.',
      'দয়া করে দুপুরের খাবারে আমাদের সাথে যোগ দাও।',
    ),
    VerbExample(
      'My father took us to the zoo.',
      'আমার বাবা আমাদের চিড়িয়াখানায় নিয়ে গিয়েছিলেন।',
    ),
    VerbExample(
      'Can you help us today?',
      'তুমি কি আজ আমাদের সাহায্য করতে পারবে?',
    ),
    VerbExample('She told us a funny story.', 'সে আমাদের একটি মজার গল্প বলল।'),
  ],
  'pronoun-012': [
    VerbExample('I saw them near the river.', 'আমি তাদের নদীর কাছে দেখেছিলাম।'),
    VerbExample('Please ask them to sit down.', 'দয়া করে তাদের বসতে বলো।'),
    VerbExample('We gave them some mangoes.', 'আমরা তাদের কিছু আম দিলাম।'),
    VerbExample('Do you know them well?', 'তুমি কি তাদের ভালোভাবে চেনো?'),
  ],
  'pronoun-013': [
    VerbExample(
      'My mother cooks delicious food.',
      'আমার মা সুস্বাদু খাবার রান্না করেন।',
    ),
    VerbExample('My school is near my house.', 'আমার স্কুল আমার বাড়ির কাছে।'),
    VerbExample('I love my country very much.', 'আমি আমার দেশকে খুব ভালোবাসি।'),
    VerbExample('My brother plays football well.', 'আমার ভাই ভালো ফুটবল খেলে।'),
  ],
  'pronoun-014': [
    VerbExample(
      'Your dress looks very beautiful.',
      'তোমার পোশাকটি খুব সুন্দর দেখাচ্ছে।',
    ),
    VerbExample('Is this your pen?', 'এটি কি তোমার কলম?'),
    VerbExample('Your mother is very kind.', 'তোমার মা খুব দয়ালু।'),
    VerbExample(
      'Please wash your hands first.',
      'দয়া করে আগে তোমার হাত ধুয়ে নাও।',
    ),
  ],
  'pronoun-015': [
    VerbExample('His house is near the river.', 'তার বাড়ি নদীর কাছে।'),
    VerbExample('His sister is a teacher.', 'তার বোন একজন শিক্ষিকা।'),
    VerbExample('I like his new shirt.', 'আমি তার নতুন শার্টটি পছন্দ করি।'),
    VerbExample('His voice is very sweet.', 'তার কণ্ঠ খুব মিষ্টি।'),
  ],
  'pronoun-016': [
    VerbExample('The blue bag is mine.', 'নীল ব্যাগটি আমার।'),
    VerbExample('Is this book mine or yours?', 'এই বইটি আমার নাকি তোমার?'),
    VerbExample('That small house is mine.', 'ওই ছোট বাড়িটি আমার।'),
    VerbExample(
      'Your pen is black, but mine is blue.',
      'তোমার কলম কালো, কিন্তু আমারটি নীল।',
    ),
  ],
  'pronoun-017': [
    VerbExample('The green notebook is yours.', 'সবুজ খাতাটি তোমার।'),
    VerbExample('Is that bicycle yours?', 'ওই সাইকেলটি কি তোমার?'),
    VerbExample(
      'My room is small, but yours is big.',
      'আমার ঘর ছোট, কিন্তু তোমারটি বড়।',
    ),
    VerbExample('This seat is yours.', 'এই আসনটি তোমার।'),
  ],
  'pronoun-018': [
    VerbExample('The white bag is hers.', 'সাদা ব্যাগটি তার।'),
    VerbExample('Is this umbrella hers?', 'এই ছাতাটি কি তার?'),
    VerbExample(
      'My phone is old, but hers is new.',
      'আমার ফোন পুরনো, কিন্তু তারটি নতুন।',
    ),
    VerbExample('That pretty dress is hers.', 'ওই সুন্দর পোশাকটি তার।'),
  ],
  'pronoun-019': [
    VerbExample('The big field is ours.', 'বড় মাঠটি আমাদের।'),
    VerbExample('Is this garden ours?', 'এই বাগানটি কি আমাদের?'),
    VerbExample(
      'Their school is far, but ours is near.',
      'তাদের স্কুল দূরে, কিন্তু আমাদেরটি কাছে।',
    ),
    VerbExample('This beautiful country is ours.', 'এই সুন্দর দেশটি আমাদের।'),
  ],
  'pronoun-020': [
    VerbExample('The yellow house is theirs.', 'হলুদ বাড়িটি তাদের।'),
    VerbExample('Is that car theirs?', 'ওই গাড়িটি কি তাদের?'),
    VerbExample(
      'Our team won, but theirs lost.',
      'আমাদের দল জিতেছে, কিন্তু তাদেরটি হেরেছে।',
    ),
    VerbExample('These books are theirs.', 'এই বইগুলো তাদের।'),
  ],
  'pronoun-021': [
    VerbExample('I cooked the rice myself.', 'আমি নিজেই ভাত রান্না করেছি।'),
    VerbExample(
      'I hurt myself while running.',
      'দৌড়াতে গিয়ে আমি নিজে আঘাত পেয়েছি।',
    ),
    VerbExample(
      'I can finish this work myself.',
      'আমি নিজেই এই কাজটি শেষ করতে পারি।',
    ),
    VerbExample(
      'I looked at myself in the mirror.',
      'আমি আয়নায় নিজেকে দেখলাম।',
    ),
  ],
  'pronoun-022': [
    VerbExample(
      'You should believe in yourself.',
      'তোমার নিজের ওপর বিশ্বাস রাখা উচিত।',
    ),
    VerbExample(
      'Did you cook this yourself?',
      'তুমি কি নিজেই এটি রান্না করেছ?',
    ),
    VerbExample(
      'Please introduce yourself to the class.',
      'দয়া করে ক্লাসের কাছে নিজের পরিচয় দাও।',
    ),
    VerbExample(
      'You must protect yourself from the rain.',
      'বৃষ্টি থেকে তোমাকে নিজেকে রক্ষা করতে হবে।',
    ),
  ],
  'pronoun-023': [
    VerbExample('He taught himself English.', 'সে নিজেই ইংরেজি শিখেছে।'),
    VerbExample(
      'He looked at himself in the mirror.',
      'সে আয়নায় নিজেকে দেখল।',
    ),
    VerbExample(
      'He blamed himself for the mistake.',
      'সে ভুলের জন্য নিজেকে দোষ দিল।',
    ),
    VerbExample('He finished the work himself.', 'সে নিজেই কাজটি শেষ করল।'),
  ],
  'pronoun-024': [
    VerbExample('She taught herself to swim.', 'সে নিজেই সাঁতার শিখেছে।'),
    VerbExample(
      'She looked at herself in the mirror.',
      'সে আয়নায় নিজেকে দেখল।',
    ),
    VerbExample('She finished the work herself.', 'সে নিজেই কাজটি শেষ করল।'),
    VerbExample(
      'She blamed herself for being late.',
      'দেরি হওয়ার জন্য সে নিজেকে দোষ দিল।',
    ),
  ],
  'pronoun-025': [
    VerbExample('The door opened by itself.', 'দরজাটি নিজে নিজেই খুলে গেল।'),
    VerbExample(
      'The machine stopped by itself.',
      'যন্ত্রটি নিজে নিজেই বন্ধ হয়ে গেল।',
    ),
    VerbExample(
      'The dog hurt itself yesterday.',
      'কুকুরটি গতকাল নিজে আঘাত পেয়েছিল।',
    ),
    VerbExample(
      'The light turned off by itself.',
      'বাতিটি নিজে নিজেই নিভে গেল।',
    ),
  ],
  'pronoun-026': [
    VerbExample(
      'We cooked the food ourselves.',
      'আমরা নিজেরাই খাবার রান্না করেছি।',
    ),
    VerbExample(
      'We should take care of ourselves.',
      'আমাদের নিজেদের যত্ন নেওয়া উচিত।',
    ),
    VerbExample(
      'We built this house ourselves.',
      'আমরা নিজেরাই এই বাড়িটি বানিয়েছি।',
    ),
    VerbExample(
      'We introduced ourselves to the teacher.',
      'আমরা শিক্ষকের কাছে নিজেদের পরিচয় দিলাম।',
    ),
  ],
  'pronoun-027': [
    VerbExample(
      'You should take care of yourselves.',
      'তোমাদের নিজেদের যত্ন নেওয়া উচিত।',
    ),
    VerbExample(
      'Did you cook this yourselves?',
      'তোমরা কি নিজেরাই এটি রান্না করেছ?',
    ),
    VerbExample(
      'Please introduce yourselves to the class.',
      'দয়া করে ক্লাসের কাছে নিজেদের পরিচয় দাও।',
    ),
    VerbExample(
      'You can finish this work yourselves.',
      'তোমরা নিজেরাই এই কাজটি শেষ করতে পারো।',
    ),
  ],
  'pronoun-028': [
    VerbExample(
      'They taught themselves English.',
      'তারা নিজেরাই ইংরেজি শিখেছে।',
    ),
    VerbExample(
      'They blamed themselves for the mistake.',
      'তারা ভুলের জন্য নিজেদের দোষ দিল।',
    ),
    VerbExample(
      'They cooked the food themselves.',
      'তারা নিজেরাই খাবার রান্না করল।',
    ),
    VerbExample(
      'They should take care of themselves.',
      'তাদের নিজেদের যত্ন নেওয়া উচিত।',
    ),
  ],
  'pronoun-029': [
    VerbExample('This is my favourite book.', 'এটি আমার প্রিয় বই।'),
    VerbExample('This looks very nice.', 'এটি দেখতে খুব সুন্দর।'),
    VerbExample('I like this very much.', 'আমি এটি খুব পছন্দ করি।'),
    VerbExample('This is a mango tree.', 'এটি একটি আম গাছ।'),
  ],
  'pronoun-030': [
    VerbExample('That is my father\'s house.', 'ওটি আমার বাবার বাড়ি।'),
    VerbExample('That looks very old.', 'ওটি দেখতে খুব পুরনো।'),
    VerbExample('I want that, not this.', 'আমি ওটি চাই, এটি নয়।'),
    VerbExample('That was a happy day.', 'ওটি ছিল একটি খুশির দিন।'),
  ],
  'pronoun-031': [
    VerbExample('These are fresh mangoes.', 'এগুলো তাজা আম।'),
    VerbExample('These look very beautiful.', 'এগুলো দেখতে খুব সুন্দর।'),
    VerbExample('I bought these yesterday.', 'আমি গতকাল এগুলো কিনেছি।'),
    VerbExample('These are my friends.', 'এরা আমার বন্ধু।'),
  ],
  'pronoun-032': [
    VerbExample('Those are tall trees.', 'ওগুলো লম্বা গাছ।'),
    VerbExample('Those look very sweet.', 'ওগুলো দেখতে খুব মিষ্টি লাগছে।'),
    VerbExample('I want those, please.', 'দয়া করে আমি ওগুলো চাই।'),
    VerbExample('Those were happy days.', 'ওগুলো ছিল খুশির দিন।'),
  ],
  'pronoun-033': [
    VerbExample('Who is knocking at the door?', 'কে দরজায় কড়া নাড়ছে?'),
    VerbExample(
      'Who cooked this delicious food?',
      'কে এই সুস্বাদু খাবার রান্না করেছে?',
    ),
    VerbExample('Do you know who she is?', 'তুমি কি জানো সে কে?'),
    VerbExample('Who will help me today?', 'আজ কে আমাকে সাহায্য করবে?'),
  ],
  'pronoun-034': [
    VerbExample('Whom should I call now?', 'এখন আমি কাকে ফোন করব?'),
    VerbExample(
      'Whom did she invite to dinner?',
      'সে রাতের খাবারে কাকে দাওয়াত দিয়েছিল?',
    ),
    VerbExample('To whom did you give the book?', 'তুমি বইটি কাকে দিয়েছিলে?'),
    VerbExample('Whom are you waiting for?', 'তুমি কার জন্য অপেক্ষা করছ?'),
  ],
  'pronoun-035': [
    VerbExample('Whose phone is ringing?', 'কার ফোন বাজছে?'),
    VerbExample('Whose house is that?', 'ওই বাড়িটি কার?'),
    VerbExample('Do you know whose pen this is?', 'তুমি কি জানো এই কলমটি কার?'),
    VerbExample('Whose turn is it now?', 'এখন কার পালা?'),
  ],
  'pronoun-036': [
    VerbExample('Which book do you want?', 'তুমি কোন বইটি চাও?'),
    VerbExample('Which is your favourite colour?', 'তোমার প্রিয় রঙ কোনটি?'),
    VerbExample(
      'Which road goes to the school?',
      'কোন রাস্তাটি স্কুলের দিকে গেছে?',
    ),
    VerbExample(
      'Tell me which one you like.',
      'আমাকে বলো তুমি কোনটি পছন্দ করো।',
    ),
  ],
  'pronoun-037': [
    VerbExample('What are you doing now?', 'তুমি এখন কী করছ?'),
    VerbExample('What do you want to eat?', 'তুমি কী খেতে চাও?'),
    VerbExample('What happened yesterday?', 'গতকাল কী হয়েছিল?'),
    VerbExample('Tell me what you need.', 'আমাকে বলো তোমার কী প্রয়োজন।'),
  ],
  'pronoun-038': [
    VerbExample(
      'Someone called you this morning.',
      'কেউ একজন আজ সকালে তোমাকে ফোন করেছিল।',
    ),
    VerbExample('Someone is waiting outside.', 'কেউ একজন বাইরে অপেক্ষা করছে।'),
    VerbExample(
      'I need someone to help me.',
      'আমাকে সাহায্য করার জন্য কাউকে প্রয়োজন।',
    ),
    VerbExample('Someone took my pen.', 'কেউ একজন আমার কলম নিয়েছে।'),
  ],
  'pronoun-039': [
    VerbExample(
      'Somebody is standing at the gate.',
      'কেউ গেটের কাছে দাঁড়িয়ে আছে।',
    ),
    VerbExample('Somebody called my name.', 'কেউ আমার নাম ধরে ডাকল।'),
    VerbExample('I heard somebody singing.', 'আমি কাউকে গান গাইতে শুনলাম।'),
    VerbExample(
      'Somebody will help you soon.',
      'শীঘ্রই কেউ তোমাকে সাহায্য করবে।',
    ),
  ],
  'pronoun-040': [
    VerbExample('Can anyone open this door?', 'কেউ কি এই দরজাটি খুলতে পারবে?'),
    VerbExample(
      'Anyone may join our team.',
      'যে কেউ আমাদের দলে যোগ দিতে পারে।',
    ),
    VerbExample('I did not see anyone there.', 'আমি সেখানে কাউকে দেখিনি।'),
    VerbExample('Does anyone know the answer?', 'কেউ কি উত্তরটি জানে?'),
  ],
  'pronoun-041': [
    VerbExample('Can anybody hear me?', 'কেউ কি আমার কথা শুনতে পাচ্ছে?'),
    VerbExample('Anybody may ask a question.', 'যে কেউ প্রশ্ন করতে পারে।'),
    VerbExample(
      'I did not meet anybody yesterday.',
      'আমি গতকাল কারো সাথে দেখা করিনি।',
    ),
    VerbExample('Does anybody have a pen?', 'কারো কাছে কি কলম আছে?'),
  ],
  'pronoun-042': [
    VerbExample(
      'Everyone is present in class today.',
      'আজ ক্লাসে সবাই উপস্থিত আছে।',
    ),
    VerbExample(
      'Everyone should drink clean water.',
      'সবার পরিষ্কার পানি পান করা উচিত।',
    ),
    VerbExample(
      'I thanked everyone for their help.',
      'আমি তাদের সাহায্যের জন্য সবাইকে ধন্যবাদ দিলাম।',
    ),
    VerbExample('Everyone was happy at the picnic.', 'পিকনিকে সবাই খুশি ছিল।'),
  ],
  'pronoun-043': [
    VerbExample('Everybody enjoyed the story.', 'সবাই গল্পটি উপভোগ করল।'),
    VerbExample('Everybody should work hard.', 'সবার কঠোর পরিশ্রম করা উচিত।'),
    VerbExample(
      'I know everybody in this village.',
      'আমি এই গ্রামের সবাইকে চিনি।',
    ),
    VerbExample(
      'Everybody was ready to go.',
      'সবাই যাওয়ার জন্য প্রস্তুত ছিল।',
    ),
  ],
  'pronoun-044': [
    VerbExample(
      'Nobody answered my question.',
      'কেউ আমার প্রশ্নের উত্তর দেয়নি।',
    ),
    VerbExample('Nobody knows the truth.', 'কেউ সত্যটি জানে না।'),
    VerbExample('I saw nobody on the road.', 'আমি রাস্তায় কাউকে দেখিনি।'),
    VerbExample('Nobody should waste water.', 'কারো পানি নষ্ট করা উচিত নয়।'),
  ],
  'pronoun-045': [
    VerbExample(
      'Something is wrong with my phone.',
      'আমার ফোনে কিছু সমস্যা আছে।',
    ),
    VerbExample('I heard something outside.', 'আমি বাইরে কিছু শুনলাম।'),
    VerbExample(
      'Please give me something to drink.',
      'দয়া করে আমাকে পান করার জন্য কিছু দাও।',
    ),
    VerbExample('Something fell from the table.', 'টেবিল থেকে কিছু পড়ে গেল।'),
  ],
  'pronoun-046': [
    VerbExample(
      'I cannot see anything in the dark.',
      'অন্ধকারে আমি কিছুই দেখতে পাচ্ছি না।',
    ),
    VerbExample('Do you need anything else?', 'তোমার আর কিছু প্রয়োজন কি?'),
    VerbExample(
      'Anything is possible with hard work.',
      'কঠোর পরিশ্রমে সবকিছুই সম্ভব।',
    ),
    VerbExample('I did not buy anything yesterday.', 'আমি গতকাল কিছুই কিনিনি।'),
  ],
  'pronoun-047': [
    VerbExample(
      'Everything looks beautiful today.',
      'আজ সবকিছু সুন্দর দেখাচ্ছে।',
    ),
    VerbExample(
      'I remember everything you said.',
      'তুমি যা বলেছ আমি সবকিছু মনে রেখেছি।',
    ),
    VerbExample(
      'Everything will be fine soon.',
      'শীঘ্রই সবকিছু ঠিক হয়ে যাবে।',
    ),
    VerbExample('She told me everything.', 'সে আমাকে সবকিছু বলল।'),
  ],
  'pronoun-048': [
    VerbExample(
      'Nothing is impossible with hard work.',
      'কঠোর পরিশ্রমে কিছুই অসম্ভব নয়।',
    ),
    VerbExample('I have nothing to say.', 'আমার বলার কিছুই নেই।'),
    VerbExample('Nothing happened yesterday.', 'গতকাল কিছুই ঘটেনি।'),
    VerbExample('There is nothing on the table.', 'টেবিলের ওপর কিছুই নেই।'),
  ],
  'pronoun-049': [
    VerbExample(
      'Each of us has a dream.',
      'আমাদের প্রত্যেকের একটি স্বপ্ন আছে।',
    ),
    VerbExample('Each boy got a mango.', 'প্রত্যেক ছেলে একটি আম পেল।'),
    VerbExample(
      'I gave each student a pen.',
      'আমি প্রত্যেক ছাত্রকে একটি কলম দিলাম।',
    ),
    VerbExample('Each day is a new chance.', 'প্রতিটি দিন একটি নতুন সুযোগ।'),
  ],
  'pronoun-050': [
    VerbExample(
      'Either of these roads leads home.',
      'এই রাস্তাগুলোর যেকোনো একটি বাড়ির দিকে গেছে।',
    ),
    VerbExample('You may sit on either side.', 'তুমি যেকোনো পাশে বসতে পারো।'),
    VerbExample(
      'Either answer is acceptable.',
      'যেকোনো একটি উত্তরই গ্রহণযোগ্য।',
    ),
    VerbExample(
      'Either of them can help you.',
      'তাদের যেকোনো একজন তোমাকে সাহায্য করতে পারে।',
    ),
  ],
  'pronoun-051': [
    VerbExample('Neither of them came yesterday.', 'তাদের কেউই গতকাল আসেনি।'),
    VerbExample(
      'Neither road is safe at night.',
      'রাতে কোনো রাস্তাই নিরাপদ নয়।',
    ),
    VerbExample(
      'Neither of us knows the answer.',
      'আমাদের কেউই উত্তরটি জানে না।',
    ),
    VerbExample('Neither book is mine.', 'কোনো বইই আমার নয়।'),
  ],
  'pronoun-052': [
    VerbExample('Both of them are my friends.', 'তারা দুজনই আমার বন্ধু।'),
    VerbExample('Both roads are very long.', 'দুটি রাস্তাই খুব লম্বা।'),
    VerbExample(
      'I like both mangoes and bananas.',
      'আমি আম ও কলা দুটোই পছন্দ করি।',
    ),
    VerbExample('Both of us were happy.', 'আমরা দুজনই খুশি ছিলাম।'),
  ],
  'pronoun-053': [
    VerbExample(
      'All of us love our country.',
      'আমরা সবাই আমাদের দেশকে ভালোবাসি।',
    ),
    VerbExample('All the mangoes are ripe.', 'সব আম পাকা।'),
    VerbExample('I ate all the rice.', 'আমি সব ভাত খেয়েছি।'),
    VerbExample('All are welcome here.', 'এখানে সবাইকে স্বাগতম।'),
  ],
  'pronoun-054': [
    VerbExample(
      'Some of my friends live in Dhaka.',
      'আমার কিছু বন্ধু ঢাকায় থাকে।',
    ),
    VerbExample('Please give me some rice.', 'দয়া করে আমাকে কিছু ভাত দাও।'),
    VerbExample('Some of the mangoes are sweet.', 'কিছু আম মিষ্টি।'),
    VerbExample('I bought some books yesterday.', 'আমি গতকাল কিছু বই কিনেছি।'),
  ],
  'pronoun-055': [
    VerbExample('Do you have any money?', 'তোমার কাছে কি কোনো টাকা আছে?'),
    VerbExample('I do not have any brothers.', 'আমার কোনো ভাই নেই।'),
    VerbExample('Is there any water in the bottle?', 'বোতলে কি কোনো পানি আছে?'),
    VerbExample(
      'You may take any book you like.',
      'তুমি পছন্দের যেকোনো বই নিতে পারো।',
    ),
  ],
  'pronoun-056': [
    VerbExample('None of us knew the answer.', 'আমাদের কেউই উত্তরটি জানত না।'),
    VerbExample('None of the mangoes are ripe.', 'আমগুলোর কোনোটিই পাকা নয়।'),
    VerbExample(
      'None of my friends came today.',
      'আমার বন্ধুদের কেউই আজ আসেনি।',
    ),
    VerbExample('None of this is your fault.', 'এর কোনোটিই তোমার দোষ নয়।'),
  ],
  'pronoun-057': [
    VerbExample('I need another pen.', 'আমার আরেকটি কলম প্রয়োজন।'),
    VerbExample(
      'Please show me another dress.',
      'দয়া করে আমাকে আরেকটি পোশাক দেখাও।',
    ),
    VerbExample(
      'Another student joined our class.',
      'আরেকজন ছাত্র আমাদের ক্লাসে যোগ দিল।',
    ),
    VerbExample('Can I have another mango?', 'আমি কি আরেকটি আম পেতে পারি?'),
  ],
  'pronoun-058': [
    VerbExample(
      'Others may not agree with you.',
      'অন্যরা তোমার সাথে একমত নাও হতে পারে।',
    ),
    VerbExample('We should help others.', 'আমাদের অন্যদের সাহায্য করা উচিত।'),
    VerbExample(
      'Some students went home, but others stayed.',
      'কিছু ছাত্র বাড়ি গেল, কিন্তু অন্যরা থেকে গেল।',
    ),
    VerbExample('Be kind to others.', 'অন্যদের প্রতি দয়ালু হও।'),
  ],
  'pronoun-059': [
    VerbExample(
      'One must work hard to succeed.',
      'সফল হতে হলে মানুষকে কঠোর পরিশ্রম করতে হয়।',
    ),
    VerbExample(
      'One of my friends is a doctor.',
      'আমার বন্ধুদের একজন ডাক্তার।',
    ),
    VerbExample(
      'I bought a red pen and a blue one.',
      'আমি একটি লাল কলম ও একটি নীল কলম কিনেছি।',
    ),
    VerbExample(
      'One should always help others.',
      'মানুষের সবসময় অন্যদের সাহায্য করা উচিত।',
    ),
  ],
  // ---- adjective ----
  'daily-051': [
    VerbExample('The children are happy today.', 'শিশুরা আজ খুশি।'),
    VerbExample('I feel happy when I see you.', 'তোমাকে দেখলে আমি খুশি হই।'),
    VerbExample('She gave me a happy smile.', 'সে আমাকে একটি খুশির হাসি দিল।'),
    VerbExample(
      'We had a happy time together.',
      'আমরা একসাথে খুশির সময় কাটিয়েছি।',
    ),
  ],
  'daily-052': [
    VerbExample('The sad boy sat alone.', 'মন খারাপ ছেলেটি একা বসেছিল।'),
    VerbExample('She felt sad after the news.', 'খবরটি শুনে তার মন খারাপ হলো।'),
    VerbExample('Why do you look so sad?', 'তোমাকে এত মন খারাপ দেখাচ্ছে কেন?'),
    VerbExample('It was a sad story.', 'এটি ছিল একটি দুঃখের গল্প।'),
  ],
  'daily-053': [
    VerbExample(
      'The tired farmer sat under a tree.',
      'ক্লান্ত কৃষকটি একটি গাছের নিচে বসলেন।',
    ),
    VerbExample(
      'She feels tired after cooking.',
      'রান্না করার পর সে ক্লান্ত বোধ করে।',
    ),
    VerbExample(
      'My legs are tired from walking.',
      'হাঁটার কারণে আমার পা ক্লান্ত।',
    ),
    VerbExample(
      'He went to bed early because he was tired.',
      'ক্লান্ত থাকায় সে তাড়াতাড়ি ঘুমাতে গেল।',
    ),
  ],
  'daily-054': [
    VerbExample(
      'I am busy with my homework.',
      'আমি আমার বাড়ির কাজ নিয়ে ব্যস্ত আছি।',
    ),
    VerbExample(
      'The busy market was full of people.',
      'ব্যস্ত বাজারটি মানুষে ভরা ছিল।',
    ),
    VerbExample(
      'She is too busy to talk now.',
      'সে এখন কথা বলার জন্য খুব ব্যস্ত।',
    ),
    VerbExample('My father had a busy day.', 'আমার বাবার দিনটি ব্যস্ত ছিল।'),
  ],
  'daily-055': [
    VerbExample('This water is clean and safe.', 'এই পানি পরিষ্কার ও নিরাপদ।'),
    VerbExample('She wore a clean dress.', 'সে একটি পরিষ্কার পোশাক পরেছিল।'),
    VerbExample(
      'Our classroom is clean today.',
      'আমাদের শ্রেণিকক্ষ আজ পরিষ্কার।',
    ),
    VerbExample(
      'Please keep the kitchen clean.',
      'দয়া করে রান্নাঘরটি পরিষ্কার রাখো।',
    ),
  ],
  'food-048': [
    VerbExample(
      'The hungry children ate rice quickly.',
      'ক্ষুধার্ত শিশুরা দ্রুত ভাত খেল।',
    ),
    VerbExample('Are you hungry now?', 'তোমার কি এখন ক্ষুধা লেগেছে?'),
    VerbExample(
      'I am hungry, so I will eat lunch.',
      'আমার ক্ষুধা লেগেছে, তাই আমি দুপুরের খাবার খাব।',
    ),
    VerbExample(
      'The hungry dog waited near the door.',
      'ক্ষুধার্ত কুকুরটি দরজার কাছে অপেক্ষা করছিল।',
    ),
  ],
  'food-049': [
    VerbExample(
      'The thirsty traveller drank cold water.',
      'তৃষ্ণার্ত যাত্রীটি ঠান্ডা পানি পান করল।',
    ),
    VerbExample(
      'I am thirsty, please give me water.',
      'আমি তৃষ্ণার্ত, দয়া করে আমাকে পানি দাও।',
    ),
    VerbExample(
      'The plants look thirsty today.',
      'গাছগুলোকে আজ তৃষ্ণার্ত দেখাচ্ছে।',
    ),
    VerbExample(
      'She felt thirsty in the hot sun.',
      'গরম রোদে সে তৃষ্ণার্ত বোধ করল।',
    ),
  ],
  'food-050': [
    VerbExample(
      'My mother made a delicious cake.',
      'আমার মা একটি সুস্বাদু কেক বানিয়েছিলেন।',
    ),
    VerbExample(
      'This soup smells delicious.',
      'এই স্যুপটির গন্ধ সুস্বাদু লাগছে।',
    ),
    VerbExample(
      'We ate delicious fish at lunch.',
      'আমরা দুপুরে সুস্বাদু মাছ খেয়েছি।',
    ),
    VerbExample(
      'The mangoes are delicious this year.',
      'এ বছর আমগুলো সুস্বাদু।',
    ),
  ],
  'food-051': [
    VerbExample('She likes sweet tea.', 'সে মিষ্টি চা পছন্দ করে।'),
    VerbExample('The baby has a sweet smile.', 'শিশুটির হাসি মিষ্টি।'),
    VerbExample('This banana is sweet and ripe.', 'এই কলাটি মিষ্টি ও পাকা।'),
    VerbExample('I bought some sweet oranges.', 'আমি কিছু মিষ্টি কমলা কিনেছি।'),
  ],
  'food-052': [
    VerbExample('This green mango is sour.', 'এই কাঁচা আমটি টক।'),
    VerbExample('I do not like sour food.', 'আমি টক খাবার পছন্দ করি না।'),
    VerbExample(
      'The sour lemon made me close my eyes.',
      'টক লেবুটি খেয়ে আমি চোখ বন্ধ করে ফেললাম।',
    ),
    VerbExample('This tamarind tastes sour.', 'এই তেঁতুলটি টক লাগে।'),
  ],
  'food-053': [
    VerbExample(
      'This spicy curry is too hot for me.',
      'এই ঝাল তরকারিটি আমার জন্য খুব বেশি ঝাল।',
    ),
    VerbExample('He loves spicy food.', 'সে ঝাল খাবার খুব পছন্দ করে।'),
    VerbExample(
      'Please make the soup less spicy.',
      'দয়া করে স্যুপটি কম ঝাল করো।',
    ),
    VerbExample('Spicy snacks are popular here.', 'ঝাল নাস্তা এখানে জনপ্রিয়।'),
  ],
  'food-054': [
    VerbExample(
      'We bought fresh vegetables this morning.',
      'আমরা আজ সকালে তাজা সবজি কিনেছি।',
    ),
    VerbExample(
      'Fresh air makes me feel good.',
      'তাজা বাতাস আমাকে ভালো বোধ করায়।',
    ),
    VerbExample('This bread is fresh and soft.', 'এই রুটিটি তাজা ও নরম।'),
    VerbExample(
      'She put fresh flowers on the table.',
      'সে টেবিলে তাজা ফুল রাখল।',
    ),
  ],
  'food-055': [
    VerbExample('The soup is too hot to eat.', 'স্যুপটি খাওয়ার জন্য খুব গরম।'),
    VerbExample('It is a hot day today.', 'আজ গরমের দিন।'),
    VerbExample(
      'Please be careful with the hot pan.',
      'দয়া করে গরম কড়াইটির ব্যাপারে সতর্ক থেকো।',
    ),
    VerbExample('I drink hot milk at night.', 'আমি রাতে গরম দুধ পান করি।'),
  ],
  'food-056': [
    VerbExample(
      'The weather is cold this morning.',
      'আজ সকালে আবহাওয়া ঠান্ডা।',
    ),
    VerbExample(
      'She wore a coat in the cold wind.',
      'ঠান্ডা বাতাসে সে একটি কোট পরেছিল।',
    ),
    VerbExample('This ice cream is very cold.', 'এই আইসক্রিমটি খুব ঠান্ডা।'),
    VerbExample('My hands feel cold.', 'আমার হাত ঠান্ডা লাগছে।'),
  ],
  'travel-033': [
    VerbExample('I bought a cheap notebook.', 'আমি একটি সস্তা খাতা কিনেছি।'),
    VerbExample(
      'Vegetables are cheap in this market.',
      'এই বাজারে সবজি সস্তা।',
    ),
    VerbExample(
      'This cheap bag is still strong.',
      'এই সস্তা ব্যাগটি এখনও শক্ত।',
    ),
    VerbExample(
      'Bus travel is cheap in our town.',
      'আমাদের শহরে বাসে ভ্রমণ সস্তা।',
    ),
  ],
  'travel-034': [
    VerbExample('That expensive watch belongs to him.', 'ওই দামি ঘড়িটি তার।'),
    VerbExample(
      'This phone is too expensive for me.',
      'এই ফোনটি আমার জন্য খুব দামি।',
    ),
    VerbExample(
      'Expensive clothes are not always good.',
      'দামি পোশাক সবসময় ভালো হয় না।',
    ),
    VerbExample(
      'She bought an expensive gift for her mother.',
      'সে তার মায়ের জন্য একটি দামি উপহার কিনল।',
    ),
  ],
  'travel-035': [
    VerbExample(
      'Many foreign tourists visit our country.',
      'অনেক বিদেশি পর্যটক আমাদের দেশে আসেন।',
    ),
    VerbExample(
      'She is learning a foreign language.',
      'সে একটি বিদেশি ভাষা শিখছে।',
    ),
    VerbExample(
      'Foreign food is sold in this shop.',
      'এই দোকানে বিদেশি খাবার বিক্রি হয়।',
    ),
    VerbExample(
      'He met a foreign friend at the airport.',
      'সে বিমানবন্দরে একজন বিদেশি বন্ধুর সাথে দেখা করল।',
    ),
  ],
  'travel-036': [
    VerbExample(
      'Local farmers sell rice in the market.',
      'স্থানীয় কৃষকরা বাজারে চাল বিক্রি করেন।',
    ),
    VerbExample(
      'We took a local bus to the village.',
      'আমরা গ্রামে যাওয়ার জন্য একটি স্থানীয় বাস নিলাম।',
    ),
    VerbExample('The local school is very good.', 'স্থানীয় স্কুলটি খুব ভালো।'),
    VerbExample(
      'Local people helped us find the road.',
      'স্থানীয় মানুষ আমাদের রাস্তা খুঁজে পেতে সাহায্য করল।',
    ),
  ],
  'travel-037': [
    VerbExample('He is a famous singer.', 'তিনি একজন বিখ্যাত গায়ক।'),
    VerbExample(
      'This famous mosque is very old.',
      'এই বিখ্যাত মসজিদটি খুব পুরনো।',
    ),
    VerbExample(
      'She became famous for her books.',
      'সে তার বইয়ের জন্য বিখ্যাত হলো।',
    ),
    VerbExample(
      'Many people visit the famous river.',
      'অনেক মানুষ বিখ্যাত নদীটি দেখতে যায়।',
    ),
  ],
  'education-037': [
    VerbExample('This maths problem is difficult.', 'এই গণিতের সমস্যাটি কঠিন।'),
    VerbExample('She asked a difficult question.', 'সে একটি কঠিন প্রশ্ন করল।'),
    VerbExample(
      'It is difficult to wake up early in winter.',
      'শীতে তাড়াতাড়ি ঘুম থেকে ওঠা কঠিন।',
    ),
    VerbExample('He had a difficult day at work.', 'কাজে তার দিনটি কঠিন ছিল।'),
  ],
  'education-038': [
    VerbExample('This is an easy question.', 'এটি একটি সহজ প্রশ্ন।'),
    VerbExample(
      'English is easy if you practise daily.',
      'প্রতিদিন অনুশীলন করলে ইংরেজি সহজ।',
    ),
    VerbExample('She gave me an easy task.', 'সে আমাকে একটি সহজ কাজ দিল।'),
    VerbExample('It is easy to make tea.', 'চা বানানো সহজ।'),
  ],
  'education-039': [
    VerbExample(
      'Water is important for our health.',
      'পানি আমাদের স্বাস্থ্যের জন্য গুরুত্বপূর্ণ।',
    ),
    VerbExample('This is an important meeting.', 'এটি একটি গুরুত্বপূর্ণ সভা।'),
    VerbExample(
      'Please listen, this news is important.',
      'দয়া করে শোনো, এই খবরটি গুরুত্বপূর্ণ।',
    ),
    VerbExample(
      'Reading is an important habit.',
      'পড়া একটি গুরুত্বপূর্ণ অভ্যাস।',
    ),
  ],
  'education-040': [
    VerbExample(
      'The clever cat caught the mouse.',
      'বুদ্ধিমান বিড়ালটি ইঁদুরটি ধরল।',
    ),
    VerbExample('She is clever at maths.', 'সে গণিতে বুদ্ধিমান।'),
    VerbExample('He gave a clever answer.', 'সে একটি বুদ্ধিমান উত্তর দিল।'),
    VerbExample(
      'A clever plan saved us time.',
      'একটি বুদ্ধিমান পরিকল্পনা আমাদের সময় বাঁচাল।',
    ),
  ],
  'education-041': [
    VerbExample(
      'She is a regular visitor to our house.',
      'সে আমাদের বাড়ির নিয়মিত অতিথি।',
    ),
    VerbExample(
      'Regular exercise keeps us healthy.',
      'নিয়মিত ব্যায়াম আমাদের সুস্থ রাখে।',
    ),
    VerbExample(
      'He takes regular breaks from work.',
      'সে কাজ থেকে নিয়মিত বিরতি নেয়।',
    ),
    VerbExample(
      'We have regular classes every day.',
      'প্রতিদিন আমাদের নিয়মিত ক্লাস হয়।',
    ),
  ],
  'education-042': [
    VerbExample(
      'The teacher was absent yesterday.',
      'শিক্ষক গতকাল অনুপস্থিত ছিলেন।',
    ),
    VerbExample(
      'An absent student missed the lesson.',
      'একজন অনুপস্থিত ছাত্র পাঠটি মিস করল।',
    ),
    VerbExample(
      'She was absent from work last week.',
      'সে গত সপ্তাহে কাজে অনুপস্থিত ছিল।',
    ),
    VerbExample(
      'His name is absent from the list.',
      'তালিকায় তার নাম অনুপস্থিত।',
    ),
  ],
  'education-043': [
    VerbExample(
      'The teacher is present in the classroom.',
      'শিক্ষক শ্রেণিকক্ষে উপস্থিত আছেন।',
    ),
    VerbExample(
      'Every present student got a book.',
      'উপস্থিত প্রত্যেক ছাত্র একটি বই পেল।',
    ),
    VerbExample('She was present at the meeting.', 'সে সভায় উপস্থিত ছিল।'),
    VerbExample(
      'All my friends are present here.',
      'আমার সব বন্ধু এখানে উপস্থিত আছে।',
    ),
  ],
  'technology-028': [
    VerbExample(
      'These artificial flowers look real.',
      'এই কৃত্রিম ফুলগুলো আসল দেখাচ্ছে।',
    ),
    VerbExample(
      'Artificial light helps us work at night.',
      'কৃত্রিম আলো আমাদের রাতে কাজ করতে সাহায্য করে।',
    ),
    VerbExample(
      'The shop sells artificial jewellery.',
      'দোকানটিতে কৃত্রিম গয়না বিক্রি হয়।',
    ),
    VerbExample(
      'Artificial rain is not natural.',
      'কৃত্রিম বৃষ্টি প্রাকৃতিক নয়।',
    ),
  ],
  'technology-029': [
    VerbExample(
      'She uses a digital clock.',
      'সে একটি ডিজিটাল ঘড়ি ব্যবহার করে।',
    ),
    VerbExample(
      'Digital photos are easy to share.',
      'ডিজিটাল ছবি শেয়ার করা সহজ।',
    ),
    VerbExample(
      'Our school has a digital library.',
      'আমাদের স্কুলে একটি ডিজিটাল লাইব্রেরি আছে।',
    ),
    VerbExample(
      'He paid with digital money.',
      'সে ডিজিটাল অর্থ দিয়ে পরিশোধ করল।',
    ),
  ],
  'technology-030': [
    VerbExample(
      'She bought shoes from an online shop.',
      'সে একটি অনলাইন দোকান থেকে জুতো কিনল।',
    ),
    VerbExample('Online news is fast and easy.', 'অনলাইন খবর দ্রুত ও সহজ।'),
    VerbExample(
      'We had an online meeting today.',
      'আজ আমাদের একটি অনলাইন সভা হয়েছিল।',
    ),
    VerbExample(
      'Online games are popular with children.',
      'অনলাইন গেম শিশুদের কাছে জনপ্রিয়।',
    ),
  ],
  'technology-031': [
    VerbExample('I use a wireless mouse.', 'আমি একটি তারহীন মাউস ব্যবহার করি।'),
    VerbExample(
      'Wireless speakers are easy to carry.',
      'তারহীন স্পিকার বহন করা সহজ।',
    ),
    VerbExample(
      'Our house has wireless internet.',
      'আমাদের বাড়িতে তারহীন ইন্টারনেট আছে।',
    ),
    VerbExample(
      'She bought wireless headphones yesterday.',
      'সে গতকাল তারহীন হেডফোন কিনল।',
    ),
  ],
  'technology-032': [
    VerbExample(
      'An electronic clock hangs on the wall.',
      'দেয়ালে একটি ইলেকট্রনিক ঘড়ি ঝুলছে।',
    ),
    VerbExample(
      'Electronic books are easy to carry.',
      'ইলেকট্রনিক বই বহন করা সহজ।',
    ),
    VerbExample(
      'She works in an electronic shop.',
      'সে একটি ইলেকট্রনিক দোকানে কাজ করে।',
    ),
    VerbExample(
      'Keep electronic toys away from water.',
      'ইলেকট্রনিক খেলনা পানি থেকে দূরে রাখো।',
    ),
  ],
  'nature-047': [
    VerbExample(
      'Natural food is good for health.',
      'প্রাকৃতিক খাবার স্বাস্থ্যের জন্য ভালো।',
    ),
    VerbExample(
      'This village has natural beauty.',
      'এই গ্রামে প্রাকৃতিক সৌন্দর্য আছে।',
    ),
    VerbExample(
      'Natural light enters through the window.',
      'জানালা দিয়ে প্রাকৃতিক আলো ঢোকে।',
    ),
    VerbExample(
      'It is natural to feel tired after work.',
      'কাজের পর ক্লান্ত বোধ করা স্বাভাবিক।',
    ),
  ],
  'nature-048': [
    VerbExample(
      'Wild flowers grow near the river.',
      'নদীর কাছে বন্য ফুল জন্মে।',
    ),
    VerbExample(
      'The wild dog ran into the forest.',
      'বন্য কুকুরটি বনে দৌড়ে গেল।',
    ),
    VerbExample(
      'Wild birds sing in the morning.',
      'বন্য পাখিরা সকালে গান গায়।',
    ),
    VerbExample(
      'We saw wild elephants in the jungle.',
      'আমরা জঙ্গলে বন্য হাতি দেখেছিলাম।',
    ),
  ],
  'health-028': [
    VerbExample(
      'A healthy child plays happily.',
      'একজন সুস্থ শিশু আনন্দে খেলে।',
    ),
    VerbExample(
      'Healthy habits keep us strong.',
      'স্বাস্থ্যকর অভ্যাস আমাদের শক্তিশালী রাখে।',
    ),
    VerbExample('She looks healthy and happy.', 'তাকে সুস্থ ও খুশি দেখাচ্ছে।'),
    VerbExample(
      'Drink clean water to stay healthy.',
      'সুস্থ থাকতে পরিষ্কার পানি পান করো।',
    ),
  ],
  'health-029': [
    VerbExample('The sick man needs rest.', 'অসুস্থ লোকটির বিশ্রাম প্রয়োজন।'),
    VerbExample(
      'She visited her sick friend.',
      'সে তার অসুস্থ বন্ধুকে দেখতে গেল।',
    ),
    VerbExample(
      'I feel sick after eating too much.',
      'বেশি খাওয়ার পর আমার অসুস্থ লাগছে।',
    ),
    VerbExample('The sick child stayed in bed.', 'অসুস্থ শিশুটি বিছানায় ছিল।'),
  ],
  'health-030': [
    VerbExample(
      'The weak old man walked slowly.',
      'দুর্বল বৃদ্ধ লোকটি ধীরে হাঁটলেন।',
    ),
    VerbExample('This tea is weak and tasteless.', 'এই চা পাতলা ও স্বাদহীন।'),
    VerbExample(
      'Her weak voice was hard to hear.',
      'তার দুর্বল কণ্ঠ শোনা কঠিন ছিল।',
    ),
    VerbExample(
      'The weak branch broke in the wind.',
      'দুর্বল ডালটি বাতাসে ভেঙে গেল।',
    ),
  ],
  'health-031': [
    VerbExample(
      'The strong farmer carried the heavy sack.',
      'শক্তিশালী কৃষকটি ভারী বস্তাটি বহন করলেন।',
    ),
    VerbExample('She has a strong voice.', 'তার কণ্ঠ শক্তিশালী।'),
    VerbExample('Strong wind blew all night.', 'সারা রাত শক্তিশালী বাতাস বইল।'),
    VerbExample(
      'We need a strong rope for this work.',
      'এই কাজের জন্য আমাদের একটি শক্ত দড়ি প্রয়োজন।',
    ),
  ],
  'health-054': [
    VerbExample(
      'Mental peace is very important.',
      'মানসিক শান্তি খুব গুরুত্বপূর্ণ।',
    ),
    VerbExample(
      'She needs mental rest after work.',
      'কাজের পর তার মানসিক বিশ্রাম প্রয়োজন।',
    ),
    VerbExample(
      'Mental strength helps us in hard times.',
      'মানসিক শক্তি কঠিন সময়ে আমাদের সাহায্য করে।',
    ),
    VerbExample(
      'Reading is good mental exercise.',
      'পড়া ভালো মানসিক ব্যায়াম।',
    ),
  ],
  'business-047': [
    VerbExample(
      'She is a successful businesswoman.',
      'তিনি একজন সফল ব্যবসায়ী নারী।',
    ),
    VerbExample(
      'Our school had a successful year.',
      'আমাদের স্কুলের বছরটি সফল ছিল।',
    ),
    VerbExample(
      'A successful plan needs hard work.',
      'একটি সফল পরিকল্পনার জন্য কঠোর পরিশ্রম প্রয়োজন।',
    ),
    VerbExample(
      'He felt successful after passing the exam.',
      'পরীক্ষায় পাস করার পর সে সফল বোধ করল।',
    ),
  ],
  'business-048': [
    VerbExample(
      'He is a professional football player.',
      'সে একজন পেশাদার ফুটবল খেলোয়াড়।',
    ),
    VerbExample(
      'Professional training helps workers learn skills.',
      'পেশাদার প্রশিক্ষণ কর্মীদের দক্ষতা শিখতে সাহায্য করে।',
    ),
    VerbExample(
      'She gave professional advice to us.',
      'তিনি আমাদের পেশাদার পরামর্শ দিলেন।',
    ),
    VerbExample(
      'We need professional help for this work.',
      'এই কাজের জন্য আমাদের পেশাদার সাহায্য প্রয়োজন।',
    ),
  ],
  'adjectives-001': [
    VerbExample(
      'The little girl is afraid of dogs.',
      'ছোট মেয়েটি কুকুরকে ভয় পায়।',
    ),
    VerbExample('I am afraid of the dark.', 'আমি অন্ধকারকে ভয় পাই।'),
    VerbExample(
      'The afraid child held his mother\'s hand.',
      'ভীত শিশুটি তার মায়ের হাত ধরল।',
    ),
    VerbExample(
      'Do not be afraid to ask questions.',
      'প্রশ্ন করতে ভয় পেয়ো না।',
    ),
  ],
  'adjectives-002': [
    VerbExample(
      'The angry man shouted loudly.',
      'রাগান্বিত লোকটি জোরে চিৎকার করল।',
    ),
    VerbExample(
      'She was angry with her brother.',
      'সে তার ভাইয়ের ওপর রাগান্বিত ছিল।',
    ),
    VerbExample('Why are you angry with me?', 'তুমি আমার ওপর রাগান্বিত কেন?'),
    VerbExample(
      'His angry voice scared the children.',
      'তার রাগান্বিত কণ্ঠ শিশুদের ভয় পাইয়ে দিল।',
    ),
  ],
  'adjectives-003': [
    VerbExample(
      'She wore a beautiful red dress.',
      'সে একটি সুন্দর লাল পোশাক পরেছিল।',
    ),
    VerbExample(
      'The beautiful garden is full of flowers.',
      'সুন্দর বাগানটি ফুলে ভরা।',
    ),
    VerbExample('What a beautiful song this is!', 'এটি কী সুন্দর গান!'),
    VerbExample(
      'Her beautiful smile made everyone happy.',
      'তার সুন্দর হাসি সবাইকে খুশি করল।',
    ),
  ],
  'adjectives-004': [
    VerbExample(
      'A big tree stands near our school.',
      'আমাদের স্কুলের কাছে একটি বড় গাছ দাঁড়িয়ে আছে।',
    ),
    VerbExample('She carried a big bag.', 'সে একটি বড় ব্যাগ বহন করল।'),
    VerbExample('Dhaka is a big city.', 'ঢাকা একটি বড় শহর।'),
    VerbExample(
      'He caught a big fish yesterday.',
      'সে গতকাল একটি বড় মাছ ধরেছিল।',
    ),
  ],
  'adjectives-005': [
    VerbExample(
      'The brave firefighter saved the child.',
      'সাহসী দমকলকর্মীটি শিশুটিকে বাঁচালেন।',
    ),
    VerbExample('Be brave and speak the truth.', 'সাহসী হও এবং সত্য কথা বলো।'),
    VerbExample(
      'A brave girl helped the old woman.',
      'একজন সাহসী মেয়ে বৃদ্ধ মহিলাকে সাহায্য করল।',
    ),
    VerbExample(
      'Brave soldiers protect our country.',
      'সাহসী সৈন্যরা আমাদের দেশ রক্ষা করে।',
    ),
  ],
  'adjectives-006': [
    VerbExample(
      'Bright lights lit up the street.',
      'উজ্জ্বল আলো রাস্তাটি আলোকিত করল।',
    ),
    VerbExample(
      'She wore a bright yellow dress.',
      'সে একটি উজ্জ্বল হলুদ পোশাক পরেছিল।',
    ),
    VerbExample(
      'The bright moon shone in the sky.',
      'উজ্জ্বল চাঁদ আকাশে জ্বলছিল।',
    ),
    VerbExample('He is a bright student.', 'সে একজন মেধাবী ছাত্র।'),
  ],
  'adjectives-007': [
    VerbExample(
      'A careful driver drives slowly.',
      'একজন সতর্ক চালক ধীরে গাড়ি চালান।',
    ),
    VerbExample(
      'Please be careful with the glass.',
      'দয়া করে কাচটির ব্যাপারে সতর্ক থেকো।',
    ),
    VerbExample(
      'She is careful with her money.',
      'সে তার টাকার ব্যাপারে সতর্ক।',
    ),
    VerbExample('Careful work brings good results.', 'সতর্ক কাজ ভালো ফল আনে।'),
  ],
  'adjectives-008': [
    VerbExample(
      'Her clear voice was easy to hear.',
      'তার স্পষ্ট কণ্ঠ শোনা সহজ ছিল।',
    ),
    VerbExample(
      'Please give me a clear answer.',
      'দয়া করে আমাকে একটি স্পষ্ট উত্তর দাও।',
    ),
    VerbExample(
      'The clear water showed the fish below.',
      'পরিষ্কার পানিতে নিচের মাছ দেখা যাচ্ছিল।',
    ),
    VerbExample(
      'His clear writing is easy to read.',
      'তার স্পষ্ট লেখা পড়া সহজ।',
    ),
  ],
  'adjectives-009': [
    VerbExample(
      'We stayed in a comfortable room.',
      'আমরা একটি আরামদায়ক ঘরে ছিলাম।',
    ),
    VerbExample(
      'These comfortable shoes are good for walking.',
      'এই আরামদায়ক জুতো হাঁটার জন্য ভালো।',
    ),
    VerbExample(
      'She sat on a comfortable sofa.',
      'সে একটি আরামদায়ক সোফায় বসল।',
    ),
    VerbExample(
      'I feel comfortable in this dress.',
      'এই পোশাকে আমি আরাম বোধ করি।',
    ),
  ],
  'adjectives-010': [
    VerbExample('This is a common mistake.', 'এটি একটি সাধারণ ভুল।'),
    VerbExample(
      'Common people work very hard.',
      'সাধারণ মানুষ খুব কঠোর পরিশ্রম করে।',
    ),
    VerbExample('Mangoes are common in summer.', 'গ্রীষ্মে আম সাধারণ।'),
    VerbExample('We share a common goal.', 'আমাদের একটি সাধারণ লক্ষ্য আছে।'),
  ],
  'adjectives-011': [
    VerbExample(
      'A dangerous snake lives in that forest.',
      'ওই বনে একটি বিপজ্জনক সাপ থাকে।',
    ),
    VerbExample(
      'It is dangerous to swim in deep water.',
      'গভীর পানিতে সাঁতার কাটা বিপজ্জনক।',
    ),
    VerbExample(
      'The dangerous fire spread quickly.',
      'বিপজ্জনক আগুনটি দ্রুত ছড়িয়ে পড়ল।',
    ),
    VerbExample('Driving fast is dangerous.', 'দ্রুত গাড়ি চালানো বিপজ্জনক।'),
  ],
  'adjectives-012': [
    VerbExample(
      'She wore a different dress today.',
      'সে আজ একটি ভিন্ন পোশাক পরেছিল।',
    ),
    VerbExample(
      'People have different tastes in food.',
      'মানুষের খাবারের স্বাদ ভিন্ন ভিন্ন হয়।',
    ),
    VerbExample(
      'This book is different from that one.',
      'এই বইটি ওই বইটি থেকে ভিন্ন।',
    ),
    VerbExample(
      'We visited different places last year.',
      'আমরা গত বছর ভিন্ন ভিন্ন জায়গায় গিয়েছিলাম।',
    ),
  ],
  'adjectives-013': [
    VerbExample(
      'The dirty floor needs cleaning.',
      'নোংরা মেঝেটি পরিষ্কার করা প্রয়োজন।',
    ),
    VerbExample(
      'Wash your dirty hands before eating.',
      'খাওয়ার আগে তোমার নোংরা হাত ধুয়ে নাও।',
    ),
    VerbExample(
      'The dirty water is not safe to drink.',
      'নোংরা পানি পান করা নিরাপদ নয়।',
    ),
    VerbExample(
      'His dirty shirt smelled bad.',
      'তার নোংরা শার্ট থেকে খারাপ গন্ধ আসছিল।',
    ),
  ],
  'adjectives-014': [
    VerbExample(
      'The empty room had no furniture.',
      'খালি ঘরটিতে কোনো আসবাব ছিল না।',
    ),
    VerbExample(
      'She put the empty glass on the table.',
      'সে খালি গ্লাসটি টেবিলে রাখল।',
    ),
    VerbExample('The bus was empty this morning.', 'আজ সকালে বাসটি খালি ছিল।'),
    VerbExample(
      'His empty stomach made him feel weak.',
      'খালি পেটে সে দুর্বল বোধ করল।',
    ),
  ],
  'adjectives-015': [
    VerbExample(
      'A fast car passed our house.',
      'একটি দ্রুতগামী গাড়ি আমাদের বাড়ির পাশ দিয়ে গেল।',
    ),
    VerbExample('He is a fast runner.', 'সে একজন দ্রুতগামী দৌড়বিদ।'),
    VerbExample(
      'Fast internet helps me study online.',
      'দ্রুত ইন্টারনেট আমাকে অনলাইনে পড়তে সাহায্য করে।',
    ),
    VerbExample(
      'The fast river flows to the sea.',
      'দ্রুতগামী নদীটি সাগরের দিকে বয়ে যায়।',
    ),
  ],
  'adjectives-016': [
    VerbExample(
      'Birds are free to fly in the sky.',
      'পাখিরা আকাশে মুক্তভাবে উড়তে পারে।',
    ),
    VerbExample(
      'This ticket is free for children.',
      'শিশুদের জন্য এই টিকিট বিনামূল্যে।',
    ),
    VerbExample(
      'Are you free tomorrow afternoon?',
      'আগামীকাল বিকেলে তুমি কি মুক্ত আছো?',
    ),
    VerbExample(
      'We live in a free country.',
      'আমরা একটি স্বাধীন দেশে বাস করি।',
    ),
  ],
  'adjectives-017': [
    VerbExample(
      'A friendly dog followed us home.',
      'একটি বন্ধুসুলভ কুকুর আমাদের বাড়ি পর্যন্ত অনুসরণ করল।',
    ),
    VerbExample(
      'She gave me a friendly smile.',
      'সে আমাকে একটি বন্ধুসুলভ হাসি দিল।',
    ),
    VerbExample(
      'Our friendly neighbours help us often.',
      'আমাদের বন্ধুসুলভ প্রতিবেশীরা প্রায়ই আমাদের সাহায্য করেন।',
    ),
    VerbExample('He is friendly with everyone.', 'সে সবার সাথে বন্ধুসুলভ।'),
  ],
  'adjectives-018': [
    VerbExample('He told a funny joke.', 'সে একটি মজার কৌতুক বলল।'),
    VerbExample(
      'The funny monkey made children laugh.',
      'মজার বানরটি শিশুদের হাসাল।',
    ),
    VerbExample(
      'We watched a funny film last night.',
      'আমরা গত রাতে একটি মজার চলচ্চিত্র দেখেছিলাম।',
    ),
    VerbExample(
      'Your funny face made me smile.',
      'তোমার মজার মুখ আমাকে হাসাল।',
    ),
  ],
  'adjectives-019': [
    VerbExample('This is a hard question.', 'এটি একটি কঠিন প্রশ্ন।'),
    VerbExample(
      'The hard ground hurt my feet.',
      'শক্ত মাটিতে আমার পা ব্যথা পেল।',
    ),
    VerbExample(
      'The hard wood is used for furniture.',
      'শক্ত কাঠ আসবাবের জন্য ব্যবহৃত হয়।',
    ),
    VerbExample('It is hard to learn a new language.', 'নতুন ভাষা শেখা কঠিন।'),
  ],
  'adjectives-020': [
    VerbExample(
      'The heavy box was hard to lift.',
      'ভারী বাক্সটি তোলা কঠিন ছিল।',
    ),
    VerbExample('Heavy rain fell all night.', 'সারা রাত ভারী বৃষ্টি হলো।'),
    VerbExample(
      'She carried a heavy basket of mangoes.',
      'সে আমের একটি ভারী ঝুড়ি বহন করল।',
    ),
    VerbExample(
      'This heavy stone cannot move easily.',
      'এই ভারী পাথরটি সহজে নড়ানো যায় না।',
    ),
  ],
  'adjectives-021': [
    VerbExample(
      'A helpful neighbour fixed our door.',
      'একজন সহায়ক প্রতিবেশী আমাদের দরজা ঠিক করে দিলেন।',
    ),
    VerbExample(
      'Your helpful advice saved me time.',
      'তোমার সহায়ক পরামর্শ আমার সময় বাঁচাল।',
    ),
    VerbExample(
      'She is helpful to her classmates.',
      'সে তার সহপাঠীদের প্রতি সহায়ক।',
    ),
    VerbExample(
      'This helpful map shows the road clearly.',
      'এই সহায়ক মানচিত্রটি রাস্তা স্পষ্টভাবে দেখায়।',
    ),
  ],
  'adjectives-022': [
    VerbExample(
      'She told an interesting story.',
      'সে একটি আকর্ষণীয় গল্প বলল।',
    ),
    VerbExample(
      'Science is an interesting subject.',
      'বিজ্ঞান একটি আকর্ষণীয় বিষয়।',
    ),
    VerbExample(
      'We visited an interesting museum.',
      'আমরা একটি আকর্ষণীয় জাদুঘরে গিয়েছিলাম।',
    ),
    VerbExample(
      'His interesting idea surprised everyone.',
      'তার আকর্ষণীয় ধারণা সবাইকে অবাক করল।',
    ),
  ],
  'adjectives-023': [
    VerbExample(
      'A kind teacher helps weak students.',
      'একজন দয়ালু শিক্ষক দুর্বল ছাত্রদের সাহায্য করেন।',
    ),
    VerbExample('Be kind to animals.', 'প্রাণীদের প্রতি দয়ালু হও।'),
    VerbExample(
      'Her kind words made me happy.',
      'তার দয়ালু কথা আমাকে খুশি করল।',
    ),
    VerbExample(
      'The kind man gave food to the poor.',
      'দয়ালু লোকটি গরিবদের খাবার দিলেন।',
    ),
  ],
  'adjectives-024': [
    VerbExample(
      'A large crowd gathered in the field.',
      'মাঠে একটি বিশাল ভিড় জমল।',
    ),
    VerbExample('She bought a large basket.', 'সে একটি বিশাল ঝুড়ি কিনল।'),
    VerbExample(
      'The large river flows through our village.',
      'বিশাল নদীটি আমাদের গ্রামের মধ্য দিয়ে বয়ে গেছে।',
    ),
    VerbExample(
      'We need a large room for the meeting.',
      'সভার জন্য আমাদের একটি বিশাল ঘর প্রয়োজন।',
    ),
  ],
  'adjectives-025': [
    VerbExample(
      'The late bus arrived at noon.',
      'দেরি করা বাসটি দুপুরে পৌঁছাল।',
    ),
    VerbExample('I am sorry, I am late today.', 'দুঃখিত, আজ আমার দেরি হয়েছে।'),
    VerbExample('She was late for the meeting.', 'সে সভায় দেরি করে এসেছিল।'),
    VerbExample(
      'A late dinner made him sleep badly.',
      'দেরিতে রাতের খাবার খাওয়ায় তার ঘুম ভালো হয়নি।',
    ),
  ],
  'adjectives-026': [
    VerbExample('She has a new dress.', 'তার একটি নতুন পোশাক আছে।'),
    VerbExample('We moved to a new house.', 'আমরা একটি নতুন বাড়িতে উঠেছি।'),
    VerbExample(
      'A new student joined our class.',
      'একজন নতুন ছাত্র আমাদের ক্লাসে যোগ দিল।',
    ),
    VerbExample('I learned a new word today.', 'আমি আজ একটি নতুন শব্দ শিখেছি।'),
  ],
  'adjectives-027': [
    VerbExample(
      'An old man sat under the tree.',
      'একজন বৃদ্ধ লোক গাছের নিচে বসেছিলেন।',
    ),
    VerbExample(
      'She kept her old books carefully.',
      'সে তার পুরনো বইগুলো যত্নে রেখেছিল।',
    ),
    VerbExample(
      'This old road leads to the village.',
      'এই পুরনো রাস্তাটি গ্রামের দিকে গেছে।',
    ),
    VerbExample('My grandfather is very old.', 'আমার দাদা খুব বৃদ্ধ।'),
  ],
  'adjectives-028': [
    VerbExample(
      'A polite boy greeted the teacher.',
      'একজন ভদ্র ছেলে শিক্ষককে অভিবাদন জানাল।',
    ),
    VerbExample(
      'Her polite words pleased everyone.',
      'তার ভদ্র কথা সবাইকে খুশি করল।',
    ),
    VerbExample(
      'Please be polite on the phone.',
      'দয়া করে ফোনে ভদ্রভাবে কথা বলো।',
    ),
    VerbExample('Polite behaviour earns respect.', 'ভদ্র আচরণ সম্মান আনে।'),
  ],
  'adjectives-029': [
    VerbExample(
      'The poor farmer worked all day.',
      'গরিব কৃষকটি সারা দিন কাজ করলেন।',
    ),
    VerbExample(
      'Poor families need our help.',
      'গরিব পরিবারগুলোর আমাদের সাহায্য প্রয়োজন।',
    ),
    VerbExample('He was poor but honest.', 'সে গরিব ছিল কিন্তু সৎ ছিল।'),
    VerbExample(
      'We should not laugh at poor people.',
      'আমাদের গরিব মানুষদের নিয়ে হাসা উচিত নয়।',
    ),
  ],
  'adjectives-030': [
    VerbExample('She is a popular teacher.', 'তিনি একজন জনপ্রিয় শিক্ষিকা।'),
    VerbExample(
      'This popular song is loved by children.',
      'এই জনপ্রিয় গানটি শিশুরা পছন্দ করে।',
    ),
    VerbExample(
      'Cricket is a popular game here.',
      'ক্রিকেট এখানে একটি জনপ্রিয় খেলা।',
    ),
    VerbExample(
      'The popular shop is always crowded.',
      'জনপ্রিয় দোকানটি সবসময় ভিড়ে ভরা থাকে।',
    ),
  ],
  'adjectives-031': [
    VerbExample(
      'A quiet village lies near the river.',
      'নদীর কাছে একটি শান্ত গ্রাম আছে।',
    ),
    VerbExample(
      'The quiet baby slept peacefully.',
      'শান্ত শিশুটি শান্তিতে ঘুমাল।',
    ),
    VerbExample(
      'Please keep the library quiet.',
      'দয়া করে লাইব্রেরিটি শান্ত রাখো।',
    ),
    VerbExample('She spoke in a quiet voice.', 'সে শান্ত কণ্ঠে কথা বলল।'),
  ],
  'adjectives-032': [
    VerbExample('Dinner is ready now.', 'রাতের খাবার এখন প্রস্তুত।'),
    VerbExample('Are you ready for school?', 'তুমি কি স্কুলের জন্য প্রস্তুত?'),
    VerbExample(
      'She got ready quickly this morning.',
      'সে আজ সকালে দ্রুত প্রস্তুত হলো।',
    ),
    VerbExample(
      'The ready team waited at the gate.',
      'প্রস্তুত দলটি গেটের কাছে অপেক্ষা করছিল।',
    ),
  ],
  'adjectives-033': [
    VerbExample(
      'A rich man built this school.',
      'একজন ধনী লোক এই স্কুলটি বানিয়েছিলেন।',
    ),
    VerbExample(
      'Rich soil helps plants grow.',
      'উর্বর মাটি গাছ বাড়তে সাহায্য করে।',
    ),
    VerbExample('She is rich in kindness.', 'সে দয়ায় ধনী।'),
    VerbExample(
      'The rich family lives in a big house.',
      'ধনী পরিবারটি একটি বড় বাড়িতে থাকে।',
    ),
  ],
  'adjectives-034': [
    VerbExample(
      'This is a safe road for children.',
      'এটি শিশুদের জন্য একটি নিরাপদ রাস্তা।',
    ),
    VerbExample(
      'Keep your money in a safe place.',
      'তোমার টাকা একটি নিরাপদ জায়গায় রাখো।',
    ),
    VerbExample(
      'We reached home safe and sound.',
      'আমরা নিরাপদে বাড়ি পৌঁছালাম।',
    ),
    VerbExample(
      'Clean water is safe to drink.',
      'পরিষ্কার পানি পান করা নিরাপদ।',
    ),
  ],
  'adjectives-035': [
    VerbExample('He has a serious face today.', 'আজ তার মুখ গম্ভীর।'),
    VerbExample(
      'A serious illness needs a doctor.',
      'একটি গুরুতর অসুখের জন্য ডাক্তার প্রয়োজন।',
    ),
    VerbExample(
      'She is serious about her studies.',
      'সে তার পড়াশোনার ব্যাপারে গম্ভীর।',
    ),
    VerbExample(
      'Please listen, this is serious news.',
      'দয়া করে শোনো, এটি গুরুতর খবর।',
    ),
  ],
  'adjectives-036': [
    VerbExample('She has short hair.', 'তার চুল খাটো।'),
    VerbExample('This is a short story.', 'এটি একটি ছোট গল্প।'),
    VerbExample('The short road saves time.', 'খাটো রাস্তাটি সময় বাঁচায়।'),
    VerbExample('He wore a short shirt.', 'সে একটি খাটো শার্ট পরেছিল।'),
  ],
  'adjectives-037': [
    VerbExample(
      'A small cat slept on the chair.',
      'একটি ছোট বিড়াল চেয়ারে ঘুমাল।',
    ),
    VerbExample('She lives in a small house.', 'সে একটি ছোট বাড়িতে থাকে।'),
    VerbExample(
      'Please give me a small piece of cake.',
      'দয়া করে আমাকে কেকের একটি ছোট টুকরো দাও।',
    ),
    VerbExample(
      'Small steps lead to big success.',
      'ছোট পদক্ষেপ বড় সাফল্যের দিকে নিয়ে যায়।',
    ),
  ],
  'adjectives-038': [
    VerbExample(
      'A useful skill helps in life.',
      'একটি উপকারী দক্ষতা জীবনে সাহায্য করে।',
    ),
    VerbExample(
      'This useful book teaches English grammar.',
      'এই উপকারী বইটি ইংরেজি ব্যাকরণ শেখায়।',
    ),
    VerbExample(
      'Mobile phones are useful for communication.',
      'যোগাযোগের জন্য মোবাইল ফোন উপকারী।',
    ),
    VerbExample('She gave me useful information.', 'সে আমাকে উপকারী তথ্য দিল।'),
  ],
  'adjectives-039': [
    VerbExample(
      'A young man helped us cross the road.',
      'একজন তরুণ আমাদের রাস্তা পার হতে সাহায্য করল।',
    ),
    VerbExample(
      'Young trees need water every day.',
      'তরুণ গাছের প্রতিদিন পানি প্রয়োজন।',
    ),
    VerbExample(
      'She looks young for her age.',
      'বয়সের তুলনায় তাকে তরুণ দেখায়।',
    ),
    VerbExample('Young students learn quickly.', 'তরুণ ছাত্ররা দ্রুত শেখে।'),
  ],
  'adjectives-040': [
    VerbExample(
      'An honest man never tells lies.',
      'একজন সৎ মানুষ কখনো মিথ্যা বলে না।',
    ),
    VerbExample('She gave an honest answer.', 'সে একটি সৎ উত্তর দিল।'),
    VerbExample('Honest work brings respect.', 'সৎ কাজ সম্মান আনে।'),
    VerbExample('He is honest with everyone.', 'সে সবার সাথে সৎ।'),
  ],
  'adjectives-041': [
    VerbExample(
      'An ancient temple stands in our village.',
      'আমাদের গ্রামে একটি প্রাচীন মন্দির দাঁড়িয়ে আছে।',
    ),
    VerbExample(
      'We read about ancient kings.',
      'আমরা প্রাচীন রাজাদের সম্পর্কে পড়লাম।',
    ),
    VerbExample(
      'The ancient tree is hundreds of years old.',
      'প্রাচীন গাছটি শত শত বছর পুরনো।',
    ),
    VerbExample(
      'Ancient coins were found near the river.',
      'নদীর কাছে প্রাচীন মুদ্রা পাওয়া গিয়েছিল।',
    ),
  ],
  'adjectives-042': [
    VerbExample(
      'A curious cat looked into the box.',
      'একটি কৌতূহলী বিড়াল বাক্সের ভেতরে তাকাল।',
    ),
    VerbExample(
      'She is curious about science.',
      'সে বিজ্ঞান সম্পর্কে কৌতূহলী।',
    ),
    VerbExample(
      'Curious students ask many questions.',
      'কৌতূহলী ছাত্ররা অনেক প্রশ্ন করে।',
    ),
    VerbExample(
      'His curious eyes searched the room.',
      'তার কৌতূহলী চোখ ঘরটি খুঁজল।',
    ),
  ],
  'adjectives-043': [
    VerbExample(
      'A generous woman donated books to our school.',
      'একজন উদার মহিলা আমাদের স্কুলে বই দান করলেন।',
    ),
    VerbExample(
      'Be generous with your time for others.',
      'অন্যদের জন্য তোমার সময়ের ব্যাপারে উদার হও।',
    ),
    VerbExample(
      'His generous gift helped many families.',
      'তার উদার উপহার অনেক পরিবারকে সাহায্য করল।',
    ),
    VerbExample(
      'Generous people share what they have.',
      'উদার মানুষ যা আছে তা ভাগ করে নেয়।',
    ),
  ],
  'adjectives-044': [
    VerbExample(
      'This valuable ring belonged to my grandmother.',
      'এই মূল্যবান আংটিটি আমার দাদির ছিল।',
    ),
    VerbExample('Education is a valuable gift.', 'শিক্ষা একটি মূল্যবান উপহার।'),
    VerbExample(
      'She gave me valuable advice.',
      'তিনি আমাকে মূল্যবান পরামর্শ দিলেন।',
    ),
    VerbExample(
      'Keep valuable things in a safe place.',
      'মূল্যবান জিনিস নিরাপদ জায়গায় রাখো।',
    ),
  ],
  // ---- adverb ----
  'daily-004': [
    VerbExample('Today is a sunny day.', 'আজ রৌদ্রোজ্জ্বল দিন।'),
    VerbExample('We have an exam today.', 'আজ আমাদের পরীক্ষা আছে।'),
    VerbExample(
      'Please finish this work today.',
      'দয়া করে আজ এই কাজটি শেষ করো।',
    ),
    VerbExample('She is feeling happy today.', 'সে আজ খুশি অনুভব করছে।'),
  ],
  'daily-005': [
    VerbExample('Tomorrow is a holiday.', 'আগামীকাল ছুটির দিন।'),
    VerbExample(
      'I will visit my friend tomorrow.',
      'আমি আগামীকাল আমার বন্ধুর কাছে যাব।',
    ),
    VerbExample('The shop will open tomorrow.', 'দোকানটি আগামীকাল খুলবে।'),
    VerbExample(
      'We shall play football tomorrow afternoon.',
      'আমরা আগামীকাল বিকেলে ফুটবল খেলব।',
    ),
  ],
  'daily-006': [
    VerbExample('Yesterday was very hot.', 'গতকাল খুব গরম ছিল।'),
    VerbExample(
      'I met Rahim yesterday.',
      'আমি গতকাল রহিমের সাথে দেখা করেছিলাম।',
    ),
    VerbExample(
      'She bought a new dress yesterday.',
      'সে গতকাল একটি নতুন পোশাক কিনেছিল।',
    ),
    VerbExample(
      'They played cricket yesterday afternoon.',
      'তারা গতকাল বিকেলে ক্রিকেট খেলেছিল।',
    ),
  ],
  'daily-056': [
    VerbExample(
      'Please come early tomorrow.',
      'দয়া করে আগামীকাল আগেভাগে এসো।',
    ),
    VerbExample('The bus left early.', 'বাসটি আগেভাগে ছেড়ে গেছে।'),
    VerbExample('He finished his work early.', 'সে তার কাজ আগেভাগে শেষ করেছে।'),
    VerbExample('Wake up early in the morning.', 'সকালে আগেভাগে ঘুম থেকে ওঠো।'),
  ],
  'travel-049': [
    VerbExample('The plane landed safely.', 'বিমানটি নিরাপদে অবতরণ করেছে।'),
    VerbExample('She reached home safely.', 'সে নিরাপদে বাড়ি পৌঁছেছে।'),
    VerbExample('Keep your money safely.', 'তোমার টাকা নিরাপদে রাখো।'),
    VerbExample(
      'The children crossed the road safely.',
      'বাচ্চারা নিরাপদে রাস্তা পার হয়েছে।',
    ),
  ],
  'travel-050': [
    VerbExample('He wants to work abroad.', 'সে বিদেশে কাজ করতে চায়।'),
    VerbExample('My sister lives abroad.', 'আমার বোন বিদেশে থাকে।'),
    VerbExample(
      'They travelled abroad last year.',
      'তারা গত বছর বিদেশে ভ্রমণ করেছিল।',
    ),
    VerbExample('She got a job abroad.', 'সে বিদেশে একটি চাকরি পেয়েছে।'),
  ],
  'travel-051': [
    VerbExample('Is there a shop nearby?', 'কাছাকাছি কি কোনো দোকান আছে?'),
    VerbExample('My friend lives nearby.', 'আমার বন্ধু কাছাকাছি থাকে।'),
    VerbExample(
      'We found a restaurant nearby.',
      'আমরা কাছাকাছি একটি রেস্টুরেন্ট পেয়েছি।',
    ),
    VerbExample('A hospital is nearby.', 'কাছাকাছি একটি হাসপাতাল আছে।'),
  ],
  'education-044': [
    VerbExample(
      'Listen carefully to the teacher.',
      'শিক্ষকের কথা যত্নসহকারে শোনো।',
    ),
    VerbExample('He drives carefully.', 'সে যত্নসহকারে গাড়ি চালায়।'),
    VerbExample('Write your name carefully.', 'যত্নসহকারে তোমার নাম লেখো।'),
    VerbExample(
      'She checked the answers carefully.',
      'সে যত্নসহকারে উত্তরগুলো পরীক্ষা করেছে।',
    ),
  ],
  'education-045': [
    VerbExample('I read a book daily.', 'আমি প্রতিদিন একটি বই পড়ি।'),
    VerbExample('He exercises daily.', 'সে প্রতিদিন ব্যায়াম করে।'),
    VerbExample('Drink enough water daily.', 'প্রতিদিন পর্যাপ্ত পানি পান করো।'),
    VerbExample(
      'The shop opens daily at nine.',
      'দোকানটি প্রতিদিন নয়টায় খোলে।',
    ),
  ],
  'education-046': [
    VerbExample('Please come quickly.', 'দয়া করে দ্রুত এসো।'),
    VerbExample('Time passes quickly.', 'সময় দ্রুত কেটে যায়।'),
    VerbExample(
      'He finished his lunch quickly.',
      'সে দ্রুত দুপুরের খাবার শেষ করেছে।',
    ),
    VerbExample('The dog ran quickly.', 'কুকুরটি দ্রুত দৌড়াল।'),
  ],
  'education-047': [
    VerbExample('Let us go together.', 'চলো একসাথে যাই।'),
    VerbExample('They live together in Dhaka.', 'তারা ঢাকায় একসাথে থাকে।'),
    VerbExample(
      'We cooked together yesterday.',
      'আমরা গতকাল একসাথে রান্না করেছিলাম।',
    ),
    VerbExample('The children sing together.', 'বাচ্চারা একসাথে গান গায়।'),
  ],
  'technology-055': [
    VerbExample(
      'The light turns off automatically.',
      'বাতিটি স্বয়ংক্রিয়ভাবে বন্ধ হয়ে যায়।',
    ),
    VerbExample(
      'My phone updates automatically.',
      'আমার ফোন স্বয়ংক্রিয়ভাবে আপডেট হয়।',
    ),
    VerbExample(
      'The machine stops automatically.',
      'মেশিনটি স্বয়ংক্রিয়ভাবে থেমে যায়।',
    ),
    VerbExample(
      'Emails are saved automatically.',
      'ইমেইলগুলো স্বয়ংক্রিয়ভাবে সংরক্ষিত হয়।',
    ),
  ],
  'adverb-001': [
    VerbExample('She always helps others.', 'সে সবসময় অন্যদের সাহায্য করে।'),
    VerbExample('I always wake up early.', 'আমি সবসময় আগেভাগে ঘুম থেকে উঠি।'),
    VerbExample('He is always polite.', 'সে সবসময় ভদ্র।'),
    VerbExample(
      'We always eat dinner together.',
      'আমরা সবসময় একসাথে রাতের খাবার খাই।',
    ),
  ],
  'adverb-002': [
    VerbExample('He never tells a lie.', 'সে কখনো মিথ্যা বলে না।'),
    VerbExample('She never comes late.', 'সে কখনো দেরি করে আসে না।'),
    VerbExample('I have never seen snow.', 'আমি কখনো তুষার দেখিনি।'),
    VerbExample('They never waste time.', 'তারা কখনো সময় নষ্ট করে না।'),
  ],
  'adverb-003': [
    VerbExample('I often read story books.', 'আমি প্রায়ই গল্পের বই পড়ি।'),
    VerbExample('He often plays football.', 'সে প্রায়ই ফুটবল খেলে।'),
    VerbExample('It often rains in July.', 'জুলাই মাসে প্রায়ই বৃষ্টি হয়।'),
    VerbExample('She often calls her mother.', 'সে প্রায়ই তার মাকে ফোন করে।'),
  ],
  'adverb-004': [
    VerbExample('Sometimes I drink coffee.', 'মাঝে মাঝে আমি কফি পান করি।'),
    VerbExample('He sometimes visits us.', 'সে মাঝে মাঝে আমাদের কাছে আসে।'),
    VerbExample('Sometimes the bus is late.', 'মাঝে মাঝে বাস দেরি করে।'),
    VerbExample('We sometimes eat outside.', 'আমরা মাঝে মাঝে বাইরে খাই।'),
  ],
  'adverb-005': [
    VerbExample(
      'I usually go to bed at ten.',
      'আমি সাধারণত দশটায় ঘুমাতে যাই।',
    ),
    VerbExample(
      'He usually drinks tea in the morning.',
      'সে সাধারণত সকালে চা পান করে।',
    ),
    VerbExample(
      'They usually play in the afternoon.',
      'তারা সাধারণত বিকেলে খেলে।',
    ),
    VerbExample(
      'The shop usually closes at eight.',
      'দোকানটি সাধারণত আটটায় বন্ধ হয়।',
    ),
  ],
  'adverb-006': [
    VerbExample('She rarely watches television.', 'সে কদাচিৎ টেলিভিশন দেখে।'),
    VerbExample('We rarely go to the cinema.', 'আমরা কদাচিৎ সিনেমায় যাই।'),
    VerbExample('He rarely makes a mistake.', 'সে কদাচিৎ ভুল করে।'),
    VerbExample('It rarely snows here.', 'এখানে কদাচিৎ তুষার পড়ে।'),
  ],
  'adverb-007': [
    VerbExample(
      'Dinner will be ready soon.',
      'রাতের খাবার শীঘ্রই প্রস্তুত হবে।',
    ),
    VerbExample('Please reply soon.', 'দয়া করে শীঘ্রই উত্তর দাও।'),
    VerbExample('He will come back soon.', 'সে শীঘ্রই ফিরে আসবে।'),
    VerbExample('The rain will stop soon.', 'বৃষ্টি শীঘ্রই থামবে।'),
  ],
  'adverb-008': [
    VerbExample('I am studying now.', 'আমি এখন পড়াশোনা করছি।'),
    VerbExample('Please start now.', 'দয়া করে এখন শুরু করো।'),
    VerbExample('She is at school now.', 'সে এখন স্কুলে আছে।'),
    VerbExample('We need your help now.', 'আমাদের এখন তোমার সাহায্য দরকার।'),
  ],
  'adverb-009': [
    VerbExample(
      'We ate lunch and then rested.',
      'আমরা দুপুরের খাবার খেলাম, তারপর বিশ্রাম নিলাম।',
    ),
    VerbExample('He was a student then.', 'সে তখন ছাত্র ছিল।'),
    VerbExample('Wash your hands, then eat.', 'হাত ধোও, তারপর খাও।'),
    VerbExample('Then she smiled at me.', 'তারপর সে আমার দিকে তাকিয়ে হাসল।'),
  ],
  'adverb-010': [
    VerbExample('Please wait here.', 'দয়া করে এখানে অপেক্ষা করো।'),
    VerbExample(
      'I live here with my family.',
      'আমি এখানে আমার পরিবারের সাথে থাকি।',
    ),
    VerbExample('Your pen is here.', 'তোমার কলমটি এখানে আছে।'),
    VerbExample('It is very hot here.', 'এখানে খুব গরম।'),
  ],
  'adverb-011': [
    VerbExample('He went there yesterday.', 'সে গতকাল সেখানে গিয়েছিল।'),
    VerbExample(
      'There is a park near my house.',
      'আমার বাড়ির কাছে সেখানে একটি পার্ক আছে।',
    ),
    VerbExample('Please sit there.', 'দয়া করে সেখানে বসো।'),
    VerbExample('She works there every day.', 'সে প্রতিদিন সেখানে কাজ করে।'),
  ],
  'adverb-012': [
    VerbExample(
      'Water is everywhere after the rain.',
      'বৃষ্টির পর সবখানে পানি।',
    ),
    VerbExample(
      'I looked for my pen everywhere.',
      'আমি সবখানে আমার কলম খুঁজেছি।',
    ),
    VerbExample('People are everywhere in the market.', 'বাজারে সবখানে মানুষ।'),
    VerbExample(
      'Green fields are everywhere in the village.',
      'গ্রামে সবখানে সবুজ মাঠ।',
    ),
  ],
  'adverb-013': [
    VerbExample(
      'The shop is nowhere near here.',
      'দোকানটি এখান থেকে কোথাও কাছাকাছি নেই।',
    ),
    VerbExample('He had nowhere to go.', 'তার যাওয়ার কোথাও ছিল না।'),
    VerbExample(
      'I can find the book nowhere.',
      'আমি বইটি কোথাও খুঁজে পাচ্ছি না।',
    ),
    VerbExample('There is nowhere to sit.', 'বসার কোথাও জায়গা নেই।'),
  ],
  'adverb-014': [
    VerbExample(
      'I left my bag somewhere here.',
      'আমি আমার ব্যাগটি এখানে কোথাও রেখেছি।',
    ),
    VerbExample('Let us go somewhere quiet.', 'চলো কোথাও শান্ত জায়গায় যাই।'),
    VerbExample('She is somewhere in the house.', 'সে বাড়ির কোথাও আছে।'),
    VerbExample('He lost his key somewhere.', 'সে কোথাও তার চাবি হারিয়েছে।'),
  ],
  'adverb-015': [
    VerbExample(
      'I cannot find him anywhere.',
      'আমি তাকে কোথাও খুঁজে পাচ্ছি না।',
    ),
    VerbExample(
      'You may park anywhere here.',
      'তুমি এখানে যেকোনো জায়গায় গাড়ি রাখতে পারো।',
    ),
    VerbExample('Do not go anywhere today.', 'আজ কোথাও যেয়ো না।'),
    VerbExample('She can work anywhere.', 'সে যেকোনো জায়গায় কাজ করতে পারে।'),
  ],
  'adverb-016': [
    VerbExample('She is very kind.', 'সে খুব দয়ালু।'),
    VerbExample('I am very tired today.', 'আমি আজ খুব ক্লান্ত।'),
    VerbExample('The road is very long.', 'রাস্তাটি খুব লম্বা।'),
    VerbExample('He speaks very slowly.', 'সে খুব ধীরে কথা বলে।'),
  ],
  'adverb-017': [
    VerbExample('The food is quite delicious.', 'খাবারটি বেশ সুস্বাদু।'),
    VerbExample('He is quite tall.', 'সে বেশ লম্বা।'),
    VerbExample('It is quite cold today.', 'আজ বেশ ঠান্ডা।'),
    VerbExample('She sings quite well.', 'সে বেশ ভালো গান গায়।'),
  ],
  'adverb-018': [
    VerbExample('It is too hot to go out.', 'বাইরে যাওয়ার জন্য অতিরিক্ত গরম।'),
    VerbExample('I want to go too.', 'আমিও যেতে চাই।'),
    VerbExample(
      'She is too young to drive.',
      'গাড়ি চালানোর জন্য সে অতিরিক্ত ছোট।',
    ),
    VerbExample('He likes mangoes too.', 'সেও আম পছন্দ করে।'),
  ],
  'adverb-019': [
    VerbExample(
      'We have enough food for everyone.',
      'সবার জন্য আমাদের যথেষ্ট খাবার আছে।',
    ),
    VerbExample(
      'She is tall enough to reach the shelf.',
      'তাক পর্যন্ত পৌঁছানোর মতো সে যথেষ্ট লম্বা।',
    ),
    VerbExample('I have slept enough.', 'আমি যথেষ্ট ঘুমিয়েছি।'),
    VerbExample('Is the water warm enough?', 'পানি কি যথেষ্ট গরম?'),
  ],
  'adverb-020': [
    VerbExample(
      'It is almost time for lunch.',
      'প্রায় দুপুরের খাবারের সময় হয়ে গেছে।',
    ),
    VerbExample('She almost fell down.', 'সে প্রায় পড়ে গিয়েছিল।'),
    VerbExample('We are almost there.', 'আমরা প্রায় পৌঁছে গেছি।'),
    VerbExample('He almost finished the work.', 'সে প্রায় কাজটি শেষ করেছে।'),
  ],
  'adverb-021': [
    VerbExample(
      'I have already eaten lunch.',
      'আমি ইতিমধ্যে দুপুরের খাবার খেয়েছি।',
    ),
    VerbExample('The bus has already left.', 'বাসটি ইতিমধ্যে ছেড়ে গেছে।'),
    VerbExample('He already knows the answer.', 'সে ইতিমধ্যে উত্তরটি জানে।'),
    VerbExample(
      'We have already met before.',
      'আমাদের ইতিমধ্যে আগে দেখা হয়েছে।',
    ),
  ],
  'adverb-022': [
    VerbExample('It is still raining.', 'এখনও বৃষ্টি হচ্ছে।'),
    VerbExample('She still lives in the village.', 'সে এখনও গ্রামে থাকে।'),
    VerbExample('Are you still working?', 'তুমি কি এখনও কাজ করছো?'),
    VerbExample('He still remembers me.', 'সে এখনও আমাকে মনে রেখেছে।'),
  ],
  'adverb-023': [
    VerbExample(
      'She has just left the house.',
      'সে মাত্রই বাড়ি থেকে বের হয়েছে।',
    ),
    VerbExample(
      'I just saw him in the market.',
      'আমি মাত্রই তাকে বাজারে দেখলাম।',
    ),
    VerbExample('The train has just arrived.', 'ট্রেনটি মাত্রই পৌঁছেছে।'),
    VerbExample('It is just five o\'clock.', 'ঠিক পাঁচটা বাজে।'),
  ],
  'adverb-024': [
    VerbExample('She has only one brother.', 'তার শুধুমাত্র একজন ভাই আছে।'),
    VerbExample('I only want a cup of tea.', 'আমি শুধুমাত্র এক কাপ চা চাই।'),
    VerbExample(
      'Only Rahim came to the party.',
      'শুধুমাত্র রহিম পার্টিতে এসেছিল।',
    ),
    VerbExample('We stayed only two days.', 'আমরা শুধুমাত্র দুই দিন ছিলাম।'),
  ],
  'adverb-025': [
    VerbExample('I also like bananas.', 'আমি কলাও পছন্দ করি।'),
    VerbExample('He also plays cricket.', 'সে ক্রিকেটও খেলে।'),
    VerbExample('She is also a teacher.', 'সেও একজন শিক্ষক।'),
    VerbExample('We also visited the museum.', 'আমরা জাদুঘরেও গিয়েছিলাম।'),
  ],
  'adverb-026': [
    VerbExample('She is really happy today.', 'সে আজ সত্যিই খুশি।'),
    VerbExample(
      'I really enjoyed the trip.',
      'আমি সত্যিই ভ্রমণটি উপভোগ করেছি।',
    ),
    VerbExample('He really works hard.', 'সে সত্যিই কঠোর পরিশ্রম করে।'),
    VerbExample(
      'This book is really interesting.',
      'এই বইটি সত্যিই আকর্ষণীয়।',
    ),
  ],
  'adverb-027': [
    VerbExample('He will probably come late.', 'সে সম্ভবত দেরি করে আসবে।'),
    VerbExample('She is probably at home.', 'সে সম্ভবত বাড়িতে আছে।'),
    VerbExample('We will probably win the match.', 'আমরা সম্ভবত ম্যাচটি জিতব।'),
    VerbExample('The shop is probably closed now.', 'দোকানটি সম্ভবত এখন বন্ধ।'),
  ],
  'adverb-028': [
    VerbExample(
      'She will certainly pass the exam.',
      'সে অবশ্যই পরীক্ষায় পাস করবে।',
    ),
    VerbExample('I certainly agree with you.', 'আমি অবশ্যই তোমার সাথে একমত।'),
    VerbExample('He certainly knows the way.', 'সে অবশ্যই পথটি জানে।'),
    VerbExample(
      'We will certainly come tomorrow.',
      'আমরা অবশ্যই আগামীকাল আসব।',
    ),
  ],
  'adverb-029': [
    VerbExample(
      'Maybe it will rain in the evening.',
      'হয়তো সন্ধ্যায় বৃষ্টি হবে।',
    ),
    VerbExample('Maybe she is busy now.', 'হয়তো সে এখন ব্যস্ত।'),
    VerbExample(
      'Maybe we can meet tomorrow.',
      'হয়তো আমরা আগামীকাল দেখা করতে পারি।',
    ),
    VerbExample('Maybe he forgot my name.', 'হয়তো সে আমার নাম ভুলে গেছে।'),
  ],
  'adverb-030': [
    VerbExample('Perhaps they are on the way.', 'সম্ভবত তারা পথে আছে।'),
    VerbExample('Perhaps he is ill today.', 'সম্ভবত সে আজ অসুস্থ।'),
    VerbExample(
      'Perhaps we should wait here.',
      'সম্ভবত আমাদের এখানে অপেক্ষা করা উচিত।',
    ),
    VerbExample(
      'Perhaps she likes this colour.',
      'সম্ভবত সে এই রঙটি পছন্দ করে।',
    ),
  ],
  'adverb-031': [
    VerbExample('Please speak slowly.', 'দয়া করে ধীরে ধীরে বলো।'),
    VerbExample('The bus moved slowly.', 'বাসটি ধীরে ধীরে চলল।'),
    VerbExample('She opened the door slowly.', 'সে ধীরে ধীরে দরজাটি খুলল।'),
    VerbExample(
      'Water flows slowly in this river.',
      'এই নদীতে পানি ধীরে ধীরে প্রবাহিত হয়।',
    ),
  ],
  'adverb-032': [
    VerbExample('She smiled happily.', 'সে আনন্দের সাথে হাসল।'),
    VerbExample(
      'They lived happily in the village.',
      'তারা গ্রামে আনন্দের সাথে বাস করত।',
    ),
    VerbExample(
      'The dog wagged its tail happily.',
      'কুকুরটি আনন্দের সাথে লেজ নাড়ল।',
    ),
    VerbExample(
      'We sang happily together.',
      'আমরা আনন্দের সাথে একসাথে গান গাইলাম।',
    ),
  ],
  'adverb-033': [
    VerbExample('Please sit quietly in class.', 'দয়া করে ক্লাসে চুপচাপ বসো।'),
    VerbExample('He closed the door quietly.', 'সে চুপচাপ দরজাটি বন্ধ করল।'),
    VerbExample('The baby slept quietly.', 'শিশুটি চুপচাপ ঘুমাল।'),
    VerbExample('She walked quietly into the room.', 'সে চুপচাপ ঘরে ঢুকল।'),
  ],
  'adverb-034': [
    VerbExample(
      'Do not speak loudly in the library.',
      'লাইব্রেরিতে জোরে কথা বলো না।',
    ),
    VerbExample('The bell rang loudly.', 'ঘণ্টাটি জোরে বাজল।'),
    VerbExample('He laughed loudly.', 'সে জোরে হাসল।'),
    VerbExample('She called her son loudly.', 'সে তার ছেলেকে জোরে ডাকল।'),
  ],
  'adverb-035': [
    VerbExample(
      'He solved the problem easily.',
      'সে সহজে সমস্যাটি সমাধান করেছে।',
    ),
    VerbExample('This door opens easily.', 'এই দরজাটি সহজে খোলে।'),
    VerbExample(
      'She can carry the bag easily.',
      'সে সহজে ব্যাগটি বহন করতে পারে।',
    ),
    VerbExample(
      'We found the house easily.',
      'আমরা সহজে বাড়িটি খুঁজে পেয়েছি।',
    ),
  ],
  'adverb-036': [
    VerbExample(
      'Study hard for the exam.',
      'পরীক্ষার জন্য কঠোরভাবে পড়াশোনা করো।',
    ),
    VerbExample('She tried hard to win.', 'সে জেতার জন্য কঠোর চেষ্টা করেছে।'),
    VerbExample('He pushed the door hard.', 'সে দরজাটি জোরে ধাক্কা দিল।'),
    VerbExample(
      'They trained hard every morning.',
      'তারা প্রতি সকালে কঠোর অনুশীলন করত।',
    ),
  ],
  'adverb-037': [
    VerbExample('He plays football well.', 'সে ভালোভাবে ফুটবল খেলে।'),
    VerbExample('She speaks English well.', 'সে ভালোভাবে ইংরেজি বলে।'),
    VerbExample('I hope you are well.', 'আশা করি তুমি ভালো আছো।'),
    VerbExample('The work was done well.', 'কাজটি ভালোভাবে করা হয়েছিল।'),
  ],
  'adverb-038': [
    VerbExample('Do not drive fast.', 'দ্রুত গাড়ি চালিয়ো না।'),
    VerbExample('She types very fast.', 'সে খুব দ্রুত টাইপ করে।'),
    VerbExample(
      'The river flows fast here.',
      'নদীটি এখানে দ্রুত প্রবাহিত হয়।',
    ),
    VerbExample('He finished the race fast.', 'সে দ্রুত দৌড় শেষ করেছে।'),
  ],
  'adverb-039': [
    VerbExample('Do not come late tomorrow.', 'আগামীকাল দেরিতে এসো না।'),
    VerbExample('The train arrived late.', 'ট্রেনটি দেরিতে পৌঁছেছে।'),
    VerbExample('She slept late last night.', 'সে গত রাতে দেরিতে ঘুমিয়েছে।'),
    VerbExample('We started late today.', 'আমরা আজ দেরিতে শুরু করেছি।'),
  ],
  'adverb-040': [
    VerbExample('I will try again.', 'আমি আবার চেষ্টা করব।'),
    VerbExample('She called me again.', 'সে আবার আমাকে ফোন করেছে।'),
    VerbExample('Let us meet again soon.', 'চলো শীঘ্রই আবার দেখা করি।'),
    VerbExample('He made the same mistake again.', 'সে আবার একই ভুল করেছে।'),
  ],
  'adverb-041': [
    VerbExample('Finally, the rain stopped.', 'অবশেষে বৃষ্টি থামল।'),
    VerbExample(
      'She finally found her keys.',
      'সে অবশেষে তার চাবি খুঁজে পেয়েছে।',
    ),
    VerbExample('We finally reached home.', 'আমরা অবশেষে বাড়ি পৌঁছেছি।'),
    VerbExample(
      'Finally, he agreed with us.',
      'অবশেষে সে আমাদের সাথে একমত হয়েছে।',
    ),
  ],
  'adverb-042': [
    VerbExample(
      'Suddenly, a dog ran across the road.',
      'হঠাৎ একটি কুকুর রাস্তা পার হয়ে দৌড়াল।',
    ),
    VerbExample('He suddenly felt ill.', 'সে হঠাৎ অসুস্থ বোধ করল।'),
    VerbExample(
      'Suddenly, the baby started crying.',
      'হঠাৎ শিশুটি কাঁদতে শুরু করল।',
    ),
    VerbExample('The weather changed suddenly.', 'আবহাওয়া হঠাৎ বদলে গেল।'),
  ],
  'adverb-043': [
    VerbExample('I recently bought a phone.', 'আমি সম্প্রতি একটি ফোন কিনেছি।'),
    VerbExample(
      'She recently started a new job.',
      'সে সম্প্রতি নতুন চাকরি শুরু করেছে।',
    ),
    VerbExample(
      'We recently visited Cox\'s Bazar.',
      'আমরা সম্প্রতি কক্সবাজারে গিয়েছিলাম।',
    ),
    VerbExample('He has recently become a father.', 'সে সম্প্রতি বাবা হয়েছে।'),
  ],
  'adverb-044': [
    VerbExample(
      'Please call a doctor immediately.',
      'দয়া করে তৎক্ষণাৎ একজন ডাক্তার ডাকো।',
    ),
    VerbExample('She answered immediately.', 'সে তৎক্ষণাৎ উত্তর দিয়েছে।'),
    VerbExample('Stop the car immediately.', 'তৎক্ষণাৎ গাড়িটি থামাও।'),
    VerbExample(
      'He left the room immediately.',
      'সে তৎক্ষণাৎ ঘর থেকে বের হয়ে গেল।',
    ),
  ],
  'adverb-045': [
    VerbExample('That is exactly right.', 'সেটি ঠিকঠাক সঠিক।'),
    VerbExample(
      'She looks exactly like her mother.',
      'সে হুবহু তার মায়ের মতো দেখতে।',
    ),
    VerbExample('Tell me exactly what happened.', 'ঠিকঠাক বলো কী হয়েছিল।'),
    VerbExample('It is exactly ten o\'clock.', 'ঠিক দশটা বাজে।'),
  ],
  'adverb-046': [
    VerbExample(
      'I like tea, especially in winter.',
      'আমি চা পছন্দ করি, বিশেষ করে শীতে।',
    ),
    VerbExample(
      'She is good at maths, especially algebra.',
      'সে গণিতে ভালো, বিশেষ করে বীজগণিতে।',
    ),
    VerbExample(
      'Drive carefully, especially at night.',
      'যত্নসহকারে গাড়ি চালাও, বিশেষ করে রাতে।',
    ),
    VerbExample(
      'He loves animals, especially dogs.',
      'সে প্রাণী পছন্দ করে, বিশেষ করে কুকুর।',
    ),
  ],
  'adverb-047': [
    VerbExample(
      'Generally, people here are friendly.',
      'সাধারণভাবে এখানকার মানুষ বন্ধুসুলভ।',
    ),
    VerbExample('He generally comes on time.', 'সে সাধারণভাবে সময়মতো আসে।'),
    VerbExample(
      'Generally, it rains a lot in June.',
      'সাধারণভাবে জুন মাসে অনেক বৃষ্টি হয়।',
    ),
    VerbExample(
      'She generally drinks tea without sugar.',
      'সে সাধারণভাবে চিনি ছাড়া চা পান করে।',
    ),
  ],
  'adverb-048': [
    VerbExample('Actually, I do not know him.', 'আসলে আমি তাকে চিনি না।'),
    VerbExample('Actually, the shop is closed today.', 'আসলে দোকানটি আজ বন্ধ।'),
    VerbExample(
      'He actually lives near the school.',
      'সে আসলে স্কুলের কাছে থাকে।',
    ),
    VerbExample(
      'Actually, I liked the movie.',
      'আসলে সিনেমাটি আমার ভালো লেগেছে।',
    ),
  ],
  // ---- preposition ----
  'preposition-001': [
    VerbExample('She lives in Dhaka.', 'সে ঢাকায় থাকে।'),
    VerbExample(
      'The keys are in my pocket.',
      'চাবিগুলো আমার পকেটের ভিতরে আছে।',
    ),
    VerbExample('We will meet in the morning.', 'আমরা সকালে দেখা করব।'),
    VerbExample('There is milk in the glass.', 'গ্লাসে দুধ আছে।'),
  ],
  'preposition-002': [
    VerbExample('The picture is on the wall.', 'ছবিটি দেয়ালের উপরে আছে।'),
    VerbExample('He sat on the chair.', 'সে চেয়ারের উপরে বসল।'),
    VerbExample('We will go on Friday.', 'আমরা শুক্রবারে যাব।'),
    VerbExample('There is a pen on the desk.', 'ডেস্কের উপরে একটি কলম আছে।'),
  ],
  'preposition-003': [
    VerbExample('The meeting is at ten o\'clock.', 'সভাটি দশটায়।'),
    VerbExample('She is waiting at the gate.', 'সে গেটে অপেক্ষা করছে।'),
    VerbExample('Look at the sky.', 'আকাশের দিকে তাকাও।'),
    VerbExample('He works at a bank.', 'সে একটি ব্যাংকে কাজ করে।'),
  ],
  'preposition-004': [
    VerbExample('She gave the book to me.', 'সে বইটি আমাকে দিয়েছে।'),
    VerbExample('We walked to the market.', 'আমরা বাজারের দিকে হাঁটলাম।'),
    VerbExample('Please listen to me.', 'দয়া করে আমার কথা শোনো।'),
    VerbExample('He went to Dhaka yesterday.', 'সে গতকাল ঢাকায় গিয়েছিল।'),
  ],
  'preposition-005': [
    VerbExample(
      'I received a letter from my friend.',
      'আমি আমার বন্ধুর কাছ থেকে একটি চিঠি পেয়েছি।',
    ),
    VerbExample('The train starts from here.', 'ট্রেনটি এখান থেকে শুরু হয়।'),
    VerbExample(
      'She took the book from the table.',
      'সে টেবিল থেকে বইটি নিয়েছে।',
    ),
    VerbExample(
      'We work from morning to evening.',
      'আমরা সকাল থেকে সন্ধ্যা পর্যন্ত কাজ করি।',
    ),
  ],
  'preposition-006': [
    VerbExample('She went with her mother.', 'সে তার মায়ের সাথে গিয়েছিল।'),
    VerbExample('Cut the fruit with a knife.', 'ছুরি দিয়ে ফলটি কাটো।'),
    VerbExample('I agree with you.', 'আমি তোমার সাথে একমত।'),
    VerbExample('He lives with his brother.', 'সে তার ভাইয়ের সাথে থাকে।'),
  ],
  'preposition-007': [
    VerbExample('Do not go without me.', 'আমাকে ছাড়া যেয়ো না।'),
    VerbExample('She drinks tea without sugar.', 'সে চিনি ছাড়া চা পান করে।'),
    VerbExample(
      'We cannot live without water.',
      'আমরা পানি ছাড়া বাঁচতে পারি না।',
    ),
    VerbExample('He left without saying goodbye.', 'সে বিদায় না বলে চলে গেল।'),
  ],
  'preposition-008': [
    VerbExample('We travelled by bus.', 'আমরা বাসে ভ্রমণ করেছি।'),
    VerbExample('The house is by the river.', 'বাড়িটি নদীর পাশে।'),
    VerbExample('She came by train.', 'সে ট্রেনে এসেছে।'),
    VerbExample(
      'Please finish it by tomorrow.',
      'দয়া করে আগামীকালের মধ্যে এটি শেষ করো।',
    ),
  ],
  'preposition-009': [
    VerbExample(
      'I bought flowers for my mother.',
      'আমি আমার মায়ের জন্য ফুল কিনেছি।',
    ),
    VerbExample('We waited for the bus.', 'আমরা বাসের জন্য অপেক্ষা করেছি।'),
    VerbExample('This chair is for guests.', 'এই চেয়ারটি অতিথিদের জন্য।'),
    VerbExample('Thank you for your help.', 'তোমার সাহায্যের জন্য ধন্যবাদ।'),
  ],
  'preposition-010': [
    VerbExample('The colour of the shirt is blue.', 'শার্টটির রঙ নীল।'),
    VerbExample('She is a friend of mine.', 'সে আমার একজন বন্ধু।'),
    VerbExample('A cup of tea, please.', 'দয়া করে এক কাপ চা দিন।'),
    VerbExample('The end of the road is near.', 'রাস্তার শেষ প্রান্ত কাছে।'),
  ],
  'preposition-011': [
    VerbExample(
      'We talked about the exam.',
      'আমরা পরীক্ষা সম্পর্কে কথা বলেছি।',
    ),
    VerbExample('This book is about animals.', 'এই বইটি প্রাণীদের সম্পর্কে।'),
    VerbExample(
      'He arrived at about five o\'clock.',
      'সে প্রায় পাঁচটায় পৌঁছেছে।',
    ),
    VerbExample('She asked about you.', 'সে তোমার সম্পর্কে জিজ্ঞেস করেছে।'),
  ],
  'preposition-012': [
    VerbExample('The sun is above the hills.', 'সূর্য পাহাড়ের উপরে।'),
    VerbExample('Hang the clock above the door.', 'দরজার উপরে ঘড়িটি ঝুলাও।'),
    VerbExample('His marks are above average.', 'তার নম্বর গড়ের উপরে।'),
    VerbExample('Clouds are above us.', 'মেঘ আমাদের উপরে আছে।'),
  ],
  'preposition-013': [
    VerbExample('The temperature is below zero.', 'তাপমাত্রা শূন্যের নিচে।'),
    VerbExample(
      'Write your name below the line.',
      'লাইনের নিচে তোমার নাম লেখো।',
    ),
    VerbExample(
      'The valley lies below the hills.',
      'উপত্যকাটি পাহাড়ের নিচে অবস্থিত।',
    ),
    VerbExample('His marks are below average.', 'তার নম্বর গড়ের নিচে।'),
  ],
  'preposition-014': [
    VerbExample('The shoes are under the bed.', 'জুতোগুলো বিছানার নিচে আছে।'),
    VerbExample('We sat under a big tree.', 'আমরা একটি বড় গাছের নিচে বসলাম।'),
    VerbExample(
      'The river flows under the bridge.',
      'নদীটি সেতুর নিচ দিয়ে প্রবাহিত হয়।',
    ),
    VerbExample('He hid under the table.', 'সে টেবিলের নিচে লুকাল।'),
  ],
  'preposition-015': [
    VerbExample(
      'She put a cloth over the table.',
      'সে টেবিলের উপরে একটি কাপড় রাখল।',
    ),
    VerbExample('He jumped over the wall.', 'সে দেয়ালের উপর দিয়ে লাফ দিল।'),
    VerbExample('The bridge is over the river.', 'সেতুটি নদীর উপরে।'),
    VerbExample(
      'Birds flew over our heads.',
      'পাখিরা আমাদের মাথার উপর দিয়ে উড়ে গেল।',
    ),
  ],
  'preposition-016': [
    VerbExample('Sit between Rahim and Karim.', 'রহিম ও করিমের মাঝে বসো।'),
    VerbExample('The road is between two fields.', 'রাস্তাটি দুটি মাঠের মাঝে।'),
    VerbExample(
      'She stood between her parents.',
      'সে তার বাবা-মায়ের মাঝে দাঁড়াল।',
    ),
    VerbExample(
      'Choose between tea and coffee.',
      'চা ও কফির মাঝে একটি বেছে নাও।',
    ),
  ],
  'preposition-017': [
    VerbExample('The house is among the trees.', 'বাড়িটি গাছগুলোর মাঝে।'),
    VerbExample(
      'She found her pen among the books.',
      'সে বইগুলোর মাঝে তার কলম খুঁজে পেয়েছে।',
    ),
    VerbExample(
      'Divide the mangoes among the children.',
      'বাচ্চাদের মাঝে আমগুলো ভাগ করে দাও।',
    ),
    VerbExample('He is popular among students.', 'সে ছাত্রদের মাঝে জনপ্রিয়।'),
  ],
  'preposition-018': [
    VerbExample('The car is behind the gate.', 'গাড়িটি গেটের পিছনে আছে।'),
    VerbExample('She hid behind the door.', 'সে দরজার পিছনে লুকাল।'),
    VerbExample('He walked behind me.', 'সে আমার পিছনে হাঁটল।'),
    VerbExample(
      'The sun went behind the clouds.',
      'সূর্য মেঘের পিছনে চলে গেল।',
    ),
  ],
  'preposition-019': [
    VerbExample('He stood in front of the class.', 'সে ক্লাসের সামনে দাঁড়াল।'),
    VerbExample(
      'A bus stopped in front of the shop.',
      'দোকানের সামনে একটি বাস থামল।',
    ),
    VerbExample(
      'Do not park in front of the gate.',
      'গেটের সামনে গাড়ি রেখো না।',
    ),
    VerbExample('She sat in front of me.', 'সে আমার সামনে বসল।'),
  ],
  'preposition-020': [
    VerbExample('The school is beside the park.', 'স্কুলটি পার্কের পাশে।'),
    VerbExample(
      'He put the bag beside the chair.',
      'সে ব্যাগটি চেয়ারের পাশে রাখল।',
    ),
    VerbExample('She walked beside her father.', 'সে তার বাবার পাশে হাঁটল।'),
    VerbExample(
      'A river flows beside the village.',
      'গ্রামের পাশ দিয়ে একটি নদী প্রবাহিত হয়।',
    ),
  ],
  'preposition-021': [
    VerbExample('Do not go near the fire.', 'আগুনের কাছে যেয়ো না।'),
    VerbExample('The station is near the market.', 'স্টেশনটি বাজারের কাছে।'),
    VerbExample('She sat near the window.', 'সে জানালার কাছে বসল।'),
    VerbExample('We live near the river.', 'আমরা নদীর কাছে থাকি।'),
  ],
  'preposition-022': [
    VerbExample('The hospital is far from here.', 'হাসপাতালটি এখান থেকে দূরে।'),
    VerbExample(
      'He lives far from his family.',
      'সে তার পরিবার থেকে দূরে থাকে।',
    ),
    VerbExample(
      'Keep the medicine far from children.',
      'ওষুধটি বাচ্চাদের থেকে দূরে রাখো।',
    ),
    VerbExample(
      'Our school is not far from home.',
      'আমাদের স্কুল বাড়ি থেকে দূরে নয়।',
    ),
  ],
  'preposition-023': [
    VerbExample('The cat is inside the box.', 'বিড়ালটি বাক্সের ভিতরে আছে।'),
    VerbExample('Please come inside the house.', 'দয়া করে বাড়ির ভিতরে এসো।'),
    VerbExample('There is water inside the bottle.', 'বোতলের ভিতরে পানি আছে।'),
    VerbExample(
      'She kept the money inside her bag.',
      'সে টাকাটি তার ব্যাগের ভিতরে রেখেছে।',
    ),
  ],
  'preposition-024': [
    VerbExample(
      'Children are playing outside the school.',
      'বাচ্চারা স্কুলের বাইরে খেলছে।',
    ),
    VerbExample(
      'He parked the car outside the gate.',
      'সে গেটের বাইরে গাড়িটি রেখেছে।',
    ),
    VerbExample(
      'Do not stand outside the shop.',
      'দোকানের বাইরে দাঁড়িয়ে থেকো না।',
    ),
    VerbExample(
      'She waited outside the office.',
      'সে অফিসের বাইরে অপেক্ষা করেছে।',
    ),
  ],
  'preposition-025': [
    VerbExample('Pour the water into the glass.', 'গ্লাসের ভিতরে পানি ঢালো।'),
    VerbExample(
      'She put the book into her bag.',
      'সে বইটি তার ব্যাগের ভিতরে রাখল।',
    ),
    VerbExample(
      'The cat jumped into the box.',
      'বিড়ালটি বাক্সের ভিতরে লাফ দিল।',
    ),
    VerbExample(
      'He threw the ball into the river.',
      'সে বলটি নদীর ভিতরে ছুঁড়ে দিল।',
    ),
  ],
  'preposition-026': [
    VerbExample(
      'He took the book out of the bag.',
      'সে ব্যাগ থেকে বইটি বের করল।',
    ),
    VerbExample(
      'The bird flew out of the cage.',
      'পাখিটি খাঁচা থেকে বের হয়ে উড়ে গেল।',
    ),
    VerbExample(
      'She poured water out of the bottle.',
      'সে বোতল থেকে পানি ঢেলে বের করল।',
    ),
    VerbExample(
      'They walked out of the classroom.',
      'তারা শ্রেণিকক্ষ থেকে বের হয়ে হাঁটল।',
    ),
  ],
  'preposition-027': [
    VerbExample(
      'Light comes through the window.',
      'জানালার মধ্য দিয়ে আলো আসে।',
    ),
    VerbExample(
      'The train passed through a tunnel.',
      'ট্রেনটি একটি সুড়ঙ্গের মধ্য দিয়ে গেল।',
    ),
    VerbExample('She looked through the glass.', 'সে কাচের মধ্য দিয়ে তাকাল।'),
    VerbExample(
      'We drove through the village.',
      'আমরা গ্রামের মধ্য দিয়ে গাড়ি চালালাম।',
    ),
  ],
  'preposition-028': [
    VerbExample(
      'There is a bridge across the river.',
      'নদীর পার হয়ে একটি সেতু আছে।',
    ),
    VerbExample('He walked across the field.', 'সে মাঠ পার হয়ে হাঁটল।'),
    VerbExample('She ran across the road.', 'সে দৌড়ে রাস্তা পার হলো।'),
    VerbExample(
      'We travelled across the country.',
      'আমরা দেশ পার হয়ে ভ্রমণ করেছি।',
    ),
  ],
  'preposition-029': [
    VerbExample('Trees stand along the river.', 'নদী বরাবর গাছ দাঁড়িয়ে আছে।'),
    VerbExample('We walked along the beach.', 'আমরা সমুদ্রসৈকত বরাবর হাঁটলাম।'),
    VerbExample(
      'Houses are built along this street.',
      'এই রাস্তা বরাবর বাড়ি তৈরি করা হয়েছে।',
    ),
    VerbExample(
      'She rode her bicycle along the canal.',
      'সে খাল বরাবর সাইকেল চালাল।',
    ),
  ],
  'preposition-030': [
    VerbExample(
      'Children sat around the teacher.',
      'বাচ্চারা শিক্ষকের চারপাশে বসল।',
    ),
    VerbExample(
      'We travelled around the city.',
      'আমরা শহরের চারপাশে ভ্রমণ করেছি।',
    ),
    VerbExample(
      'There is a fence around the garden.',
      'বাগানের চারপাশে একটি বেড়া আছে।',
    ),
    VerbExample('She looked around the room.', 'সে ঘরের চারপাশে তাকাল।'),
  ],
  'preposition-031': [
    VerbExample('Come before eight o\'clock.', 'আটটার আগে এসো।'),
    VerbExample('He left before lunch.', 'সে দুপুরের খাবারের আগে চলে গেছে।'),
    VerbExample('Read the book before the exam.', 'পরীক্ষার আগে বইটি পড়ো।'),
    VerbExample('She stood before the mirror.', 'সে আয়নার সামনে দাঁড়াল।'),
  ],
  'preposition-032': [
    VerbExample('We will meet after the class.', 'ক্লাসের পরে আমরা দেখা করব।'),
    VerbExample('He came after dinner.', 'সে রাতের খাবারের পরে এসেছে।'),
    VerbExample(
      'She rested after the long walk.',
      'দীর্ঘ হাঁটার পরে সে বিশ্রাম নিয়েছে।',
    ),
    VerbExample('The shop opens after nine.', 'দোকানটি নয়টার পরে খোলে।'),
  ],
  'preposition-033': [
    VerbExample(
      'Do not talk during the exam.',
      'পরীক্ষার সময়কালে কথা বলো না।',
    ),
    VerbExample(
      'She slept during the journey.',
      'ভ্রমণের সময়কালে সে ঘুমিয়েছে।',
    ),
    VerbExample(
      'We stayed home during the rain.',
      'বৃষ্টির সময়কালে আমরা বাড়িতে ছিলাম।',
    ),
    VerbExample(
      'He worked during the holidays.',
      'ছুটির সময়কালে সে কাজ করেছে।',
    ),
  ],
  'preposition-034': [
    VerbExample(
      'I have known him since childhood.',
      'আমি শৈশব থেকে তাকে চিনি।',
    ),
    VerbExample('She has been ill since Monday.', 'সে সোমবার থেকে অসুস্থ।'),
    VerbExample(
      'We have lived here since last year.',
      'আমরা গত বছর থেকে এখানে থাকি।',
    ),
    VerbExample('It has rained since morning.', 'সকাল থেকে বৃষ্টি হচ্ছে।'),
  ],
  'preposition-035': [
    VerbExample('The shop is open until nine.', 'দোকানটি নয়টা পর্যন্ত খোলা।'),
    VerbExample('He worked until midnight.', 'সে মধ্যরাত পর্যন্ত কাজ করেছে।'),
    VerbExample('Stay here until evening.', 'সন্ধ্যা পর্যন্ত এখানে থাকো।'),
    VerbExample(
      'We waited until the rain stopped.',
      'বৃষ্টি থামা পর্যন্ত আমরা অপেক্ষা করেছি।',
    ),
  ],
  'preposition-036': [
    VerbExample('He leaned against the wall.', 'সে দেয়ালের গায়ে হেলান দিল।'),
    VerbExample(
      'She spoke against the plan.',
      'সে পরিকল্পনার বিরুদ্ধে কথা বলেছে।',
    ),
    VerbExample(
      'The ladder is against the house.',
      'মইটি বাড়ির গায়ে ঠেস দেওয়া আছে।',
    ),
    VerbExample(
      'We must fight against injustice.',
      'আমাদের অন্যায়ের বিরুদ্ধে লড়তে হবে।',
    ),
  ],
  'preposition-037': [
    VerbExample('The dog ran towards me.', 'কুকুরটি আমার দিকে দৌড়াল।'),
    VerbExample('She turned towards the door.', 'সে দরজার দিকে ফিরল।'),
    VerbExample('We walked towards the river.', 'আমরা নদীর দিকে হাঁটলাম।'),
    VerbExample('He is kind towards animals.', 'সে প্রাণীদের প্রতি দয়ালু।'),
  ],
  'preposition-038': [
    VerbExample(
      'She placed the plate upon the table.',
      'সে প্লেটটি টেবিলের উপরে রাখল।',
    ),
    VerbExample('Snow fell upon the hills.', 'পাহাড়ের উপরে তুষার পড়ল।'),
    VerbExample('He sat upon the stone.', 'সে পাথরের উপরে বসল।'),
    VerbExample('The cat slept upon the mat.', 'বিড়ালটি মাদুরের উপরে ঘুমাল।'),
  ],
  'preposition-039': [
    VerbExample('Answer within ten minutes.', 'দশ মিনিটের মধ্যে উত্তর দাও।'),
    VerbExample('The shop is within the market.', 'দোকানটি বাজারের মধ্যে।'),
    VerbExample('We will return within an hour.', 'আমরা এক ঘণ্টার মধ্যে ফিরব।'),
    VerbExample('Stay within the house today.', 'আজ বাড়ির মধ্যে থাকো।'),
  ],
  'preposition-040': [
    VerbExample('The hills are beyond the fields.', 'পাহাড়গুলো মাঠ পেরিয়ে।'),
    VerbExample('His house is beyond the bridge.', 'তার বাড়ি সেতু পেরিয়ে।'),
    VerbExample('Do not go beyond the gate.', 'গেট পেরিয়ে যেয়ো না।'),
    VerbExample(
      'The sea lies beyond the forest.',
      'বন পেরিয়ে সমুদ্র অবস্থিত।',
    ),
  ],
  'preposition-041': [
    VerbExample(
      'All the shops are open except this one.',
      'এটি ছাড়া সব দোকান খোলা।',
    ),
    VerbExample(
      'I like all fruits except papaya.',
      'পেঁপে ছাড়া আমি সব ফল পছন্দ করি।',
    ),
    VerbExample(
      'He works every day except Friday.',
      'শুক্রবার ছাড়া সে প্রতিদিন কাজ করে।',
    ),
    VerbExample('Nobody knew except me.', 'আমি ছাড়া কেউ জানত না।'),
  ],
  'preposition-042': [
    VerbExample('He looks like his father.', 'সে তার বাবার মতো দেখতে।'),
    VerbExample(
      'The baby sleeps like an angel.',
      'শিশুটি ফেরেশতার মতো ঘুমায়।',
    ),
    VerbExample('She runs like the wind.', 'সে বাতাসের মতো দৌড়ায়।'),
    VerbExample('This tastes like mango juice.', 'এটির স্বাদ আমের রসের মতো।'),
  ],
  'preposition-043': [
    VerbExample(
      'Unlike me, she loves spicy food.',
      'আমার বিপরীতে, সে ঝাল খাবার পছন্দ করে।',
    ),
    VerbExample(
      'Unlike yesterday, today is sunny.',
      'গতকালের বিপরীতে, আজ রৌদ্রোজ্জ্বল।',
    ),
    VerbExample(
      'Unlike his sister, he hates reading.',
      'তার বোনের বিপরীতে, সে পড়া অপছন্দ করে।',
    ),
    VerbExample(
      'Unlike other shops, this one opens early.',
      'অন্য দোকানের বিপরীতে, এটি আগেভাগে খোলে।',
    ),
  ],
  'preposition-044': [
    VerbExample(
      'He earns five hundred taka per day.',
      'সে প্রতিদিন পাঁচশ টাকা আয় করে।',
    ),
    VerbExample(
      'The car runs sixty kilometres per hour.',
      'গাড়িটি প্রতি ঘণ্টায় ষাট কিলোমিটার চলে।',
    ),
    VerbExample(
      'She takes medicine twice per day.',
      'সে প্রতিদিন দুইবার ওষুধ খায়।',
    ),
    VerbExample(
      'The price is fifty taka per kilogram.',
      'প্রতি কেজির দাম পঞ্চাশ টাকা।',
    ),
  ],
  'preposition-045': [
    VerbExample(
      'She sent the message via email.',
      'সে ইমেইলের মাধ্যমে বার্তাটি পাঠিয়েছে।',
    ),
    VerbExample(
      'We went to Chattogram via Cumilla.',
      'আমরা কুমিল্লা হয়ে চট্টগ্রামে গিয়েছি।',
    ),
    VerbExample(
      'He paid via mobile banking.',
      'সে মোবাইল ব্যাংকিংয়ের মাধ্যমে টাকা দিয়েছে।',
    ),
    VerbExample(
      'The goods arrived via ship.',
      'পণ্যগুলো জাহাজের মাধ্যমে এসেছে।',
    ),
  ],
  'preposition-046': [
    VerbExample('He climbed onto the roof.', 'সে ছাদের উপর উঠল।'),
    VerbExample(
      'She put the bag onto the chair.',
      'সে ব্যাগটি চেয়ারের উপরে রাখল।',
    ),
    VerbExample('The dog jumped onto the bed.', 'কুকুরটি বিছানার উপর লাফ দিল।'),
    VerbExample('Pour the rice onto the plate.', 'প্লেটের উপরে ভাত ঢালো।'),
  ],
  'preposition-047': [
    VerbExample('Take the book off the table.', 'টেবিল থেকে বইটি সরাও।'),
    VerbExample('He got off the bus.', 'সে বাস থেকে নামল।'),
    VerbExample('She took off her shoes.', 'সে তার জুতো খুলল।'),
    VerbExample('Keep off the grass.', 'ঘাস থেকে দূরে থাকো।'),
  ],
  'preposition-048': [
    VerbExample(
      'The bus went past the school.',
      'বাসটি স্কুলের পাশ দিয়ে গেল।',
    ),
    VerbExample('It is half past six.', 'সাড়ে ছয়টা বাজে।'),
    VerbExample(
      'She ran past me quickly.',
      'সে দ্রুত আমার পাশ দিয়ে দৌড়ে গেল।',
    ),
    VerbExample(
      'We drove past the market.',
      'আমরা বাজারের পাশ দিয়ে গাড়ি চালালাম।',
    ),
  ],
  'preposition-049': [
    VerbExample('She sat opposite me.', 'সে আমার বিপরীতে বসল।'),
    VerbExample(
      'Our house is opposite the park.',
      'আমাদের বাড়ি পার্কের উল্টো দিকে।',
    ),
    VerbExample('He lives opposite the mosque.', 'সে মসজিদের উল্টো দিকে থাকে।'),
    VerbExample(
      'The shop opposite the station is closed.',
      'স্টেশনের উল্টো দিকের দোকানটি বন্ধ।',
    ),
  ],
  'preposition-050': [
    VerbExample(
      'The boat passed beneath the bridge.',
      'নৌকাটি সেতুর নিচ দিয়ে গেল।',
    ),
    VerbExample(
      'She hid the letter beneath the pillow.',
      'সে চিঠিটি বালিশের নিচে লুকাল।',
    ),
    VerbExample('We sat beneath the mango tree.', 'আমরা আমগাছের নিচে বসলাম।'),
    VerbExample(
      'The ground beneath our feet was wet.',
      'আমাদের পায়ের নিচের মাটি ভেজা ছিল।',
    ),
  ],
  'preposition-051': [
    VerbExample(
      'Besides rice, we bought vegetables.',
      'ভাত ছাড়াও আমরা সবজি কিনেছি।',
    ),
    VerbExample(
      'Besides being a teacher, she writes books.',
      'শিক্ষক হওয়া ছাড়াও সে বই লেখে।',
    ),
    VerbExample('Besides Rahim, Karim also came.', 'রহিম ছাড়াও করিমও এসেছিল।'),
    VerbExample(
      'Besides tea, they served biscuits.',
      'চা ছাড়াও তারা বিস্কুট দিয়েছিল।',
    ),
  ],
  'preposition-052': [
    VerbExample('She wrote regarding the job.', 'সে চাকরি সম্পর্কে লিখেছে।'),
    VerbExample(
      'He called regarding the meeting.',
      'সে সভা সম্পর্কে ফোন করেছে।',
    ),
    VerbExample(
      'We had a discussion regarding the plan.',
      'আমরা পরিকল্পনা সম্পর্কে আলোচনা করেছি।',
    ),
    VerbExample(
      'I have a question regarding this book.',
      'এই বই সম্পর্কে আমার একটি প্রশ্ন আছে।',
    ),
  ],
  'preposition-053': [
    VerbExample(
      'Despite being tired, he kept working.',
      'ক্লান্ত হওয়া সত্ত্বেও সে কাজ চালিয়ে গেল।',
    ),
    VerbExample(
      'Despite the heat, they played outside.',
      'গরম সত্ত্বেও তারা বাইরে খেলেছে।',
    ),
    VerbExample('She smiled despite her pain.', 'ব্যথা সত্ত্বেও সে হাসল।'),
    VerbExample(
      'Despite his age, he walks daily.',
      'বয়স সত্ত্বেও সে প্রতিদিন হাঁটে।',
    ),
  ],
  'preposition-054': [
    VerbExample(
      'Flowers bloom throughout the year.',
      'সারা বছর জুড়ে ফুল ফোটে।',
    ),
    VerbExample(
      'She worked throughout the night.',
      'সে সারা রাত জুড়ে কাজ করেছে।',
    ),
    VerbExample(
      'It rained throughout the week.',
      'সারা সপ্তাহ জুড়ে বৃষ্টি হয়েছে।',
    ),
    VerbExample(
      'Music played throughout the festival.',
      'উৎসব জুড়ে সঙ্গীত বেজেছে।',
    ),
  ],
  'preposition-055': [
    VerbExample(
      'The cat hid underneath the bed.',
      'বিড়ালটি বিছানার নিচে লুকাল।',
    ),
    VerbExample(
      'She found a coin underneath the chair.',
      'সে চেয়ারের নিচে একটি মুদ্রা পেয়েছে।',
    ),
    VerbExample(
      'Water flows underneath the bridge.',
      'সেতুর নিচে পানি প্রবাহিত হয়।',
    ),
    VerbExample(
      'He put the box underneath the table.',
      'সে বাক্সটি টেবিলের নিচে রাখল।',
    ),
  ],
  'preposition-056': [
    VerbExample(
      'The house stands amid green fields.',
      'বাড়িটি সবুজ মাঠের মাঝে দাঁড়িয়ে আছে।',
    ),
    VerbExample(
      'He spoke amid loud noise.',
      'জোরালো শব্দের মাঝে সে কথা বলেছে।',
    ),
    VerbExample('She walked amid the trees.', 'সে গাছগুলোর মাঝে হাঁটল।'),
    VerbExample(
      'They celebrated amid great joy.',
      'মহা আনন্দের মাঝে তারা উদযাপন করেছে।',
    ),
  ],
  // ---- conjunction ----
  'conjunction-001': [
    VerbExample(
      'Rahim reads books and writes stories.',
      'রহিম বই পড়ে এবং গল্প লেখে।',
    ),
    VerbExample(
      'The sun rose and the birds began to sing.',
      'সূর্য উঠল এবং পাখিরা গান গাইতে শুরু করল।',
    ),
    VerbExample(
      'She bought a pen and a notebook.',
      'সে একটি কলম ও একটি খাতা কিনল।',
    ),
    VerbExample(
      'We ate rice and drank water.',
      'আমরা ভাত খেলাম ও পানি পান করলাম।',
    ),
  ],
  'conjunction-002': [
    VerbExample(
      'The bag is small but very strong.',
      'ব্যাগটি ছোট কিন্তু খুব মজবুত।',
    ),
    VerbExample(
      'I called him, but he did not answer.',
      'আমি তাকে ফোন করলাম, কিন্তু সে উত্তর দিল না।',
    ),
    VerbExample(
      'She wanted to play, but it was raining.',
      'সে খেলতে চেয়েছিল, কিন্তু বৃষ্টি হচ্ছিল।',
    ),
    VerbExample('The road is long but safe.', 'রাস্তাটি লম্বা কিন্তু নিরাপদ।'),
  ],
  'conjunction-003': [
    VerbExample('Will you walk or take a bus?', 'তুমি হাঁটবে নাকি বাসে যাবে?'),
    VerbExample(
      'You can read a book or watch TV.',
      'তুমি বই পড়তে পারো অথবা টিভি দেখতে পারো।',
    ),
    VerbExample('Is this your pen or mine?', 'এটি তোমার কলম নাকি আমার?'),
    VerbExample(
      'Hurry up, or we will be late.',
      'তাড়াতাড়ি করো, নইলে আমাদের দেরি হয়ে যাবে।',
    ),
  ],
  'conjunction-004': [
    VerbExample(
      'I was hungry, so I ate an apple.',
      'আমার ক্ষুধা পেয়েছিল, তাই আমি একটি আপেল খেলাম।',
    ),
    VerbExample(
      'The shop was closed, so we went home.',
      'দোকানটি বন্ধ ছিল, তাই আমরা বাড়ি গেলাম।',
    ),
    VerbExample(
      'She studied hard, so she passed.',
      'সে মন দিয়ে পড়েছিল, তাই সে পাস করল।',
    ),
    VerbExample(
      'It is late, so let us sleep.',
      'দেরি হয়ে গেছে, তাই চলো ঘুমাই।',
    ),
  ],
  'conjunction-005': [
    VerbExample(
      'I stayed home because I felt sick.',
      'আমি বাড়িতে থাকলাম কারণ আমি অসুস্থ বোধ করছিলাম।',
    ),
    VerbExample(
      'She smiled because she got a gift.',
      'সে হাসল কারণ সে একটি উপহার পেয়েছিল।',
    ),
    VerbExample(
      'We ran because the bus was leaving.',
      'আমরা দৌড়ালাম কারণ বাসটি ছেড়ে যাচ্ছিল।',
    ),
    VerbExample(
      'He drinks water because he is thirsty.',
      'সে পানি পান করে কারণ তার তৃষ্ণা পেয়েছে।',
    ),
  ],
  'conjunction-006': [
    VerbExample(
      'Although he is small, he is very brave.',
      'সে ছোট হলেও খুব সাহসী।',
    ),
    VerbExample(
      'Although the book was old, I liked it.',
      'বইটি পুরোনো হলেও আমার ভালো লেগেছিল।',
    ),
    VerbExample(
      'Although she was tired, she finished the work.',
      'সে ক্লান্ত হলেও কাজটি শেষ করল।',
    ),
    VerbExample(
      'Although it was late, they kept playing.',
      'দেরি হলেও তারা খেলা চালিয়ে গেল।',
    ),
  ],
  'conjunction-007': [
    VerbExample(
      'Though the room is small, it is clean.',
      'ঘরটি ছোট হলেও পরিষ্কার।',
    ),
    VerbExample(
      'Though he tried hard, he could not win.',
      'সে অনেক চেষ্টা করলেও জিততে পারল না।',
    ),
    VerbExample(
      'Though it is expensive, I will buy it.',
      'এটি দামি হলেও আমি কিনব।',
    ),
    VerbExample(
      'Though she is busy, she helps others.',
      'সে ব্যস্ত হলেও অন্যদের সাহায্য করে।',
    ),
  ],
  'conjunction-008': [
    VerbExample(
      'If you study, you will learn.',
      'যদি তুমি পড়াশোনা করো, তুমি শিখবে।',
    ),
    VerbExample(
      'If he comes, we will play together.',
      'যদি সে আসে, আমরা একসাথে খেলব।',
    ),
    VerbExample(
      'Call me if you need help.',
      'তোমার সাহায্য দরকার হলে আমাকে ফোন করো।',
    ),
    VerbExample(
      'If the sun shines, we will go out.',
      'যদি রোদ ওঠে, আমরা বাইরে যাব।',
    ),
  ],
  'conjunction-009': [
    VerbExample(
      'We cannot go unless the rain stops.',
      'বৃষ্টি না থামলে আমরা যেতে পারব না।',
    ),
    VerbExample(
      'Unless you hurry, you will miss the train.',
      'তুমি তাড়াতাড়ি না করলে ট্রেন মিস করবে।',
    ),
    VerbExample(
      'He will not eat unless he is hungry.',
      'ক্ষুধা না পেলে সে খাবে না।',
    ),
    VerbExample(
      'Do not go out unless I tell you.',
      'আমি না বললে বাইরে যেও না।',
    ),
  ],
  'conjunction-010': [
    VerbExample(
      'When I was young, I lived in a village.',
      'যখন আমি ছোট ছিলাম, আমি একটি গ্রামে থাকতাম।',
    ),
    VerbExample('She laughs when she hears a joke.', 'সে কৌতুক শুনলে হাসে।'),
    VerbExample(
      'When the bell rings, class starts.',
      'ঘণ্টা বাজলে ক্লাস শুরু হয়।',
    ),
    VerbExample(
      'I will help you when I finish.',
      'আমি শেষ করলে তোমাকে সাহায্য করব।',
    ),
  ],
  'conjunction-011': [
    VerbExample(
      'While I was cooking, he cleaned the room.',
      'আমি রান্না করার সময় সে ঘর পরিষ্কার করল।',
    ),
    VerbExample(
      'The baby slept while mother sang.',
      'মা গান গাওয়ার সময় বাচ্চাটি ঘুমাল।',
    ),
    VerbExample(
      'While you wait, read this book.',
      'অপেক্ষা করার সময় এই বইটি পড়ো।',
    ),
    VerbExample('He read while she wrote.', 'সে লেখার সময় তিনি পড়লেন।'),
  ],
  'conjunction-012': [
    VerbExample(
      'Since it is raining, take an umbrella.',
      'যেহেতু বৃষ্টি হচ্ছে, ছাতা নাও।',
    ),
    VerbExample(
      'Since you know the way, lead us.',
      'যেহেতু তুমি রাস্তা জানো, আমাদের পথ দেখাও।',
    ),
    VerbExample(
      'I have lived here since I was a child.',
      'আমি ছোটবেলা থেকে এখানে থাকি।',
    ),
    VerbExample(
      'Since the shop is near, we can walk.',
      'যেহেতু দোকানটি কাছে, আমরা হাঁটতে পারি।',
    ),
  ],
  'conjunction-013': [
    VerbExample(
      'As it was late, we went to bed.',
      'দেরি হয়ে গিয়েছিল বলে আমরা ঘুমাতে গেলাম।',
    ),
    VerbExample('She did as her mother said.', 'সে মা যেমন বলেছিলেন তেমন করল।'),
    VerbExample(
      'As you are my friend, I will help you.',
      'তুমি আমার বন্ধু বলে আমি তোমাকে সাহায্য করব।',
    ),
    VerbExample('He ran as fast as he could.', 'সে যত দ্রুত পারল দৌড়াল।'),
  ],
  'conjunction-014': [
    VerbExample(
      'This book is better than that one.',
      'এই বইটি ওই বইটির চেয়ে ভালো।',
    ),
    VerbExample(
      'She runs faster than her brother.',
      'সে তার ভাইয়ের চেয়ে দ্রুত দৌড়ায়।',
    ),
    VerbExample('Today is hotter than yesterday.', 'আজ গতকালের চেয়ে গরম।'),
    VerbExample(
      'I like mango more than banana.',
      'আমি কলার চেয়ে আম বেশি পছন্দ করি।',
    ),
  ],
  'conjunction-015': [
    VerbExample('She said that she was happy.', 'সে বলল যে সে খুশি ছিল।'),
    VerbExample('I think that this is easy.', 'আমি মনে করি যে এটি সহজ।'),
    VerbExample('He told me that he would come.', 'সে আমাকে বলল যে সে আসবে।'),
    VerbExample(
      'It is true that hard work brings success.',
      'এটি সত্য যে কঠোর পরিশ্রম সাফল্য আনে।',
    ),
  ],
  'conjunction-016': [
    VerbExample(
      'Ask him whether he is ready.',
      'তাকে জিজ্ঞেস করো সে প্রস্তুত কি না।',
    ),
    VerbExample(
      'I wonder whether it will rain today.',
      'আমি ভাবছি আজ বৃষ্টি হবে কি না।',
    ),
    VerbExample(
      'She asked whether I liked tea.',
      'সে জিজ্ঞেস করল আমি চা পছন্দ করি কি না।',
    ),
    VerbExample(
      'Tell me whether you can help.',
      'আমাকে বলো তুমি সাহায্য করতে পারবে কি না।',
    ),
  ],
  'conjunction-017': [
    VerbExample(
      'Either stay here or go home.',
      'হয় এখানে থাকো অথবা বাড়ি যাও।',
    ),
    VerbExample('Either Rahim or Karim will win.', 'হয় রহিম অথবা করিম জিতবে।'),
    VerbExample(
      'You can either read or write.',
      'তুমি হয় পড়তে পারো অথবা লিখতে পারো।',
    ),
    VerbExample(
      'Either today or tomorrow we will go.',
      'হয় আজ অথবা আগামীকাল আমরা যাব।',
    ),
  ],
  'conjunction-018': [
    VerbExample(
      'Neither the cat nor the dog is here.',
      'বিড়ালটিও এখানে নেই, কুকুরটিও নেই।',
    ),
    VerbExample('He neither eats nor drinks.', 'সে খায়ও না, পানও করে না।'),
    VerbExample(
      'Neither you nor I know the answer.',
      'তুমিও উত্তর জানো না, আমিও জানি না।',
    ),
    VerbExample('She neither laughed nor cried.', 'সে হাসেওনি, কাঁদেওনি।'),
  ],
  'conjunction-019': [
    VerbExample(
      'Both my mother and father are teachers.',
      'আমার মা ও বাবা উভয়েই শিক্ষক।',
    ),
    VerbExample('Both the book and the pen are mine.', 'বই ও কলম উভয়ই আমার।'),
    VerbExample('He can both sing and dance.', 'সে গাইতেও পারে, নাচতেও পারে।'),
    VerbExample(
      'Both Rahim and Karim play cricket.',
      'রহিম ও করিম উভয়েই ক্রিকেট খেলে।',
    ),
  ],
  'conjunction-020': [
    VerbExample(
      'She is not only smart but also honest.',
      'সে শুধু বুদ্ধিমতী নয়, সৎও।',
    ),
    VerbExample(
      'He not only reads but also writes.',
      'সে শুধু পড়েই না, লেখেও।',
    ),
    VerbExample(
      'The garden is not only big but also beautiful.',
      'বাগানটি শুধু বড় নয়, সুন্দরও।',
    ),
    VerbExample(
      'They not only helped me but also encouraged me.',
      'তারা শুধু আমাকে সাহায্যই করেনি, উৎসাহও দিয়েছে।',
    ),
  ],
  'conjunction-021': [
    VerbExample(
      'The task was hard; however, we finished it.',
      'কাজটি কঠিন ছিল; তবে আমরা শেষ করলাম।',
    ),
    VerbExample(
      'He is rich; however, he is not happy.',
      'সে ধনী; তবে সে সুখী নয়।',
    ),
    VerbExample(
      'I wanted to go; however, I was sick.',
      'আমি যেতে চেয়েছিলাম; তবে আমি অসুস্থ ছিলাম।',
    ),
    VerbExample(
      'The road was wet; however, we walked safely.',
      'রাস্তা ভেজা ছিল; তবে আমরা নিরাপদে হাঁটলাম।',
    ),
  ],
  'conjunction-022': [
    VerbExample(
      'It was dark; therefore, we turned on the light.',
      'অন্ধকার ছিল; সুতরাং আমরা আলো জ্বালালাম।',
    ),
    VerbExample(
      'She worked hard; therefore, she succeeded.',
      'সে কঠোর পরিশ্রম করল; সুতরাং সে সফল হলো।',
    ),
    VerbExample(
      'The bus was late; therefore, I walked.',
      'বাস দেরি করেছিল; সুতরাং আমি হাঁটলাম।',
    ),
    VerbExample(
      'He is honest; therefore, everyone trusts him.',
      'সে সৎ; সুতরাং সবাই তাকে বিশ্বাস করে।',
    ),
  ],
  'conjunction-023': [
    VerbExample(
      'The food is tasty; moreover, it is healthy.',
      'খাবারটি সুস্বাদু; তাছাড়া এটি স্বাস্থ্যকর।',
    ),
    VerbExample(
      'He is a good player; moreover, he is a good student.',
      'সে ভালো খেলোয়াড়; তাছাড়া সে ভালো ছাত্র।',
    ),
    VerbExample(
      'The house is near the school; moreover, it is quiet.',
      'বাড়িটি স্কুলের কাছে; তাছাড়া এটি শান্ত।',
    ),
    VerbExample(
      'She speaks Bangla; moreover, she speaks English.',
      'সে বাংলা বলে; তাছাড়া সে ইংরেজি বলে।',
    ),
  ],
  'conjunction-024': [
    VerbExample(
      'The plan is simple; furthermore, it is cheap.',
      'পরিকল্পনাটি সহজ; অধিকন্তু এটি সস্তা।',
    ),
    VerbExample(
      'He came early; furthermore, he helped us.',
      'সে তাড়াতাড়ি এলো; অধিকন্তু সে আমাদের সাহায্য করল।',
    ),
    VerbExample(
      'The book is useful; furthermore, it is easy to read.',
      'বইটি উপকারী; অধিকন্তু এটি পড়তে সহজ।',
    ),
    VerbExample(
      'She is kind; furthermore, she is hardworking.',
      'সে দয়ালু; অধিকন্তু সে পরিশ্রমী।',
    ),
  ],
  'conjunction-025': [
    VerbExample(
      'He was tired; nevertheless, he kept working.',
      'সে ক্লান্ত ছিল; তবুও সে কাজ চালিয়ে গেল।',
    ),
    VerbExample(
      'The road was long; nevertheless, we walked.',
      'রাস্তা লম্বা ছিল; তবুও আমরা হাঁটলাম।',
    ),
    VerbExample(
      'She failed once; nevertheless, she tried again.',
      'সে একবার ব্যর্থ হলো; তবুও আবার চেষ্টা করল।',
    ),
    VerbExample(
      'It was cold; nevertheless, he went swimming.',
      'ঠান্ডা ছিল; তবুও সে সাঁতার কাটতে গেল।',
    ),
  ],
  'conjunction-026': [
    VerbExample(
      'Wear a coat, otherwise you will feel cold.',
      'কোট পরো, নতুবা ঠান্ডা লাগবে।',
    ),
    VerbExample(
      'Save money, otherwise you may suffer later.',
      'টাকা বাঁচাও, নতুবা পরে কষ্ট পেতে পারো।',
    ),
    VerbExample(
      'Be quiet, otherwise the baby will wake up.',
      'চুপ থাকো, নতুবা বাচ্চাটি জেগে উঠবে।',
    ),
    VerbExample(
      'Take your medicine, otherwise you will not get well.',
      'ওষুধ খাও, নতুবা তুমি সুস্থ হবে না।',
    ),
  ],
  'conjunction-027': [
    VerbExample(
      'We walked instead of taking a bus.',
      'আমরা বাস নেওয়ার পরিবর্তে হাঁটলাম।',
    ),
    VerbExample(
      'She chose rice instead of bread.',
      'সে রুটির পরিবর্তে ভাত বেছে নিল।',
    ),
    VerbExample(
      'He stayed home instead of going out.',
      'সে বাইরে যাওয়ার পরিবর্তে বাড়িতে থাকল।',
    ),
    VerbExample(
      'Use a pen instead of a pencil.',
      'পেনসিলের পরিবর্তে কলম ব্যবহার করো।',
    ),
  ],
  'conjunction-028': [
    VerbExample(
      'I studied; meanwhile, my sister slept.',
      'আমি পড়লাম; ইতিমধ্যে আমার বোন ঘুমাল।',
    ),
    VerbExample(
      'Father washed the car; meanwhile, mother cooked.',
      'বাবা গাড়ি ধুলেন; ইতিমধ্যে মা রান্না করলেন।',
    ),
    VerbExample(
      'He waited outside; meanwhile, she bought tickets.',
      'সে বাইরে অপেক্ষা করল; ইতিমধ্যে সে টিকিট কিনল।',
    ),
    VerbExample(
      'The children played; meanwhile, we talked.',
      'শিশুরা খেলল; ইতিমধ্যে আমরা কথা বললাম।',
    ),
  ],
  'conjunction-029': [
    VerbExample(
      'Finally, the train arrived at the station.',
      'অবশেষে ট্রেনটি স্টেশনে পৌঁছাল।',
    ),
    VerbExample(
      'Finally, she solved the problem.',
      'অবশেষে সে সমস্যাটির সমাধান করল।',
    ),
    VerbExample(
      'We waited long, and finally the rain stopped.',
      'আমরা অনেকক্ষণ অপেক্ষা করলাম, এবং অবশেষে বৃষ্টি থামল।',
    ),
    VerbExample(
      'Finally, he got a good job.',
      'অবশেষে সে একটি ভালো চাকরি পেল।',
    ),
  ],
  'conjunction-030': [
    VerbExample(
      'Firstly, read the question carefully.',
      'প্রথমত, প্রশ্নটি মন দিয়ে পড়ো।',
    ),
    VerbExample(
      'Firstly, we need clean water.',
      'প্রথমত, আমাদের পরিষ্কার পানি দরকার।',
    ),
    VerbExample(
      'Firstly, I want to thank everyone.',
      'প্রথমত, আমি সবাইকে ধন্যবাদ জানাতে চাই।',
    ),
    VerbExample(
      'Firstly, open your book to page ten.',
      'প্রথমত, দশ পৃষ্ঠায় তোমার বই খোলো।',
    ),
  ],
  'conjunction-031': [
    VerbExample(
      'Secondly, write your name clearly.',
      'দ্বিতীয়ত, তোমার নাম স্পষ্ট করে লেখো।',
    ),
    VerbExample(
      'Secondly, we need good teachers.',
      'দ্বিতীয়ত, আমাদের ভালো শিক্ষক দরকার।',
    ),
    VerbExample(
      'Secondly, check your answers.',
      'দ্বিতীয়ত, তোমার উত্তরগুলো পরীক্ষা করো।',
    ),
    VerbExample(
      'Secondly, listen to your parents.',
      'দ্বিতীয়ত, তোমার বাবা-মায়ের কথা শোনো।',
    ),
  ],
  'conjunction-032': [
    VerbExample(
      'In addition, she can draw well.',
      'এছাড়াও সে ভালো আঁকতে পারে।',
    ),
    VerbExample(
      'We need rice; in addition, we need oil.',
      'আমাদের চাল দরকার; এছাড়াও তেল দরকার।',
    ),
    VerbExample(
      'In addition to English, he learns Arabic.',
      'ইংরেজির পাশাপাশি সে আরবি শেখে।',
    ),
    VerbExample(
      'In addition, the school has a big library.',
      'এছাড়াও স্কুলটিতে একটি বড় লাইব্রেরি আছে।',
    ),
  ],
  'conjunction-033': [
    VerbExample(
      'She sings as well as dances.',
      'সে গান গাওয়ার সাথে সাথে নাচেও।',
    ),
    VerbExample(
      'The teacher as well as the students was happy.',
      'শিক্ষকের সাথে সাথে ছাত্ররাও খুশি ছিল।',
    ),
    VerbExample(
      'He bought books as well as pens.',
      'সে বইয়ের সাথে সাথে কলমও কিনল।',
    ),
    VerbExample(
      'I like tea as well as coffee.',
      'আমি চায়ের সাথে সাথে কফিও পছন্দ করি।',
    ),
  ],
  'conjunction-034': [
    VerbExample(
      'She saved money in order that she might buy a book.',
      'বই কিনতে পারার জন্য সে টাকা বাঁচাল।',
    ),
    VerbExample(
      'We left early in order that we might catch the bus.',
      'বাস ধরতে পারার জন্য আমরা তাড়াতাড়ি রওনা হলাম।',
    ),
    VerbExample(
      'He spoke slowly in order that all might understand.',
      'সবাই বুঝতে পারার জন্য সে ধীরে বলল।',
    ),
    VerbExample(
      'They worked hard in order that they might win.',
      'জিততে পারার জন্য তারা কঠোর পরিশ্রম করল।',
    ),
  ],
  'conjunction-035': [
    VerbExample(
      'Write clearly so that I can read it.',
      'স্পষ্ট করে লেখো যাতে আমি পড়তে পারি।',
    ),
    VerbExample(
      'He ran fast so that he could catch the bus.',
      'সে দ্রুত দৌড়াল যাতে বাস ধরতে পারে।',
    ),
    VerbExample(
      'Save money so that you can buy a cycle.',
      'টাকা বাঁচাও যাতে তুমি সাইকেল কিনতে পারো।',
    ),
    VerbExample(
      'She opened the window so that fresh air could come in.',
      'সে জানালা খুলল যাতে তাজা বাতাস ঢুকতে পারে।',
    ),
  ],
  'conjunction-036': [
    VerbExample(
      'As soon as the bell rang, we left.',
      'ঘণ্টা বাজামাত্রই আমরা বের হলাম।',
    ),
    VerbExample(
      'Call me as soon as you reach home.',
      'বাড়ি পৌঁছামাত্রই আমাকে ফোন করো।',
    ),
    VerbExample(
      'As soon as he saw me, he smiled.',
      'সে আমাকে দেখামাত্রই হাসল।',
    ),
    VerbExample(
      'We will start as soon as everyone arrives.',
      'সবাই পৌঁছামাত্রই আমরা শুরু করব।',
    ),
  ],
  'conjunction-037': [
    VerbExample(
      'You can play as long as you finish your homework.',
      'তুমি বাড়ির কাজ শেষ করলে যতক্ষণ ইচ্ছা খেলতে পারো।',
    ),
    VerbExample(
      'As long as I live, I will help you.',
      'যতদিন বাঁচব, আমি তোমাকে সাহায্য করব।',
    ),
    VerbExample(
      'Stay quiet as long as the baby sleeps.',
      'বাচ্চাটি যতক্ষণ ঘুমায় ততক্ষণ চুপ থাকো।',
    ),
    VerbExample(
      'He will wait as long as needed.',
      'যতক্ষণ দরকার সে অপেক্ষা করবে।',
    ),
  ],
  'conjunction-038': [
    VerbExample(
      'She sings as if she were a singer.',
      'সে এমনভাবে গায় যেন সে একজন গায়িকা।',
    ),
    VerbExample(
      'He looked as if he was tired.',
      'তাকে দেখে মনে হলো যেন সে ক্লান্ত।',
    ),
    VerbExample(
      'The child cried as if he was hurt.',
      'শিশুটি এমনভাবে কাঁদল যেন সে ব্যথা পেয়েছে।',
    ),
    VerbExample(
      'You speak as if you know the place.',
      'তুমি এমনভাবে বলছ যেন তুমি জায়গাটি জানো।',
    ),
  ],
  'conjunction-039': [
    VerbExample(
      'Even if you are busy, please call me.',
      'তুমি ব্যস্ত থাকলেও দয়া করে আমাকে ফোন করো।',
    ),
    VerbExample(
      'Even if he fails, he will try again.',
      'সে ব্যর্থ হলেও আবার চেষ্টা করবে।',
    ),
    VerbExample(
      'I will help you even if it is hard.',
      'কঠিন হলেও আমি তোমাকে সাহায্য করব।',
    ),
    VerbExample(
      'Even if the road is long, we will walk.',
      'রাস্তা লম্বা হলেও আমরা হাঁটব।',
    ),
  ],
  'conjunction-040': [
    VerbExample(
      'Even though it was hot, he wore a coat.',
      'গরম হলেও সে কোট পরল।',
    ),
    VerbExample(
      'Even though she is young, she is responsible.',
      'সে ছোট হলেও দায়িত্বশীল।',
    ),
    VerbExample(
      'Even though we were late, the teacher let us in.',
      'আমাদের দেরি হলেও শিক্ষক আমাদের ঢুকতে দিলেন।',
    ),
    VerbExample(
      'Even though the book is difficult, I will read it.',
      'বইটি কঠিন হলেও আমি পড়ব।',
    ),
  ],
  'conjunction-041': [
    VerbExample(
      'You can play provided that you finish your homework.',
      'তুমি বাড়ির কাজ শেষ করলে খেলতে পারো।',
    ),
    VerbExample(
      'I will help you provided that you try hard.',
      'তুমি মন দিয়ে চেষ্টা করলে আমি তোমাকে সাহায্য করব।',
    ),
    VerbExample(
      'He may come provided that he is quiet.',
      'সে চুপ থাকলে আসতে পারে।',
    ),
    VerbExample(
      'We will go provided that the weather is good.',
      'আবহাওয়া ভালো থাকলে আমরা যাব।',
    ),
  ],
  'conjunction-042': [
    VerbExample(
      'Keep some money in case you need it.',
      'দরকার হতে পারে ভেবে কিছু টাকা রাখো।',
    ),
    VerbExample(
      'Write it down in case you forget.',
      'ভুলে যেতে পারো ভেবে লিখে রাখো।',
    ),
    VerbExample(
      'Take a coat in case it gets cold.',
      'ঠান্ডা হতে পারে ভেবে কোট নাও।',
    ),
    VerbExample(
      'Call me in case of any problem.',
      'কোনো সমস্যা হলে আমাকে ফোন করো।',
    ),
  ],
  'conjunction-043': [
    VerbExample(
      'Once the rain stops, we will go out.',
      'বৃষ্টি থামলেই আমরা বাইরে যাব।',
    ),
    VerbExample(
      'Once he finished eating, he washed his hands.',
      'খাওয়া শেষ করেই সে হাত ধুল।',
    ),
    VerbExample(
      'Once you practice daily, English becomes easy.',
      'প্রতিদিন অনুশীলন করলেই ইংরেজি সহজ হয়ে যায়।',
    ),
    VerbExample('Once she saw the gift, she smiled.', 'উপহারটি দেখেই সে হাসল।'),
  ],
  'conjunction-044': [
    VerbExample(
      'Stay here until I come back.',
      'আমি ফিরে আসা পর্যন্ত এখানে থাকো।',
    ),
    VerbExample(
      'He worked until the sun set.',
      'সূর্য ডোবা পর্যন্ত সে কাজ করল।',
    ),
    VerbExample(
      'Do not eat until you wash your hands.',
      'হাত না ধোয়া পর্যন্ত খেও না।',
    ),
    VerbExample(
      'We waited until the bus arrived.',
      'বাস আসা পর্যন্ত আমরা অপেক্ষা করলাম।',
    ),
  ],
  'conjunction-045': [
    VerbExample('Wash your hands before you eat.', 'খাওয়ার আগে হাত ধোও।'),
    VerbExample(
      'Before he left, he locked the door.',
      'যাওয়ার আগে সে দরজা তালা দিল।',
    ),
    VerbExample('Think before you speak.', 'বলার আগে ভাবো।'),
    VerbExample(
      'She called me before she went to school.',
      'স্কুলে যাওয়ার আগে সে আমাকে ফোন করল।',
    ),
  ],
  'conjunction-046': [
    VerbExample(
      'After the rain stopped, children played outside.',
      'বৃষ্টি থামার পর শিশুরা বাইরে খেলল।',
    ),
    VerbExample('After she ate, she rested.', 'খাওয়ার পর সে বিশ্রাম নিল।'),
    VerbExample(
      'We went home after the match ended.',
      'খেলা শেষ হওয়ার পর আমরা বাড়ি গেলাম।',
    ),
    VerbExample(
      'After you finish, call me.',
      'তুমি শেষ করার পর আমাকে ফোন করো।',
    ),
  ],
  'conjunction-047': [
    VerbExample(
      'She likes tea, whereas he likes coffee.',
      'সে চা পছন্দ করে, অথচ সে কফি পছন্দ করে।',
    ),
    VerbExample(
      'The north is cold, whereas the south is warm.',
      'উত্তর ঠান্ডা, অথচ দক্ষিণ উষ্ণ।',
    ),
    VerbExample(
      'He is quiet, whereas his sister talks a lot.',
      'সে চুপচাপ, অথচ তার বোন অনেক কথা বলে।',
    ),
    VerbExample(
      'This bag is light, whereas that one is heavy.',
      'এই ব্যাগটি হালকা, অথচ ওইটি ভারী।',
    ),
  ],
  'conjunction-048': [
    VerbExample(
      'Wherever she goes, she makes friends.',
      'সে যেখানেই যায়, বন্ধু বানায়।',
    ),
    VerbExample('Sit wherever you like.', 'তুমি যেখানে ইচ্ছা বসো।'),
    VerbExample(
      'Wherever there is water, plants grow.',
      'যেখানেই পানি আছে, সেখানেই গাছ জন্মে।',
    ),
    VerbExample(
      'I will find you wherever you hide.',
      'তুমি যেখানেই লুকাও, আমি তোমাকে খুঁজে পাব।',
    ),
  ],
  'conjunction-049': [
    VerbExample(
      'Whenever it rains, the road gets wet.',
      'যখনই বৃষ্টি হয়, রাস্তা ভিজে যায়।',
    ),
    VerbExample(
      'Call me whenever you need help.',
      'যখনই সাহায্য দরকার আমাকে ফোন করো।',
    ),
    VerbExample(
      'Whenever she sings, people listen.',
      'যখনই সে গায়, মানুষ শোনে।',
    ),
    VerbExample(
      'He smiles whenever he sees his mother.',
      'যখনই সে মাকে দেখে, সে হাসে।',
    ),
  ],
  'conjunction-050': [
    VerbExample(
      'Speak softly lest you wake the baby.',
      'আস্তে বলো যাতে বাচ্চাটি জেগে না ওঠে।',
    ),
    VerbExample(
      'He ran fast lest he miss the bus.',
      'সে দ্রুত দৌড়াল যাতে বাস মিস না করে।',
    ),
    VerbExample(
      'Write it down lest you forget.',
      'লিখে রাখো যাতে ভুলে না যাও।',
    ),
    VerbExample(
      'Hold my hand lest you get lost.',
      'আমার হাত ধরো যাতে হারিয়ে না যাও।',
    ),
  ],
  'conjunction-051': [
    VerbExample(
      'She cried, for she lost her toy.',
      'সে কাঁদল, কারণ সে তার খেলনা হারিয়েছিল।',
    ),
    VerbExample(
      'We stayed inside, for it was raining.',
      'আমরা ভিতরে থাকলাম, কারণ বৃষ্টি হচ্ছিল।',
    ),
    VerbExample(
      'He smiled, for he heard good news.',
      'সে হাসল, কারণ সে ভালো খবর শুনেছিল।',
    ),
    VerbExample(
      'I trust him, for he is honest.',
      'আমি তাকে বিশ্বাস করি, কারণ সে সৎ।',
    ),
  ],
  'conjunction-052': [
    VerbExample(
      'The work is hard yet interesting.',
      'কাজটি কঠিন তবুও আকর্ষণীয়।',
    ),
    VerbExample('She is young yet very wise.', 'সে ছোট তবুও খুব জ্ঞানী।'),
    VerbExample(
      'He tried hard, yet he failed.',
      'সে অনেক চেষ্টা করল, তবুও ব্যর্থ হলো।',
    ),
    VerbExample(
      'The house is old yet beautiful.',
      'বাড়িটি পুরোনো তবুও সুন্দর।',
    ),
  ],
  'conjunction-053': [
    VerbExample(
      'She does not like tea nor coffee.',
      'সে চাও পছন্দ করে না, কফিও না।',
    ),
    VerbExample('He never came nor called.', 'সে আসেওনি, ফোনও করেনি।'),
    VerbExample(
      'I cannot sing nor dance.',
      'আমি গাইতেও পারি না, নাচতেও পারি না।',
    ),
    VerbExample('They did not eat nor drink.', 'তারা খায়ওনি, পানও করেনি।'),
  ],
  'conjunction-054': [
    VerbExample(
      'He was sick, still he came to school.',
      'সে অসুস্থ ছিল, তবুও স্কুলে এলো।',
    ),
    VerbExample(
      'The road was muddy, still we walked.',
      'রাস্তা কাদাময় ছিল, তবুও আমরা হাঁটলাম।',
    ),
    VerbExample(
      'She failed, still she did not give up.',
      'সে ব্যর্থ হলো, তবুও হাল ছাড়ল না।',
    ),
    VerbExample(
      'It was expensive, still I bought it.',
      'এটি দামি ছিল, তবুও আমি কিনলাম।',
    ),
  ],
  'conjunction-055': [
    VerbExample(
      'The road was blocked; hence, we took another way.',
      'রাস্তা বন্ধ ছিল; অতএব আমরা অন্য পথ নিলাম।',
    ),
    VerbExample(
      'He did not study; hence, he failed.',
      'সে পড়াশোনা করেনি; অতএব সে ফেল করল।',
    ),
    VerbExample(
      'She was tired; hence, she rested.',
      'সে ক্লান্ত ছিল; অতএব সে বিশ্রাম নিল।',
    ),
    VerbExample(
      'It rained heavily; hence, the match stopped.',
      'প্রচণ্ড বৃষ্টি হলো; অতএব খেলা বন্ধ হলো।',
    ),
  ],
  // ---- interjection ----
  'interjection-001': [
    VerbExample('Wow! Your drawing is amazing!', 'বাহ! তোমার আঁকা অসাধারণ!'),
    VerbExample(
      'Wow! The mountain looks so high!',
      'বাহ! পাহাড়টি কত উঁচু দেখাচ্ছে!',
    ),
    VerbExample(
      'Wow! You finished so quickly!',
      'বাহ! তুমি এত দ্রুত শেষ করলে!',
    ),
    VerbExample('Wow! What a lovely dress!', 'বাহ! কী সুন্দর পোশাক!'),
  ],
  'interjection-002': [
    VerbExample('Oh! I did not see you there.', 'ওহ! আমি তোমাকে ওখানে দেখিনি।'),
    VerbExample(
      'Oh! The train has already left.',
      'ওহ! ট্রেনটি ইতিমধ্যে ছেড়ে গেছে।',
    ),
    VerbExample('Oh! That is very kind of you.', 'ওহ! এটি তোমার খুব দয়া।'),
    VerbExample('Oh! My bag is missing.', 'ওহ! আমার ব্যাগটি হারিয়ে গেছে।'),
  ],
  'interjection-003': [
    VerbExample(
      'Ah! Fresh air feels so good.',
      'আহ! তাজা বাতাস খুব ভালো লাগছে।',
    ),
    VerbExample(
      'Ah! Now I remember your name.',
      'আহ! এখন আমার তোমার নাম মনে পড়েছে।',
    ),
    VerbExample('Ah! This tea is delicious.', 'আহ! এই চা সুস্বাদু।'),
    VerbExample('Ah! At last we are home.', 'আহ! অবশেষে আমরা বাড়ি পৌঁছেছি।'),
  ],
  'interjection-004': [
    VerbExample(
      'Alas! Our team lost the final match.',
      'হায়! আমাদের দল ফাইনাল ম্যাচ হেরে গেল।',
    ),
    VerbExample(
      'Alas! The poor bird cannot fly.',
      'হায়! বেচারা পাখিটি উড়তে পারে না।',
    ),
    VerbExample('Alas! He failed his exam.', 'হায়! সে পরীক্ষায় ফেল করল।'),
    VerbExample(
      'Alas! The flowers have dried up.',
      'হায়! ফুলগুলো শুকিয়ে গেছে।',
    ),
  ],
  'interjection-005': [
    VerbExample(
      'Hurrah! Our school won the prize.',
      'হুররে! আমাদের স্কুল পুরস্কার জিতেছে।',
    ),
    VerbExample('Hurrah! The holiday has started.', 'হুররে! ছুটি শুরু হয়েছে।'),
    VerbExample(
      'Hurrah! Father is coming home today.',
      'হুররে! বাবা আজ বাড়ি আসছেন।',
    ),
    VerbExample(
      'Hurrah! We reached the top of the hill.',
      'হুররে! আমরা পাহাড়ের চূড়ায় পৌঁছেছি।',
    ),
  ],
  'interjection-006': [
    VerbExample(
      'Bravo! You played the piano beautifully.',
      'সাবাশ! তুমি সুন্দরভাবে পিয়ানো বাজালে।',
    ),
    VerbExample(
      'Bravo! That was a perfect goal.',
      'সাবাশ! সেটি ছিল নিখুঁত গোল।',
    ),
    VerbExample(
      'Bravo! You answered every question correctly.',
      'সাবাশ! তুমি প্রতিটি প্রশ্নের সঠিক উত্তর দিয়েছ।',
    ),
    VerbExample(
      'Bravo! Your speech was excellent.',
      'সাবাশ! তোমার বক্তৃতা চমৎকার ছিল।',
    ),
  ],
  'interjection-007': [
    VerbExample('Hello! Is anyone at home?', 'হ্যালো! বাড়িতে কেউ আছেন?'),
    VerbExample('Hello! I am Rahim.', 'হ্যালো! আমি রহিম।'),
    VerbExample(
      'Hello! Can you hear me?',
      'হ্যালো! তুমি কি আমার কথা শুনতে পাচ্ছ?',
    ),
    VerbExample(
      'Hello! Welcome to our school.',
      'হ্যালো! আমাদের স্কুলে স্বাগতম।',
    ),
  ],
  'interjection-008': [
    VerbExample('Hi! Where are you going?', 'হাই! তুমি কোথায় যাচ্ছ?'),
    VerbExample('Hi! I missed you a lot.', 'হাই! আমি তোমাকে অনেক মিস করেছি।'),
    VerbExample('Hi! Let us play together.', 'হাই! চলো একসাথে খেলি।'),
    VerbExample(
      'Hi! Your new bag looks nice.',
      'হাই! তোমার নতুন ব্যাগটি সুন্দর দেখাচ্ছে।',
    ),
  ],
  'interjection-009': [
    VerbExample('Hey! Look at that bird.', 'এই যে! ওই পাখিটির দিকে তাকাও।'),
    VerbExample('Hey! That is my seat.', 'এই যে! ওটা আমার আসন।'),
    VerbExample('Hey! Come and join us.', 'এই যে! এসো আমাদের সাথে যোগ দাও।'),
    VerbExample('Hey! Be careful on the road.', 'এই যে! রাস্তায় সাবধান থাকো।'),
  ],
  'interjection-010': [
    VerbExample(
      'Ouch! I stepped on a stone.',
      'উহ! আমি একটি পাথরে পা দিয়েছি।',
    ),
    VerbExample(
      'Ouch! The hot tea burnt my tongue.',
      'উহ! গরম চা আমার জিহ্বা পুড়িয়ে দিল।',
    ),
    VerbExample('Ouch! My tooth hurts badly.', 'উহ! আমার দাঁতে খুব ব্যথা।'),
    VerbExample(
      'Ouch! You pinched my arm.',
      'উহ! তুমি আমার বাহুতে চিমটি দিলে।',
    ),
  ],
  'interjection-011': [
    VerbExample('Oops! I spilled the water.', 'ওহো! আমি পানি ফেলে দিলাম।'),
    VerbExample(
      'Oops! I called the wrong number.',
      'ওহো! আমি ভুল নম্বরে ফোন করেছি।',
    ),
    VerbExample(
      'Oops! I forgot to lock the door.',
      'ওহো! আমি দরজা তালা দিতে ভুলে গেছি।',
    ),
    VerbExample('Oops! That was my mistake.', 'ওহো! সেটি আমার ভুল ছিল।'),
  ],
  'interjection-012': [
    VerbExample(
      'Hooray! We are going on a picnic.',
      'হুররে! আমরা পিকনিকে যাচ্ছি।',
    ),
    VerbExample('Hooray! I got full marks.', 'হুররে! আমি পূর্ণ নম্বর পেয়েছি।'),
    VerbExample('Hooray! The rain has stopped.', 'হুররে! বৃষ্টি থেমেছে।'),
    VerbExample(
      'Hooray! Our team scored a goal.',
      'হুররে! আমাদের দল গোল করেছে।',
    ),
  ],
  'interjection-013': [
    VerbExample('Well, I think you are right.', 'আচ্ছা, আমি মনে করি তুমি ঠিক।'),
    VerbExample('Well, what shall we do now?', 'আচ্ছা, এখন আমরা কী করব?'),
    VerbExample('Well, that was a long story.', 'আচ্ছা, সেটি লম্বা গল্প ছিল।'),
    VerbExample(
      'Well, let me check first.',
      'আচ্ছা, আমাকে আগে পরীক্ষা করতে দাও।',
    ),
  ],
  'interjection-014': [
    VerbExample(
      'Indeed! She is a talented singer.',
      'সত্যিই! সে প্রতিভাবান গায়িকা।',
    ),
    VerbExample(
      'Indeed! This is a beautiful place.',
      'সত্যিই! এটি সুন্দর জায়গা।',
    ),
    VerbExample(
      'Indeed! Hard work always pays off.',
      'সত্যিই! কঠোর পরিশ্রম সবসময় ফল দেয়।',
    ),
    VerbExample(
      'Indeed! You have grown very tall.',
      'সত্যিই! তুমি অনেক লম্বা হয়ে গেছ।',
    ),
  ],
  'interjection-015': [
    VerbExample('Gosh! You scared me.', 'বাবা রে! তুমি আমাকে ভয় পাইয়ে দিলে।'),
    VerbExample(
      'Gosh! It is already ten o\'clock.',
      'বাবা রে! ইতিমধ্যে দশটা বেজে গেছে।',
    ),
    VerbExample('Gosh! What a long queue!', 'বাবা রে! কী লম্বা লাইন!'),
    VerbExample(
      'Gosh! I never expected this gift.',
      'বাবা রে! আমি এই উপহার আশা করিনি।',
    ),
  ],
  'interjection-016': [
    VerbExample(
      'Yeah! We are going to the park.',
      'হ্যাঁ! আমরা পার্কে যাচ্ছি।',
    ),
    VerbExample('Yeah! That is a great idea.', 'হ্যাঁ! সেটি দারুণ ধারণা।'),
    VerbExample(
      'Yeah! I finally learned to swim.',
      'হ্যাঁ! আমি অবশেষে সাঁতার শিখেছি।',
    ),
    VerbExample(
      'Yeah! Tomorrow we have no class.',
      'হ্যাঁ! আগামীকাল আমাদের ক্লাস নেই।',
    ),
  ],
  'interjection-017': [
    VerbExample('Yahoo! I won the game.', 'ইয়াহু! আমি খেলায় জিতেছি।'),
    VerbExample('Yahoo! School is closed today.', 'ইয়াহু! আজ স্কুল বন্ধ।'),
    VerbExample(
      'Yahoo! We are going to visit grandma.',
      'ইয়াহু! আমরা দাদির কাছে বেড়াতে যাচ্ছি।',
    ),
    VerbExample(
      'Yahoo! I got a new bicycle.',
      'ইয়াহু! আমি নতুন সাইকেল পেয়েছি।',
    ),
  ],
  'interjection-018': [
    VerbExample('Hush! Do not make any noise.', 'চুপ! কোনো শব্দ করো না।'),
    VerbExample('Hush! Listen to the birds.', 'চুপ! পাখিদের গান শোনো।'),
    VerbExample('Hush! Grandpa is resting.', 'চুপ! দাদা বিশ্রাম নিচ্ছেন।'),
    VerbExample('Hush! The exam is going on.', 'চুপ! পরীক্ষা চলছে।'),
  ],
  'interjection-019': [
    VerbExample('Shh! Someone is at the door.', 'শশ! দরজায় কেউ আছে।'),
    VerbExample('Shh! We are in the library.', 'শশ! আমরা লাইব্রেরিতে আছি।'),
    VerbExample('Shh! Do not wake the baby.', 'শশ! বাচ্চাটিকে জাগিও না।'),
    VerbExample('Shh! The movie is starting.', 'শশ! সিনেমা শুরু হচ্ছে।'),
  ],
  'interjection-020': [
    VerbExample('Ugh! My shoes are full of mud.', 'উফ! আমার জুতা কাদায় ভরা।'),
    VerbExample('Ugh! I hate this traffic jam.', 'উফ! আমি এই যানজট ঘৃণা করি।'),
    VerbExample('Ugh! The milk has gone bad.', 'উফ! দুধ নষ্ট হয়ে গেছে।'),
    VerbExample(
      'Ugh! I have to wake up early again.',
      'উফ! আমাকে আবার তাড়াতাড়ি উঠতে হবে।',
    ),
  ],
  'interjection-021': [
    VerbExample(
      'Ew! That insect looks scary.',
      'ছি! ওই পোকাটি ভয়ংকর দেখাচ্ছে।',
    ),
    VerbExample(
      'Ew! Do not touch that dirty water.',
      'ছি! ওই নোংরা পানি ছুঁয়ো না।',
    ),
    VerbExample(
      'Ew! There is a worm in the apple.',
      'ছি! আপেলে একটি পোকা আছে।',
    ),
    VerbExample('Ew! Your hands are so dirty.', 'ছি! তোমার হাত খুব নোংরা।'),
  ],
  'interjection-022': [
    VerbExample(
      'Phew! We caught the bus in time.',
      'উফ! আমরা সময়মতো বাস ধরেছি।',
    ),
    VerbExample(
      'Phew! That exam was finally over.',
      'উফ! ওই পরীক্ষা অবশেষে শেষ হলো।',
    ),
    VerbExample('Phew! It is cool inside the room.', 'উফ! ঘরের ভিতরে ঠান্ডা।'),
    VerbExample(
      'Phew! I found my lost keys.',
      'উফ! আমি আমার হারানো চাবি পেয়েছি।',
    ),
  ],
  'interjection-023': [
    VerbExample('Yay! It is my birthday today.', 'ইয়ে! আজ আমার জন্মদিন।'),
    VerbExample(
      'Yay! We can play outside now.',
      'ইয়ে! আমরা এখন বাইরে খেলতে পারি।',
    ),
    VerbExample(
      'Yay! Mother made my favourite cake.',
      'ইয়ে! মা আমার প্রিয় কেক বানিয়েছেন।',
    ),
    VerbExample(
      'Yay! I finished all my homework.',
      'ইয়ে! আমি সব বাড়ির কাজ শেষ করেছি।',
    ),
  ],
  'interjection-024': [
    VerbExample(
      'Boo! The referee made a wrong call.',
      'ধিক! রেফারি ভুল সিদ্ধান্ত দিলেন।',
    ),
    VerbExample(
      'Boo! We wanted a longer holiday.',
      'ধিক! আমরা আরও লম্বা ছুটি চেয়েছিলাম।',
    ),
    VerbExample(
      'Boo! That player played unfairly.',
      'ধিক! ওই খেলোয়াড় অন্যায়ভাবে খেলেছে।',
    ),
    VerbExample(
      'Boo! The show ended too soon.',
      'ধিক! অনুষ্ঠানটি খুব তাড়াতাড়ি শেষ হলো।',
    ),
  ],
  'interjection-025': [
    VerbExample('Ahem! Please listen to me.', 'হুম! দয়া করে আমার কথা শোনো।'),
    VerbExample('Ahem! I have something to say.', 'হুম! আমার কিছু বলার আছে।'),
    VerbExample('Ahem! The meeting will start now.', 'হুম! সভা এখন শুরু হবে।'),
    VerbExample(
      'Ahem! Excuse me, is this seat free?',
      'হুম! মাফ করবেন, এই আসনটি কি খালি?',
    ),
  ],
  'interjection-026': [
    VerbExample('Hmm, this question is difficult.', 'হুম, এই প্রশ্নটি কঠিন।'),
    VerbExample(
      'Hmm, where did I keep my pen?',
      'হুম, আমি কলমটি কোথায় রেখেছিলাম?',
    ),
    VerbExample(
      'Hmm, maybe we should wait.',
      'হুম, হয়তো আমাদের অপেক্ষা করা উচিত।',
    ),
    VerbExample(
      'Hmm, that sounds like a good plan.',
      'হুম, সেটি ভালো পরিকল্পনা মনে হচ্ছে।',
    ),
  ],
  'interjection-027': [
    VerbExample('Eh? Did you call my name?', 'এঁ? তুমি কি আমার নাম ডেকেছ?'),
    VerbExample('Eh? Why is everyone laughing?', 'এঁ? সবাই হাসছে কেন?'),
    VerbExample('Eh? Is the shop closed today?', 'এঁ? দোকানটি কি আজ বন্ধ?'),
    VerbExample(
      'Eh? I thought you were at home.',
      'এঁ? আমি ভেবেছিলাম তুমি বাড়িতে ছিলে।',
    ),
  ],
  'interjection-028': [
    VerbExample(
      'Oh no! My phone battery is dead.',
      'ওহ না! আমার ফোনের ব্যাটারি শেষ।',
    ),
    VerbExample(
      'Oh no! I left my homework at home.',
      'ওহ না! আমি বাড়ির কাজ বাড়িতে রেখে এসেছি।',
    ),
    VerbExample(
      'Oh no! The glass broke into pieces.',
      'ওহ না! গ্লাসটি টুকরো হয়ে ভেঙে গেল।',
    ),
    VerbExample(
      'Oh no! It is raining heavily now.',
      'ওহ না! এখন প্রচণ্ড বৃষ্টি হচ্ছে।',
    ),
  ],
  'interjection-029': [
    VerbExample(
      'Oh dear! Your dress got wet.',
      'হায় রে! তোমার পোশাক ভিজে গেল।',
    ),
    VerbExample(
      'Oh dear! I hope you feel better soon.',
      'হায় রে! আশা করি তুমি শীঘ্রই ভালো বোধ করবে।',
    ),
    VerbExample(
      'Oh dear! The little cat is lost.',
      'হায় রে! ছোট বিড়ালটি হারিয়ে গেছে।',
    ),
    VerbExample(
      'Oh dear! We are late for class.',
      'হায় রে! আমাদের ক্লাসে দেরি হয়ে গেছে।',
    ),
  ],
  'interjection-030': [
    VerbExample(
      'My goodness! The river is so wide!',
      'বাবা রে! নদীটি কত চওড়া!',
    ),
    VerbExample(
      'My goodness! You have grown so fast!',
      'বাবা রে! তুমি এত দ্রুত বড় হয়ে গেছ!',
    ),
    VerbExample('My goodness! What a crowd here!', 'বাবা রে! এখানে কী ভিড়!'),
    VerbExample(
      'My goodness! The baby can walk now!',
      'বাবা রে! বাচ্চাটি এখন হাঁটতে পারে!',
    ),
  ],
  'interjection-031': [
    VerbExample(
      'Good heavens! The storm broke the tree.',
      'হায়! ঝড়ে গাছটি ভেঙে গেল।',
    ),
    VerbExample(
      'Good heavens! I almost fell down.',
      'হায়! আমি প্রায় পড়ে গিয়েছিলাম।',
    ),
    VerbExample('Good heavens! What a loud noise!', 'হায়! কী জোরে শব্দ!'),
    VerbExample(
      'Good heavens! The price has doubled.',
      'হায়! দাম দ্বিগুণ হয়ে গেছে।',
    ),
  ],
  'interjection-032': [
    VerbExample(
      'Congratulations! You won first prize.',
      'অভিনন্দন! তুমি প্রথম পুরস্কার জিতেছ।',
    ),
    VerbExample(
      'Congratulations! Your baby is so cute.',
      'অভিনন্দন! তোমার বাচ্চা খুব মিষ্টি।',
    ),
    VerbExample(
      'Congratulations! You passed with good marks.',
      'অভিনন্দন! তুমি ভালো নম্বর নিয়ে পাস করেছ।',
    ),
    VerbExample(
      'Congratulations! Welcome to your new home.',
      'অভিনন্দন! তোমার নতুন বাড়িতে স্বাগতম।',
    ),
  ],
  'interjection-033': [
    VerbExample(
      'Welcome! We are happy to see you.',
      'স্বাগতম! তোমাকে দেখে আমরা খুশি।',
    ),
    VerbExample(
      'Welcome! This is our new office.',
      'স্বাগতম! এটি আমাদের নতুন অফিস।',
    ),
    VerbExample('Welcome! Please sit here.', 'স্বাগতম! দয়া করে এখানে বসুন।'),
    VerbExample(
      'Welcome! Tea is ready for you.',
      'স্বাগতম! তোমার জন্য চা প্রস্তুত।',
    ),
  ],
  'interjection-034': [
    VerbExample(
      'Sorry! I broke your pencil.',
      'দুঃখিত! আমি তোমার পেনসিল ভেঙে ফেলেছি।',
    ),
    VerbExample(
      'Sorry! I could not come yesterday.',
      'দুঃখিত! আমি গতকাল আসতে পারিনি।',
    ),
    VerbExample('Sorry! I did not hear you.', 'দুঃখিত! আমি তোমার কথা শুনিনি।'),
    VerbExample(
      'Sorry! Please forgive my mistake.',
      'দুঃখিত! দয়া করে আমার ভুল ক্ষমা করো।',
    ),
  ],
  'interjection-035': [
    VerbExample('Thanks! This gift is lovely.', 'ধন্যবাদ! এই উপহারটি সুন্দর।'),
    VerbExample(
      'Thanks! I really needed your help.',
      'ধন্যবাদ! আমার সত্যিই তোমার সাহায্য দরকার ছিল।',
    ),
    VerbExample(
      'Thanks! You are a true friend.',
      'ধন্যবাদ! তুমি সত্যিকারের বন্ধু।',
    ),
    VerbExample(
      'Thanks! The food was delicious.',
      'ধন্যবাদ! খাবারটি সুস্বাদু ছিল।',
    ),
  ],
  'interjection-036': [
    VerbExample(
      'Please! Help me carry this bag.',
      'দয়া করে! এই ব্যাগটি বহন করতে আমাকে সাহায্য করো।',
    ),
    VerbExample(
      'Please! Do not go so soon.',
      'দয়া করে! এত তাড়াতাড়ি যেও না।',
    ),
    VerbExample('Please! Listen to my story.', 'দয়া করে! আমার গল্পটি শোনো।'),
    VerbExample(
      'Please! Open the window for me.',
      'দয়া করে! আমার জন্য জানালাটি খোলো।',
    ),
  ],
  'interjection-037': [
    VerbExample('Bye! Have a safe journey.', 'বিদায়! নিরাপদ যাত্রা হোক।'),
    VerbExample(
      'Bye! I will call you tonight.',
      'বিদায়! আমি আজ রাতে তোমাকে ফোন করব।',
    ),
    VerbExample('Bye! Thanks for coming.', 'বিদায়! আসার জন্য ধন্যবাদ।'),
    VerbExample('Bye! See you at school.', 'বিদায়! স্কুলে দেখা হবে।'),
  ],
  'interjection-038': [
    VerbExample('Goodbye! We will miss you.', 'বিদায়! আমরা তোমাকে মিস করব।'),
    VerbExample(
      'Goodbye! Good luck in your new city.',
      'বিদায়! তোমার নতুন শহরে শুভকামনা।',
    ),
    VerbExample(
      'Goodbye! Please write to us.',
      'বিদায়! দয়া করে আমাদের চিঠি লিখো।',
    ),
    VerbExample(
      'Goodbye! It was nice meeting you.',
      'বিদায়! তোমার সাথে দেখা হয়ে ভালো লাগল।',
    ),
  ],
  'interjection-039': [
    VerbExample(
      'Cheers! Happy birthday to you.',
      'চিয়ার্স! তোমার জন্মদিনের শুভেচ্ছা।',
    ),
    VerbExample(
      'Cheers! We finished the project together.',
      'চিয়ার্স! আমরা একসাথে প্রকল্পটি শেষ করেছি।',
    ),
    VerbExample(
      'Cheers! To good health and happiness.',
      'চিয়ার্স! সুস্বাস্থ্য ও সুখের জন্য।',
    ),
    VerbExample(
      'Cheers! You did a great job.',
      'চিয়ার্স! তুমি দারুণ কাজ করেছ।',
    ),
  ],
  'interjection-040': [
    VerbExample(
      'Amen! May your prayers be accepted.',
      'আমিন! তোমার দোয়া কবুল হোক।',
    ),
    VerbExample(
      'Amen! May we all stay healthy.',
      'আমিন! আমরা সবাই সুস্থ থাকি।',
    ),
    VerbExample(
      'Amen! Peace be upon everyone.',
      'আমিন! সবার উপর শান্তি বর্ষিত হোক।',
    ),
    VerbExample(
      'Amen! May Allah forgive us.',
      'আমিন! আল্লাহ আমাদের ক্ষমা করুন।',
    ),
  ],
  'interjection-041': [
    VerbExample(
      'Inshallah! I will pass the exam.',
      'ইনশাআল্লাহ! আমি পরীক্ষায় পাস করব।',
    ),
    VerbExample(
      'Inshallah! We will travel next month.',
      'ইনশাআল্লাহ! আমরা আগামী মাসে ভ্রমণ করব।',
    ),
    VerbExample(
      'Inshallah! You will recover soon.',
      'ইনশাআল্লাহ! তুমি শীঘ্রই সুস্থ হবে।',
    ),
    VerbExample(
      'Inshallah! Everything will be fine.',
      'ইনশাআল্লাহ! সবকিছু ভালো হবে।',
    ),
  ],
  'interjection-042': [
    VerbExample(
      'Alhamdulillah! We reached home safely.',
      'আলহামদুলিল্লাহ! আমরা নিরাপদে বাড়ি পৌঁছেছি।',
    ),
    VerbExample(
      'Alhamdulillah! I got a good result.',
      'আলহামদুলিল্লাহ! আমি ভালো ফলাফল পেয়েছি।',
    ),
    VerbExample(
      'Alhamdulillah! The rain saved our crops.',
      'আলহামদুলিল্লাহ! বৃষ্টি আমাদের ফসল বাঁচিয়েছে।',
    ),
    VerbExample(
      'Alhamdulillah! Everyone in the family is well.',
      'আলহামদুলিল্লাহ! পরিবারের সবাই ভালো আছে।',
    ),
  ],
  'interjection-043': [
    VerbExample(
      'Mashallah! Your garden is full of flowers.',
      'মাশাআল্লাহ! তোমার বাগান ফুলে ভরা।',
    ),
    VerbExample(
      'Mashallah! She recites the Quran beautifully.',
      'মাশাআল্লাহ! সে সুন্দরভাবে কুরআন তিলাওয়াত করে।',
    ),
    VerbExample(
      'Mashallah! What a healthy child!',
      'মাশাআল্লাহ! কী সুস্থ শিশু!',
    ),
    VerbExample(
      'Mashallah! You have a lovely home.',
      'মাশাআল্লাহ! তোমার সুন্দর বাড়ি আছে।',
    ),
  ],
  'interjection-044': [
    VerbExample(
      'Astagfirullah! I should not have said that.',
      'আস্তাগফিরুল্লাহ! আমার ওটা বলা উচিত হয়নি।',
    ),
    VerbExample(
      'Astagfirullah! Forgive me for my sins.',
      'আস্তাগফিরুল্লাহ! আমার পাপ ক্ষমা করুন।',
    ),
    VerbExample(
      'Astagfirullah! I forgot my prayer time.',
      'আস্তাগফিরুল্লাহ! আমি নামাজের সময় ভুলে গেছি।',
    ),
    VerbExample(
      'Astagfirullah! May Allah pardon us all.',
      'আস্তাগফিরুল্লাহ! আল্লাহ আমাদের সবাইকে ক্ষমা করুন।',
    ),
  ],
  'interjection-045': [
    VerbExample(
      'Subhanallah! The stars look beautiful tonight.',
      'সুবহানাল্লাহ! আজ রাতে তারাগুলো সুন্দর দেখাচ্ছে।',
    ),
    VerbExample(
      'Subhanallah! The sea is so vast.',
      'সুবহানাল্লাহ! সমুদ্র কত বিশাল।',
    ),
    VerbExample(
      'Subhanallah! What a peaceful morning!',
      'সুবহানাল্লাহ! কী শান্ত সকাল!',
    ),
    VerbExample(
      'Subhanallah! The mountains are majestic.',
      'সুবহানাল্লাহ! পাহাড়গুলো মহিমান্বিত।',
    ),
  ],
  'interjection-046': [
    VerbExample(
      'Eureka! I solved the puzzle.',
      'ইউরেকা! আমি ধাঁধাটির সমাধান করেছি।',
    ),
    VerbExample(
      'Eureka! I found my lost book.',
      'ইউরেকা! আমি আমার হারানো বই পেয়েছি।',
    ),
    VerbExample('Eureka! Now I know the way.', 'ইউরেকা! এখন আমি রাস্তা জানি।'),
    VerbExample(
      'Eureka! The idea finally worked.',
      'ইউরেকা! ধারণাটি অবশেষে কাজ করেছে।',
    ),
  ],
  'interjection-047': [
    VerbExample(
      'Bingo! You guessed it exactly.',
      'ঠিক ধরেছ! তুমি ঠিক অনুমান করেছ।',
    ),
    VerbExample(
      'Bingo! That number wins the prize.',
      'ঠিক ধরেছ! ওই নম্বরটি পুরস্কার জিতেছে।',
    ),
    VerbExample(
      'Bingo! We found the hidden key.',
      'ঠিক ধরেছ! আমরা লুকানো চাবি পেয়েছি।',
    ),
    VerbExample(
      'Bingo! Your plan worked perfectly.',
      'ঠিক ধরেছ! তোমার পরিকল্পনা নিখুঁতভাবে কাজ করেছে।',
    ),
  ],
  'interjection-048': [
    VerbExample(
      'Ouchie! I bumped my knee.',
      'ব্যথা! আমি হাঁটুতে ধাক্কা খেয়েছি।',
    ),
    VerbExample('Ouchie! The sand is too hot.', 'ব্যথা! বালি খুব গরম।'),
    VerbExample(
      'Ouchie! A thorn pricked my foot.',
      'ব্যথা! কাঁটা আমার পায়ে ফুটেছে।',
    ),
    VerbExample(
      'Ouchie! My finger got squeezed.',
      'ব্যথা! আমার আঙুল চাপা পড়েছে।',
    ),
  ],
  'interjection-049': [
    VerbExample(
      'Whoa! That horse is running fast.',
      'ওয়াও! ওই ঘোড়াটি দ্রুত দৌড়াচ্ছে।',
    ),
    VerbExample('Whoa! Watch out for the hole.', 'থামো! গর্তটি থেকে সাবধান।'),
    VerbExample(
      'Whoa! You almost dropped the glass.',
      'থামো! তুমি প্রায় গ্লাসটি ফেলে দিয়েছিলে।',
    ),
    VerbExample('Whoa! What a huge wave!', 'ওয়াও! কী বিশাল ঢেউ!'),
  ],
  'interjection-050': [
    VerbExample(
      'Yikes! A snake is near the door.',
      'বাপ রে! দরজার কাছে একটি সাপ আছে।',
    ),
    VerbExample(
      'Yikes! The exam starts in five minutes.',
      'বাপ রে! পাঁচ মিনিটে পরীক্ষা শুরু হবে।',
    ),
    VerbExample(
      'Yikes! That thunder was so loud.',
      'বাপ রে! ওই বজ্রপাত খুব জোরে ছিল।',
    ),
    VerbExample(
      'Yikes! I almost missed the train.',
      'বাপ রে! আমি প্রায় ট্রেন মিস করেছিলাম।',
    ),
  ],
  'interjection-051': [
    VerbExample(
      'Aww! The puppy is sleeping in my lap.',
      'আহা! কুকুরছানাটি আমার কোলে ঘুমাচ্ছে।',
    ),
    VerbExample(
      'Aww! You made this card for me?',
      'আহা! তুমি এই কার্ডটি আমার জন্য বানিয়েছ?',
    ),
    VerbExample('Aww! The baby smiled at me.', 'আহা! বাচ্চাটি আমার দিকে হাসল।'),
    VerbExample(
      'Aww! That little bird looks lonely.',
      'আহা! ওই ছোট পাখিটিকে একাকী দেখাচ্ছে।',
    ),
  ],
  'interjection-052': [
    VerbExample('Huh? Why did the light go out?', 'হুঁ? আলো নিভে গেল কেন?'),
    VerbExample(
      'Huh? I thought today was Friday.',
      'হুঁ? আমি ভেবেছিলাম আজ শুক্রবার।',
    ),
    VerbExample('Huh? Who took my notebook?', 'হুঁ? কে আমার খাতা নিয়েছে?'),
    VerbExample(
      'Huh? That sound came from where?',
      'হুঁ? ওই শব্দ কোথা থেকে এলো?',
    ),
  ],
  'interjection-053': [
    VerbExample(
      'Aha! So you hid my pen here.',
      'আহা! তাহলে তুমি আমার কলম এখানে লুকিয়েছিলে।',
    ),
    VerbExample('Aha! Now the math is clear.', 'আহা! এখন গণিতটি পরিষ্কার।'),
    VerbExample(
      'Aha! I found the missing page.',
      'আহা! আমি হারানো পৃষ্ঠাটি পেয়েছি।',
    ),
    VerbExample(
      'Aha! That is how the machine works.',
      'আহা! এভাবেই যন্ত্রটি কাজ করে।',
    ),
  ],
  'interjection-054': [
    VerbExample(
      'Fie! Shame on you for cheating.',
      'ছি ছি! প্রতারণার জন্য তোমার লজ্জা হওয়া উচিত।',
    ),
    VerbExample(
      'Fie! Do not speak so rudely.',
      'ছি ছি! এত অভদ্রভাবে কথা বলো না।',
    ),
    VerbExample(
      'Fie! You broke your promise again.',
      'ছি ছি! তুমি আবার প্রতিশ্রুতি ভাঙলে।',
    ),
    VerbExample(
      'Fie! Such bad manners are not good.',
      'ছি ছি! এমন খারাপ আচরণ ভালো নয়।',
    ),
  ],
  'interjection-055': [
    VerbExample(
      'Hallelujah! Our prayers were answered.',
      'হাল্লেলুইয়া! আমাদের প্রার্থনার উত্তর মিলেছে।',
    ),
    VerbExample(
      'Hallelujah! The sick man recovered.',
      'হাল্লেলুইয়া! অসুস্থ লোকটি সুস্থ হলেন।',
    ),
    VerbExample(
      'Hallelujah! We are safe at last.',
      'হাল্লেলুইয়া! আমরা অবশেষে নিরাপদ।',
    ),
    VerbExample(
      'Hallelujah! A new day has begun.',
      'হাল্লেলুইয়া! নতুন দিন শুরু হয়েছে।',
    ),
  ],
};

/// The 5 example sentences shown on a card back: verb form
/// sentences for verbs, own example + 4 extra for other built-in
/// words, and the single example for custom deck cards.
List<VerbExample> examplesForWord(WordCard card) {
  final verbExamples = verbExamplesByWord[card.word];
  if (card.categoryId == 'verb' && verbExamples != null) {
    return verbExamples;
  }
  // Adjectives show degree sentences: positive example,
  // comparative, superlative, then two more examples.
  final degreeExamples = degreeExamplesByWord[card.word];
  if (card.categoryId == 'adjective' && degreeExamples != null) {
    return degreeExamples;
  }
  final extra = extraExamplesById[card.id];
  if (extra == null) {
    return card.example.isEmpty
        ? const []
        : [VerbExample(card.example, card.exampleBn)];
  }
  return [VerbExample(card.example, card.exampleBn), ...extra];
}
