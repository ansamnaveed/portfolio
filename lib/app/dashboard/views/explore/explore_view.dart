import 'package:flutter/material.dart';
import 'package:fluttericon/font_awesome_icons.dart';
import 'package:portfolio/app/dashboard/views/explore/components/explore_tile.dart';

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        spacing: 8,
        children: [
          ExploreTile(
            title: "Export info",
            subtitle: "Export your profile as pdf resume",
            iconColor: Colors.red,
            icon: FontAwesome.file_pdf,
            onTap: () {},
          ),
          ExploreTile(
            title: "Write email",
            subtitle: "Write a professional email",
            iconColor: Colors.blue,
            icon: FontAwesome.mail,
            onTap: () {},
          ),
          ExploreTile(
            title: "View on web",
            subtitle: "View your profile on the web",
            iconColor: Colors.indigo,
            icon: FontAwesome.link,
            onTap: () {},
          ),
          ExploreTile(
            title: "Write message",
            subtitle: "Write a WhatsApp message",
            iconColor: Colors.lightGreen,
            icon: FontAwesome.whatsapp,
            onTap: () {},
          ),
          ExploreTile(
            title: "Cover letter",
            subtitle: "Write a professional cover letter",
            iconColor: Colors.teal,
            icon: FontAwesome.doc_text,
            onTap: () {},
          ),
          ExploreTile(
            title: "Ask AI",
            subtitle: "Get AI-generated content",
            iconColor: Colors.deepPurpleAccent,
            icon: Icons.assistant_outlined,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
