import { createContext, useContext, useState, useEffect } from 'react';

const LanguageContext = createContext();

export const useLanguage = () => {
  const context = useContext(LanguageContext);
  if (!context) {
    throw new Error('useLanguage must be used within a LanguageProvider');
  }
  return context;
};

export const translations = {
  en: {
    // Navbar
    nav: {
      home: 'Home',
      skills: 'Skills',
      experience: 'Experience',
      projects: 'Projects',
      dashboard: 'Dashboard',
      contact: 'Contact',
      resume: 'Resume',
      letsTalk: "Let's Talk",
      navigation: 'Navigation',
      downloadResume: 'Download Resume',
    },
    // Home
    home: {
      welcome: 'Welcome to my portfolio',
      availableFor: 'Available for',
      freelanceWork: 'Freelance Work',
      greeting: "Hi, I'm",
      name: 'Worku Teshome',
      intro: 'A passionate Full Stack Developer with expertise in building modern web applications. I specialize in creating scalable, user-friendly solutions using cutting-edge technologies like React, Node.js, and cloud platforms. With a focus on clean code and exceptional user experiences, I transform ideas into powerful digital products.',
      headline1: 'Building digital',
      headline2: 'experiences',
      tagline: 'Turning complex problems into elegant solutions through innovative development and design.',
      viewWork: 'View Work',
      downloadCV: 'Download CV',
      yearsExp: 'Years Experience',
      projectsBuilt: 'Projects Built',
      dedication: 'Dedication',
    },
    // Skills
    skills: {
      sectionTitle: 'Skills & Technologies',
      heading: 'Core',
      headingGradient: 'Technologies',
      description: 'Building modern, scalable, and high-performance applications with the tools and frameworks I trust most.',
      frontend: 'Frontend',
      backend: 'Backend',
      toolsDesign: 'Tools & Design',
    },
    // Experience
    experience: {
      sectionTitle: 'Career Path',
      heading: 'Professional',
      headingGradient: 'Experience',
      description: 'My journey through various roles and companies, building expertise and delivering results',
      present: 'Present',
      achievements: 'Key Achievements',
    },
    // Projects
    projects: {
      sectionTitle: 'Portfolio',
      heading: 'Featured',
      headingGradient: 'Projects',
      description: 'A showcase of my recent work and contributions across various technologies',
      viewProject: 'View Project',
      viewCode: 'View Code',
      techStack: 'Tech Stack',
    },
    // Contact
    contact: {
      sectionTitle: 'Get In Touch',
      heading: 'Let\'s Create',
      headingGradient: 'Together',
      description: 'Have a project in mind or want to collaborate? I\'d love to hear from you!',
      name: 'Your Name',
      email: 'Your Email',
      message: 'Your Message',
      sendMessage: 'Send Message',
      sending: 'Sending...',
      connectWith: 'Connect with me',
      quickContact: 'Quick Contact',
      sendEmail: 'Send Email',
      successMessage: 'Message sent successfully!',
      errorMessage: 'Failed to send message. Please try again.',
    },
  },
  om: {
    // Navbar
    nav: {
      home: 'Mana',
      skills: 'Dandeettii',
      experience: 'Muuxannoo',
      projects: 'Pirojektii',
      dashboard: 'Dhaabbataa',
      contact: 'Quunnamtii',
      resume: 'Walfakkeessaa',
      letsTalk: 'Haa Haasofnu',
      navigation: 'Navigeeshinii',
      downloadResume: 'Walfakkeessaa Buufadhu',
    },
    // Home
    home: {
      welcome: 'Baga Gara Portfolio Koo Dhuftan!',
      availableFor: 'Qophii dha',
      freelanceWork: 'Hojii Bilisaa',
      greeting: 'Akkam, Ani',
      name: 'Worku Teshome',
      intro: 'Ani barataa Software Engineering fi Full Stack Developer ta\'uuf tattaafataa jiru, akkasumas teeknooloojii fi misooma application weebii irratti fedhii guddaa qabuudha. React.js, Node.js fi MySQL fayyadamuun application weebii ammayyaa, saffisaa, nageenya qabuufi salphaatti itti fayyadamuun danda\'amu ijaaruuf nan hojjedha. Kaayyoon koo rakkoolee jireenya dhugaa teeknooloojii fayyadamuun furuu, koodii qulqulluu barreessuu, fi furmaata dijitaalaa bu\'a qabeessa ta\'e uumuudha. Yeroo hunda ogummaa koo guddisuu, teeknooloojii haaraa barachuu, akkasumas pirojektoota kalaqaa fi hawaasa fayyadan irratti hojjechuuf nan carraaqa. Yaada gara furmaata dijitaalaatti jijjiiruun hojii koo isa guddaadha! 🚀',
      headline1: 'Dijitaalii',
      headline2: 'Muuxannoo ijaaruu',
      tagline: 'Rakkoolee walxaxaa gara furmaata bareedaatti jijjiiruudhaan misoomsa kalaqaa.',
      viewWork: 'Hojii Ilaali',
      downloadCV: 'CV Buufadhu',
      yearsExp: 'Waggaa Muuxannoo',
      projectsBuilt: 'Pirojektii Ijaarame',
      dedication: 'Kennumsaa',
    },
    // Skills
    skills: {
      sectionTitle: 'Dandeettii & Teknooloojii',
      heading: 'Teknooloojii',
      headingGradient: 'Bu\'uuraa',
      description: 'Meeshaalee teknooloojii koo kan aplikeeshinoota ammayyaa, bal\'ataa fi raawwii gaarii qaban ijaaruuf',
      frontend: 'Frontend',
      backend: 'Backend',
      toolsDesign: 'Meeshaalee & Dizaayinii',
    },
    // Experience
    experience: {
      sectionTitle: 'Karaa Hojii',
      heading: 'Muuxannoo',
      headingGradient: 'Ogummaa',
      description: 'Imala koo gama itti gaafatamummaa fi dhaabbilee adda addaa keessa, ogummaa ijaaruu fi bu\'aa argamsiisuu',
      present: 'Ammaa',
      achievements: 'Milkaa\'ina Ijoo',
    },
    // Projects
    projects: {
      sectionTitle: 'Portifooliyoo',
      heading: 'Pirojektii',
      headingGradient: 'Adda',
      description: 'Agarsiisa hojii fi gumaacha koo dhiheenya kanaa teknooloojii adda addaa irratti',
      viewProject: 'Pirojektii Ilaali',
      viewCode: 'Koodii Ilaali',
      techStack: 'Teknooloojii Fayyadame',
    },
    // Contact
    contact: {
      sectionTitle: 'Quunnamtii',
      heading: 'Waliin Haa',
      headingGradient: 'Uumnu',
      description: 'Pirojektii sammuu keetti jiraa yookiin tumsa hojjechuu barbaaddaa? Isin irraa dhaga\'uun nan jaalladha!',
      name: 'Maqaa Keessan',
      email: 'Imeelii Keessan',
      message: 'Ergaa Keessan',
      sendMessage: 'Ergaa Ergi',
      sending: 'Ergamaa jira...',
      connectWith: 'Naan walqunnamaa',
      quickContact: 'Quunnamtii Saffisaa',
      sendEmail: 'Imeelii Ergi',
      successMessage: 'Ergaan milkaa\'inaan ergame!',
      errorMessage: 'Ergaa erguu dadhabde. Maaloo irra deebi\'ii yaali.',
    },
  },
  am: {
    // Navbar
    nav: {
      home: 'መነሻ',
      skills: 'ክህሎቶች',
      experience: 'ልምድ',
      projects: 'ፕሮጀክቶች',
      dashboard: 'ዳሽቦርድ',
      contact: 'ግንኙነት',
      resume: 'ሪዝዩሜ',
      letsTalk: 'እንነጋገር',
      navigation: 'አሰሳ',
      downloadResume: 'ሪዝዩሜ አውርድ',
    },
    // Home
    home: {
      welcome: 'ወደ ፖርትፎሊዮዬ እንኳን በደህና መጡ',
      availableFor: 'ዝግጁ ነኝ',
      freelanceWork: 'ነጻ ስራ',
      greeting: 'ሰላም፣ እኔ',
      name: 'ወርቁ ተሾመ',
      intro: 'ዘመናዊ ድር መተግበሪያዎችን በመገንባት ላይ ልምድ ያለው ፍቅረኛ ሙሉ ስታክ ገንቢ ነኝ። እንደ React፣ Node.js እና ክላውድ መድረኮች ያሉ ዘመናዊ ቴክኖሎጂዎችን በመጠቀም ሊመጠኑ የሚችሉ፣ ለተጠቃሚ ምቹ የሆኑ መፍትሄዎችን በመፍጠር ላይ ልዩ ችሎታ አለኝ። በንፁህ ኮድ እና ልዩ ተጠቃሚ ልምዶች ላይ በማተኮር፣ ሃሳቦችን ወደ ኃይለኛ ዲጂታል ምርቶች እቀይራለሁ።',
      headline1: 'ዲጂታል',
      headline2: 'ልምዶችን መገንባት',
      tagline: 'ውስብስብ ችግሮችን በፈጠራ ልማትና ዲዛይን በማቀላጠፍ ወደ የሚያምር መፍትሄ መቀየር።',
      viewWork: 'ሥራ ይመልከቱ',
      downloadCV: 'ሲቪ አውርድ',
      yearsExp: 'አመታት ልምድ',
      projectsBuilt: 'የተገነቡ ፕሮጀክቶች',
      dedication: 'ቁርጠኝነት',
    },
    // Skills
    skills: {
      sectionTitle: 'ክህሎቶች እና ቴክኖሎጂዎች',
      heading: 'ዋና',
      headingGradient: 'ቴክኖሎጂዎች',
      description: 'ዘመናዊ፣ ሊመጠኑ የሚችሉ እና ቀልጣፋ መተግበሪያዎችን ለመገንባት የእኔ የቴክኖሎጂ ስብስብ',
      frontend: 'ፊት ለፊት',
      backend: 'ጀርባ',
      toolsDesign: 'መሳሪያዎች እና ዲዛይን',
    },
    // Experience
    experience: {
      sectionTitle: 'የስራ መንገድ',
      heading: 'ሙያዊ',
      headingGradient: 'ልምድ',
      description: 'በተለያዩ ሚናዎች እና ኩባንያዎች የእኔ ጉዞ፣ እውቀት በመገንባት እና ውጤቶችን በማቅረብ',
      present: 'አሁን',
      achievements: 'ዋና ስኬቶች',
    },
    // Projects
    projects: {
      sectionTitle: 'ፖርትፎሊዮ',
      heading: 'ተለይተው',
      headingGradient: 'የቀረቡ ፕሮጀክቶች',
      description: 'በተለያዩ ቴክኖሎጂዎች ላይ የቅርብ ጊዜ ሥራዬና አስተዋፅዖዬ ማሳያ',
      viewProject: 'ፕሮጀክት ይመልከቱ',
      viewCode: 'ኮድ ይመልከቱ',
      techStack: 'የተጠቀምኩባቸው ቴክኖሎጂዎች',
    },
    // Contact
    contact: {
      sectionTitle: 'ግንኙነት ፍጠር',
      heading: 'በጋራ',
      headingGradient: 'እንፍጠር',
      description: 'በአእምሮዎ ውስጥ ፕሮጀክት አለዎት ወይም መተባበር ይፈልጋሉ? ከእርስዎ መስማት እወዳለሁ!',
      name: 'ስምዎ',
      email: 'ኢሜልዎ',
      message: 'መልእክትዎ',
      sendMessage: 'መልእክት ላክ',
      sending: 'በመላክ ላይ...',
      connectWith: 'ከእኔ ጋር ተገናኝ',
      quickContact: 'ፈጣን ግንኙነት',
      sendEmail: 'ኢሜል ላክ',
      successMessage: 'መልእክት በተሳካ ሁኔታ ተልኳል!',
      errorMessage: 'መልእክት መላክ አልተቻለም። እባክዎ እንደገና ይሞክሩ።',
    },
  },
};

export const LanguageProvider = ({ children }) => {
  const [language, setLanguage] = useState(() => {
    return localStorage.getItem('language') || 'en';
  });

  useEffect(() => {
    localStorage.setItem('language', language);
    document.documentElement.lang = language;
  }, [language]);

  const t = translations[language];

  const changeLanguage = (lang) => {
    if (translations[lang]) {
      setLanguage(lang);
    }
  };

  return (
    <LanguageContext.Provider value={{ language, changeLanguage, t }}>
      {children}
    </LanguageContext.Provider>
  );
};
