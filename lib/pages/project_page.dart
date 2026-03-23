import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:personal_portfolio/constants/app_colors.dart';
import 'package:personal_portfolio/widgets/custom_chip.dart';
import 'package:personal_portfolio/widgets/custom_title.dart';
import 'package:personal_portfolio/widgets/project_card.dart';

class ProjectPage extends StatelessWidget {
  const ProjectPage({super.key});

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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomTitle(title: "Projetos"),
                  Text(
                    "3 projetos",
                    style: GoogleFonts.spaceMono(
                      fontSize: 14,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Column(
                spacing: 15,
                children: [
                  ProjectCard(
                    projectImage: Image.asset("assets/images/cine_scope.png"),
                    customChip: CustomChip(
                      chipColor: AppColors.accent,
                      chipText: "Entertainment",
                    ),
                    projectTitle: "CineScope",
                    projectDescription:
                        "Site de avaliação de filmes desenvolvido como projeto da disciplina de PWFE do SENAI 'Roberto Mange'. O objetivo é integrar conhecimentos de Frontend e Backend em uma aplicação completa e funcional.",
                  ),
                  ProjectCard(
                    projectImage: Image.asset("assets/images/virtuose.png"),
                    customChip: CustomChip(
                      chipColor: AppColors.accent2,
                      chipText: "E-commerce",
                    ),
                    projectTitle: "Virtuose",
                    projectDescription:
                        "Loja virtual semi-funcional desenvolvida do zero com HTML e CSS puro, simulando a venda de instrumentos musicais. O projeto aplica conceitos de identidade visual, layout responsivo e boas práticas de marcação estudados ao longo do semestre.",
                  ),
                  ProjectCard(
                    projectImage: Image.asset("assets/images/safety_sight.png"),
                    customChip: CustomChip(
                      chipColor: AppColors.danger,
                      chipText: "Computer Vision",
                    ),
                    projectTitle: "SafetySight",
                    projectDescription:
                        "SafetySight is an artificial intelligence system developed to enhance safety in industrial environments. Using factory-installed cameras and computer vision algorithms, the AI ​​performs real-time verification of employees' correct use of Personal Protective Equipment (PPE).",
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
