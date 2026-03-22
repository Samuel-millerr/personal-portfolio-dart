import 'package:flutter/material.dart';
import 'package:personal_portfolio/constants/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:personal_portfolio/widgets/avatar.dart';
import 'package:personal_portfolio/widgets/custom_chip.dart';
import 'package:personal_portfolio/widgets/custom_title.dart';
import 'package:personal_portfolio/widgets/experience_card.dart';
import 'package:personal_portfolio/widgets/small_info_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 25, horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Avatar(
                    size: 125,
                    photo:
                        "https://avatars.githubusercontent.com/u/196840558?v=4",
                  ),
                  SizedBox(height: 10),
                  CustomTitle(title: "Samuel Miller"),
                  SizedBox(height: 4),
                  Text(
                    "// Desenvolvedor de Sistemas Júnior",
                    style: GoogleFonts.spaceMono(
                      fontSize: 14,
                      color: AppColors.accent2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Desenvolvedor focado em criar aplicações modernas e bem estruturadas, com experiência em projetos utilizando Flutter, Spring e FastAPI. Busco constantemente evoluir minhas habilidades e construir soluções eficientes, escaláveis.",
                    style: GoogleFonts.syne(
                      fontSize: 15,
                      color: AppColors.muted,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmallInfoWidget(number: "3", text: "Projects"),
                  SmallInfoWidget(number: "3", text: "Year Exp"),
                  SmallInfoWidget(number: "13", text: "Techs"),
                ],
              ),
              SizedBox(height: 30),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "// TECH STACK",
                    style: GoogleFonts.spaceMono(
                      fontSize: 16,
                      color: AppColors.muted,
                    ),
                  ),
                  SizedBox(height: 15),
                  Wrap(
                    spacing: 12.0,
                    runSpacing: 12.0,
                    children: [
                      CustomChip(
                        chipColor: AppColors.accent,
                        chipText: "Python",
                      ),
                      CustomChip(
                        chipColor: AppColors.accent,
                        chipText: "FastAPI",
                      ),
                      CustomChip(chipColor: AppColors.accent, chipText: "Java"),
                      CustomChip(
                        chipColor: AppColors.accent,
                        chipText: "Spring",
                      ),
                      CustomChip(
                        chipColor: AppColors.accent2,
                        chipText: "MySQL",
                      ),
                      CustomChip(chipColor: AppColors.accent2, chipText: "Git"),
                      CustomChip(
                        chipColor: AppColors.accent,
                        chipText: "Django",
                      ),
                      CustomChip(
                        chipColor: AppColors.accent2,
                        chipText: "PostgreSQL",
                      ),
                      CustomChip(chipColor: AppColors.danger, chipText: "HTML"),
                      CustomChip(chipColor: AppColors.danger, chipText: "CSS"),
                      CustomChip(
                        chipColor: AppColors.danger,
                        chipText: "React",
                      ),
                      CustomChip(chipColor: AppColors.danger, chipText: "Vue"),
                      CustomChip(chipColor: AppColors.accent, chipText: "JS"),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 30),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 15,
                children: [
                  Text(
                    "// EXPERIENCE",
                    style: GoogleFonts.spaceMono(
                      fontSize: 16,
                      color: AppColors.muted,
                    ),
                  ),
                  ExperienceCard(
                    icon: Icons.business,
                    enterpriseName: "Robert Bosch",
                    position: "Young Apprentice",
                    startYear: "2025",
                    endYear: "Present",
                  ),
                  ExperienceCard(
                    icon: Icons.school,
                    enterpriseName: "Senai 'Roberto Mange'",
                    position: "System Development Technician",
                    startYear: "2025",
                    endYear: "2026",
                  ),
                  ExperienceCard(
                    icon: Icons.computer,
                    enterpriseName: "MS Educacional",
                    position: "Computer Teacher",
                    startYear: "2023",
                    endYear: "2024",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
