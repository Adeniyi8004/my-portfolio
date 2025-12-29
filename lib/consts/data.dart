import 'package:awesome_portfolio/models/app_model.dart';
import 'package:awesome_portfolio/models/color_model.dart';
import 'package:awesome_portfolio/models/device_model.dart';
import 'package:awesome_portfolio/screen/miniProjects/education/education.dart';
import 'package:awesome_portfolio/screen/miniProjects/experience/experience.dart';
import 'package:device_frame/device_frame.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../models/experience_model.dart';
import '../models/skill_model.dart';
import '../screen/miniProjects/about/about.dart';
import '../screen/miniProjects/skills/skills.dart';

const double baseHeight = 790;
const double baseWidth = 1440;

List<DeviceModel> devices = [
  DeviceModel(
    device: Devices.android.onePlus8Pro,
    icon: Icons.android,
  ),
  DeviceModel(
    device: Devices.ios.iPhone13,
    icon: Icons.apple,
  ),
  DeviceModel(
    device: Devices.ios.iPad,
    icon: Icons.tablet,
  ),
];

List<ColorModel> colorPalette = [
  ColorModel(
    svgPath: "assets/images/cloudRed.svg",
    color: Colors.yellowAccent,
    gradient: const LinearGradient(
      begin: Alignment.bottomLeft,
      // transform: Grad,
      end: Alignment.topRight,
      colors: [Colors.yellowAccent, Colors.deepOrange],
    ),
  ),
  ColorModel(
    svgPath: "assets/images/cloudyBlue.svg",
    color: Colors.blue,
    gradient: const LinearGradient(
      begin: Alignment.topLeft,
      colors: [Colors.blue, Colors.black45],
    ),
  ),
  ColorModel(
      svgPath: "assets/images/cloudyBlue.svg",
      color: const Color(0xff00d6ca),
      gradient: const LinearGradient(
        colors: [Color(0xff00ebd5), Color(0xff293474)],
        stops: [0, 1],
        begin: Alignment.bottomRight,
        end: Alignment.topLeft,
      )),
  ColorModel(
    svgPath: "assets/images/cloudyBlue.svg",
    color: const Color(0xff123cd1),
    gradient: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment(-0.31, 0.95),
      colors: [Color(0xFF1042F4), Color(0x00203EA6)],
    ),
  ),
  ColorModel(
    svgPath: "assets/images/cloudyBlue.svg",
    color: Colors.purple,
    gradient: const LinearGradient(
      colors: [Color(0xffc95edb), Colors.black12],
      stops: [0, 1],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ),
  ColorModel(
    svgPath: "assets/images/cloudyBlue.svg",
    color: const Color(0xfff35a32),
    gradient: const LinearGradient(
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
      colors: [Colors.indigo, Colors.deepOrange], // Adjust colors as needed
    ),
  ),
];

List<AppModel> apps = [
  AppModel(
      title: "About",
      color: Colors.white,
      icon: Icons.person,
      screen: const AboutMe()),
  AppModel(
      title: "Skills",
      color: Colors.white,
      icon: Icons.ac_unit_rounded,
      screen: const Skills()),
  AppModel(
    title: "LinkedIn",
    assetPath: "assets/icons/linkedin.svg",
    color: Colors.white,
    link: linkedIn,
  ),
  AppModel(
    title: "Whatsapp",
    assetPath: "assets/icons/whatsapp-icon.svg",
    color: Colors.white,
    link: whatsapp,
  ),
  // AppModel(
  //   title: "Topmate",
  //   assetPath: "assets/icons/topMate.png",
  //   color: Colors.white,
  //   link: topMate,
  // ),
  AppModel(
      title: "Experience",
      color: Colors.white,
      icon: FontAwesomeIcons.idBadge,
      screen: const Experience()),
  AppModel(
    title: "Education",
    color: Colors.white,
    icon: FontAwesomeIcons.edge,
    screen: const Education(),
  ),
  AppModel(
    title: "Github",
    assetPath: "assets/icons/github.svg",
    color: Colors.white,
    link: github,
  ),
  AppModel(
    title: "Play Store",
    assetPath: "assets/icons/playstore.svg",
    color: Colors.white,
    link: playApps,
  ),
];

final List<JobExperience> education = [
  JobExperience(
    color: Colors.red,
    location: "Lagos, Nigeria",
    title: 'Electrical and Electronics Engineering',
    company: 'University Of Lagos',
    startDate: 'June 2018',
    endDate: 'January 2025',
    bulletPoints: [
      "Graduate of the University of Lagos",
    ],
  ),
];

final List<JobExperience> jobExperiences = [
  JobExperience(
    color: Colors.redAccent,
    location: "Lagos, Nigeria",
    title: 'IT Support Intern',
    company: 'DNY Initiatives',
    startDate: 'May 2016',
    endDate: 'Sept 2017',
    bulletPoints: [
      "Installed and configured operating systems, software, and networks.",
      "Assisted in troubleshooting hardware and software issues. ",
      "Provided technical support and trained new employees on IT tools. .",
    ],
  ),
  JobExperience(
    color: Colors.yellow,
    location: "Remote",
    title: 'Mobile Developer',
    company: 'Automotion Solutions',
    startDate: 'Sept 2024',
    endDate: 'Nov 2025',
    bulletPoints: [
      "Designed, developed, and maintained scalable mobile applications for the Payit platform across [iOS/Android/Both] ecosystems.",
      "Collaborated closely with cross-functional teams including product managers, backend developers, and UI/UX designers to deliver seamless user experiences.",
      "Integrated secure payment solutions, biometric authentication, and API-driven services for public and private sector digital services.",
      "Optimized application performance, improved app stability, and ensured responsiveness across a wide range of mobile devices.",
      "Implemented CI/CD pipelines for mobile releases to streamline testing, deployment, and updates.",
    ],
  ),
  JobExperience(
    color: Colors.blue,
    location: "Lagos, Nigeria",
    title: 'IT Support',
    company: 'University of Lagos (Staff Training Unit)',
    startDate: ' July 2025',
    endDate: 'Present',
    bulletPoints: [
      "Automated training certificate generation using Google Apps Script, Google Slides, and Google Fonts, significantly reducing manual processing time and errors.",
      "Designed and standardized certificate templates for various staff training programs in line with University of Lagos branding and quality standards.",
      "Customized certificates dynamically with participant data (names, course titles, dates, and signatures) for large-scale training cohorts.",
      "Facilitated training sessions for University of Lagos staff on emerging technologies, including Artificial Intelligence (AI), digital productivity tools, and technology applications relevant to their professional fields.",
      "Assisted in onboarding and guiding staff on Coursera course registration, enrollment, and learning pathways to support continuous professional development.",
      "Provided technical support to staff during online training programs and digital learning initiatives.",
      "Collaborated with the Staff Training Unit to improve digital workflows and enhance the efficiency of training administration.",
      "Documented training processes and created simple guides to help staff adopt new technologies more easily.",
    ],
  ),
  // Add more job experiences here...

  // JobExperience(
  //   color: Colors.orangeAccent,
  //   location: "Lagos, Nigeria",
  //   title: 'App Architecture Intern',
  //   company: 'Habeato',
  //   startDate: 'Oct 2021',
  //   endDate: 'Nov 2021',
  //   bulletPoints: [
  //     "Collaborated with founders to develop a HealthifyMe clone, demonstrating strong teamwork and app development skills.",
  //     "Engineered complex animations to enhance user experience and app visual appeal.",
  //     "Played an active role in system design processes, contributing to efficient and scalable app architecture.",
  //   ],
  // ),
  // JobExperience(
  //   color: Colors.greenAccent,
  //   location: "Remote",
  //   title: 'App Developer',
  //   company: 'Kylo Apps',
  //   startDate: 'Sep 2021',
  //   endDate: 'Oct 2021',
  //   bulletPoints: [
  //     "Collaborated as a team member in developing a cryptocurrency wallet, akin to Trust Wallet, showcasing strong teamwork and blockchain app development expertise.",
  //     "Proficiently integrated REST APIs into the application, enhancing its functionality and connectivity with external services."
  //   ],
  // ),
  // JobExperience(
  //   color: Colors.black,
  //   location: "Remote",
  //   title: 'Flutter App Intern',
  //   company: 'Cogent Web Services',
  //   startDate: 'Dec 2020',
  //   endDate: 'June 2021',
  //   bulletPoints: [
  //     "Independently developed a Life Simulator game using Flutter from scratch, applying state-of-the-art state management practices to ensure a top-tier user experience.",
  //     "Leveraged Flutter's robust features to craft an immersive and captivating gameplay experience, demonstrating proficiency in app development.",
  //     "Successfully implemented Google Ads, in-app purchases, and Hive database for efficient user data storage and monetization strategies.",
  //     "Generated creative ideas for client pitches, fostering creativity and ensuring the game's entertainment value and thought-provoking nature.",
  //     "Published the game on the Play Store, achieving over 5,000 downloads, showcasing the ability to deliver a popular and engaging mobile application.",
  //   ],
  // ),
];

const String linkedIn =
    "https://www.linkedin.com/in/emmanuel-adeniyi-b48812239/";
const String github = "https://github.com/Adeniyi8004";
const String whatsapp = "https://wa.me/2348118728004";
const String topMate = "https://topmate.io/highcoder";
const String resumeLink =
    "https://drive.google.com/file/d/1LO3Km6fFkJVW92MNXRLSYl--E9YlTHJd/view";
const String email = "adeniyiemmanuel1000@gmail.com";
String introduction =
    "With nearly a decade of hands‑on IT and software engineering experience, I’m a Mobile Developer & Cybersecurity Analyst who thrives at the intersection of secure, scalable applications and cutting‑edge tech. From my first role as an IT Intern at DNY Initiatives—where I built foundational skills in data analysis, network setup, and system maintenance—to my work today developing mission‑critical mobile solutions.\n\nWhen i am not developing I am mainly expanding my technical breadth";
const String playApps =
    "https://play.google.com/store/apps/details?id=ng.com.payit.app&hl=en_SG";

List<SkillsModel> skills = [
  SkillsModel(skillName: "Flutter", colorS: Colors.blue, iconPath: "random"),
  SkillsModel(
    skillName: "Firebase",
    colorS: Colors.yellow,
  ),
  SkillsModel(
    skillName: "Github",
    colorS: Colors.red,
  ),
  SkillsModel(
    skillName: "Dart",
    colorS: Colors.blue,
  ),
  SkillsModel(
    skillName: "Provider",
    colorS: Colors.orange,
  ),
  SkillsModel(
    skillName: "Riverpod",
    colorS: Colors.blue,
  ),
  SkillsModel(
    skillName: "CI/CD",
    colorS: Colors.yellow,
  ),
  SkillsModel(
    skillName: "Code Magic",
    colorS: Colors.orange,
  ),
  SkillsModel(
    skillName: "Firebase",
    colorS: Colors.yellow,
  ),
  SkillsModel(
    skillName: "REST API",
    colorS: Colors.yellow,
  ),
  SkillsModel(
    skillName: "Linux",
    colorS: Colors.green,
  ),
];

List<SkillsModel> languages = [
  SkillsModel(skillName: "Yoruba", colorS: Colors.orange),
  SkillsModel(skillName: "English", colorS: Colors.blueGrey),
];
