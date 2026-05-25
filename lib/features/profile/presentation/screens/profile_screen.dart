import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/profile_model.dart';
import '../widgets/stat_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const profile = ProfileModel(
      name: 'Elena Gómez',
      bio: 'Entusiasta de Flutter y diseño UI/UX • México City',
      avatarUrl: 'https://i.pravatar.cc/150?img=47',
      posts: 128,
      followers: '12.5k',
      following: 943,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.settings),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 24),

            // Foto de perfil
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(profile.avatarUrl),
            ),
            const SizedBox(height: 12),

            // Nombre
            Text(
              profile.name,
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),

            // Bio
            Text(
              profile.bio,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Stats: Row + Expanded
            Row(
              children: [
                StatItem(value: '${profile.posts}', label: 'Posts'),
                StatItem(value: profile.followers, label: 'Seguidores'),
                StatItem(value: '${profile.following}', label: 'Seguidos'),
              ],
            ),
            const SizedBox(height: 24),

            // Banner con Badge (Stack + Positioned)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Banner
                  Container(
                    width: double.infinity,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7B2FF7), Color(0xFF2196F3)],
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.flutter_dash,
                            color: Colors.white, size: 32),
                        const SizedBox(width: 8),
                        Text(
                          'Flutter Dev',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Badge DESTACADA
                  Positioned(
                    top: -10,
                    right: -10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'DESTACADA',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}