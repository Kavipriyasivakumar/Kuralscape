class Kural {
  final int number;
  final String tamil;
  final String transliteration;
  final String english;
  final String hindi;
  final String kannada;
  final String category;
  final String chapter;
  int likes;
  int comments;
  int shares;
  bool isLiked;

  Kural({
    required this.number,
    required this.tamil,
    required this.transliteration,
    required this.english,
    required this.hindi,
    required this.kannada,
    required this.category,
    required this.chapter,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
    this.isLiked = false,
  });

  String getTranslation(String languageCode) {
    switch (languageCode) {
      case 'ta':
        return tamil;
      case 'hi':
        return hindi;
      case 'kn':
        return kannada;
      default:
        return english;
    }
  }
}

// Sample Kurals data
class KuralData {
  static List<Kural> getSampleKurals() {
    return [
      // Virtue Kurals
      Kural(
        number: 1,
        tamil: 'அகர முதல எழுத்தெல்லாம் ஆதி\nபகவன் முதற்றே உலகு',
        transliteration: 'Agara mudhala ezhuththellaam aadhi\nBhagavan mudhatre ulagu',
        english: 'As the letter A is the first of all letters,\nSo the eternal God is first in the world',
        hindi: 'जैसे अ सभी अक्षरों में प्रथम है,\nवैसे ही भगवान संसार में प्रथम हैं',
        kannada: 'ಅ ಎಲ್ಲಾ ಅಕ್ಷರಗಳಲ್ಲಿ ಮೊದಲನೆಯದು,\nಹಾಗೆಯೇ ಭಗವಂತ ಜಗತ್ತಿನಲ್ಲಿ ಮೊದಲನೆಯವನು',
        category: 'Virtue',
        chapter: 'Praise of God',
      ),
      Kural(
        number: 2,
        tamil: 'கற்க கசடறக் கற்பவை கற்றபின்\nநிற்க அதற்குத் தக',
        transliteration: 'Karka kasadarrak karpavai katrrapin\nNirka atharkkuth thaga',
        english: 'Learn faultlessly and after learning,\nLive according to what you have learned',
        hindi: 'निर्दोष रूप से सीखो और सीखने के बाद,\nजो सीखा है उसके अनुसार जीओ',
        kannada: 'ದೋಷರಹಿತವಾಗಿ ಕಲಿಯಿರಿ ಮತ್ತು ಕಲಿತ ನಂತರ,\nಕಲಿತದ್ದರ ಪ್ರಕಾರ ಬದುಕಿರಿ',
        category: 'Virtue',
        chapter: 'The Greatness of Learning',
      ),
      Kural(
        number: 3,
        tamil: 'மலர்மிசை ஏகினான் மாணடி சேர்ந்தார்\nநிலமிசை நீடுவாழ் வார்',
        transliteration: 'Malarmisai ekinaan maanadi serndaar\nNilamisai needuvaazhvaar',
        english: 'Those who meditate on the feet of Him who rides the flower,\nWill flourish long on earth',
        hindi: 'जो उसके चरणों का ध्यान करते हैं जो फूल पर सवार है,\nवे पृथ्वी पर लंबे समय तक फलेंगे',
        kannada: 'ಹೂವಿನ ಮೇಲೆ ಸವಾರಿ ಮಾಡುವವನ ಪಾದಗಳನ್ನು ಧ್ಯಾನಿಸುವವರು,\nಭೂಮಿಯ ಮೇಲೆ ದೀರ್ಘಕಾಲ ಅಭಿವೃದ್ಧಿ ಹೊಂದುತ್ತಾರೆ',
        category: 'Virtue',
        chapter: 'Praise of God',
      ),
      Kural(
        number: 21,
        tamil: 'அறவாழி அந்தணன் தாள்சேர்ந்தார்க் கல்லால்\nபிறவாழி நீந்தல் அரிது',
        transliteration: 'Aravaazhi andanan thaalserndhaarkku allaal\nPiravaazhi neendhal aridhu',
        english: 'None can swim the sea of vice,\nBut those who cling to virtue\'s feet',
        hindi: 'कोई भी दुर्गुण के सागर को तैर नहीं सकता,\nसिवाय उनके जो सद्गुण के चरणों से चिपके रहते हैं',
        kannada: 'ದುರ್ಗುಣದ ಸಮುದ್ರವನ್ನು ಯಾರೂ ಈಜಲು ಸಾಧ್ಯವಿಲ್ಲ,\nಸದ್ಗುಣದ ಪಾದಗಳಿಗೆ ಅಂಟಿಕೊಳ್ಳುವವರನ್ನು ಹೊರತುಪಡಿಸಿ',
        category: 'Virtue',
        chapter: 'The Greatness of Ascetics',
      ),
      Kural(
        number: 31,
        tamil: 'இன்பத்துப் பால்தான் இனிய இனிதல்ல\nஅன்பத்துப் பால்தான் அனிய',
        transliteration: 'Inpaththup paalthan iniya inithalla\nAnbaththup paalthan aniya',
        english: 'Pleasure\'s realm yields joy, but greater joy\nIs found in virtue\'s realm',
        hindi: 'सुख का क्षेत्र आनंद देता है, लेकिन अधिक आनंद\nसद्गुण के क्षेत्र में पाया जाता है',
        kannada: 'ಸುಖದ ಕ್ಷೇತ್ರವು ಸಂತೋಷವನ್ನು ನೀಡುತ್ತದೆ, ಆದರೆ ಹೆಚ್ಚಿನ ಸಂತೋಷ\nಸದ್ಗುಣದ ಕ್ಷೇತ್ರದಲ್ಲಿ ಕಂಡುಬರುತ್ತದೆ',
        category: 'Virtue',
        chapter: 'Assertion of Virtue',
      ),
      // Wealth Kurals
      Kural(
        number: 401,
        tamil: 'அருளுடைமை ஆற்றின் அடங்கும் செருக்குடைமை\nசேராது சீர்மை யவர்க்கு',
        transliteration: 'Aruludaimai aatrin adangum serukkudaimai\nSeradu seermai yavarkku',
        english: 'Compassion controls anger,\nPride never dwells with the great',
        hindi: 'करुणा क्रोध को नियंत्रित करती है,\nगर्व कभी महान लोगों के साथ नहीं रहता',
        kannada: 'ಕರುಣೆ ಕೋಪವನ್ನು ನಿಯಂತ್ರಿಸುತ್ತದೆ,\nಹೆಮ್ಮೆ ಎಂದಿಗೂ ಮಹಾನ್ ಜನರೊಂದಿಗೆ ವಾಸಿಸುವುದಿಲ್ಲ',
        category: 'Wealth',
        chapter: 'Compassion',
      ),
      Kural(
        number: 421,
        tamil: 'வையத்துள் வாழ்வாங்கு வாழ்பவன் வான்உறையும்\nதெய்வத்துள் வைக்கப் படும்',
        transliteration: 'Vaiyaththul vaazhvaangu vaazhpavan vaanuraiyum\nTheiyaththul vaikkap padum',
        english: 'He who lives well on earth,\nWill be placed among the gods in heaven',
        hindi: 'जो पृथ्वी पर अच्छी तरह से जीता है,\nउसे स्वर्ग में देवताओं के बीच रखा जाएगा',
        kannada: 'ಭೂಮಿಯ ಮೇಲೆ ಚೆನ್ನಾಗಿ ಬದುಕುವವನು,\nಸ್ವರ್ಗದಲ್ಲಿ ದೇವರುಗಳ ನಡುವೆ ಇರಿಸಲ್ಪಡುತ್ತಾನೆ',
        category: 'Wealth',
        chapter: 'Righteousness',
      ),
      Kural(
        number: 501,
        tamil: 'அன்புடைமை ஆன்ற குடிப்பிறத்தல் இவ்விரண்டும்\nபண்புடைமை என்னும் வழக்கு',
        transliteration: 'Anbudaimai aandra kudippirathal ivvirandum\nPanbudaimai ennum vazhakku',
        english: 'Love and noble birth together,\nAre called good character',
        hindi: 'प्रेम और कुलीन जन्म एक साथ,\nअच्छे चरित्र कहलाते हैं',
        kannada: 'ಪ್ರೀತಿ ಮತ್ತು ಉದಾತ್ತ ಜನ್ಮ ಒಟ್ಟಿಗೆ,\nಉತ್ತಮ ಪಾತ್ರ ಎಂದು ಕರೆಯಲಾಗುತ್ತದೆ',
        category: 'Wealth',
        chapter: 'Good Character',
      ),
      Kural(
        number: 601,
        tamil: 'ஒழுக்கம் விழுப்பந் தரலான் ஒழுக்கம்\nஉயிரினும் ஓம்பப் படும்',
        transliteration: 'Ozhukkam vizhuppan tharalaan ozhukkam\nUyirinum ombap padum',
        english: 'Discipline brings excellence,\nSo it is cherished more than life',
        hindi: 'अनुशासन उत्कृष्टता लाता है,\nइसलिए इसे जीवन से अधिक संजोया जाता है',
        kannada: 'ಶಿಸ್ತು ಉತ್ಕೃಷ್ಟತೆಯನ್ನು ತರುತ್ತದೆ,\nಆದ್ದರಿಂದ ಅದನ್ನು ಜೀವನಕ್ಕಿಂತ ಹೆಚ್ಚು ಪಾಲಿಸಲಾಗುತ್ತದೆ',
        category: 'Wealth',
        chapter: 'Discipline',
      ),
      // Love Kurals
      Kural(
        number: 133,
        tamil: 'அன்பிற்கும் உண்டோ அடைக்கும்தாழ் ஆர்வலர்\nபுன்கணீர் பூசல் தரும்',
        transliteration: 'Anbirkkum undo adaikkum thaazh aarvallar\nPunkaneer poosal tharum',
        english: 'Can love be locked with a bolt?\nThe tears of lovers will break it open',
        hindi: 'क्या प्रेम को ताले से बंद किया जा सकता है?\nप्रेमियों के आंसू इसे तोड़ देंगे',
        kannada: 'ಪ್ರೀತಿಯನ್ನು ಬೀಗದಿಂದ ಬಂಧಿಸಬಹುದೇ?\nಪ್ರೇಮಿಗಳ ಕಣ್ಣೀರು ಅದನ್ನು ಮುರಿಯುತ್ತದೆ',
        category: 'Love',
        chapter: 'The Power of Love',
      ),
      Kural(
        number: 1101,
        tamil: 'காமக் கணிச்சி உடைக்கும் நிறையென்னும்\nநாணுத்தாழ் வீழ்த்த கதவு',
        transliteration: 'Kaamak kanichi udaikkum niraiyen num\nNaanuththaazh veezhtha kadhavu',
        english: 'Love\'s arrow breaks the door,\nOf modesty and restraint',
        hindi: 'प्रेम का तीर दरवाजा तोड़ देता है,\nशील और संयम का',
        kannada: 'ಪ್ರೀತಿಯ ಬಾಣ ಬಾಗಿಲು ಮುರಿಯುತ್ತದೆ,\nನಾಚಿಕೆ ಮತ್ತು ಸಂಯಮದ',
        category: 'Love',
        chapter: 'The Praise of Beauty',
      ),
      Kural(
        number: 1201,
        tamil: 'காதல் அவரவர் இச்சையால் ஆயினும்\nஏதிலார் என்னும் இடத்து',
        transliteration: 'Kaadhal avaravar ichchaiyaal aayinum\nEdhilaar ennum idaththu',
        english: 'Though love springs from mutual desire,\nLovers call each other strangers',
        hindi: 'हालांकि प्रेम आपसी इच्छा से उत्पन्न होता है,\nप्रेमी एक-दूसरे को अजनबी कहते हैं',
        kannada: 'ಪ್ರೀತಿ ಪರಸ್ಪರ ಬಯಕೆಯಿಂದ ಹುಟ್ಟಿದರೂ,\nಪ್ರೇಮಿಗಳು ಪರಸ್ಪರ ಅಪರಿಚಿತರು ಎಂದು ಕರೆಯುತ್ತಾರೆ',
        category: 'Love',
        chapter: 'The Sweetness of Love',
      ),
    ];
  }

  static List<Kural> getKuralsByCategory(String category) {
    final allKurals = getSampleKurals();
    if (category == 'all') return allKurals;
    
    return allKurals.where((kural) {
      return kural.category.toLowerCase() == category.toLowerCase();
    }).toList();
  }

  static Kural getRandomKural() {
    final kurals = getSampleKurals();
    final random = DateTime.now().millisecondsSinceEpoch;
    return kurals[random % kurals.length];
  }

  static Kural getKuralOfTheDay() {
    final kurals = getSampleKurals();
    final dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
    return kurals[dayOfYear % kurals.length];
  }
}
