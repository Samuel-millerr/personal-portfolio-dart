import 'package:flutter/material.dart';
import 'package:personal_portfolio/constants/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:personal_portfolio/widgets/avatar.dart';
import 'package:personal_portfolio/widgets/small_info_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 25, horizontal: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Avatar(
                  size: 125,
                  photo:
                      "https://avatars.githubusercontent.com/u/196840558?v=4",
                ),
                SizedBox(height: 10),
                Text(
                  "Samuel Miller",
                  style: GoogleFonts.syne(
                    color: AppColors.textDetail,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    height: 1.1,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "// Desenvolvedor de Sistemas Júnior",
                  style: GoogleFonts.spaceMono(
                    fontSize: 14,
                    color: AppColors.accent2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Desenvolvedor focado em criar aplicações modernas e bem estruturadas, com experiência em projetos utilizando Flutter, Spring e FastAPI. Busco constantemente evoluir minhas habilidades e construir soluções eficientes, escaláveis e com ótima experiência de usuário.",
                  style: GoogleFonts.syne(
                    fontSize: 15,
                    color: AppColors.muted,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              SmallInfoWidget(number: "3", text: "Projetos"),
              SmallInfoWidget(number: "3", text: "Projetos"),
              SmallInfoWidget(number: "3", text: "Projetos"),
            ],
          ),
          Column(),
          Column(),
        ],
      ),
    );
  }
}
