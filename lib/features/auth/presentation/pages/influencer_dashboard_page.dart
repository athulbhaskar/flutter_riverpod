import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/auth_providers.dart';
import '../../domain/entities/auth_user.dart';
import '../../../../core/widgets/glass_container.dart';

class InfluencerDashboardPage extends ConsumerWidget {
  const InfluencerDashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          l10n.influencerDashboard,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => _showLogoutDialog(context, ref, l10n),
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: l10n.logout,
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF240b36), Color(0xFFc31432)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: authState.when(
            data: (user) => user != null
                ? SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildWelcomeHeader(context, user, l10n)
                            .animate()
                            .fadeIn(duration: 600.ms)
                            .slideY(begin: -0.2),
                        const SizedBox(height: 20),
                        _buildQuickStats(
                          context,
                          l10n,
                        ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.2),
                        const SizedBox(height: 20),
                        if (user.socialHandles != null &&
                            user.socialHandles!.isNotEmpty) ...[
                          _buildConnectedAccounts(
                            user,
                          ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.2),
                          const SizedBox(height: 20),
                        ],
                        _buildDashboardGrid(
                          context,
                          l10n,
                        ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
                        const SizedBox(height: 20),
                      ],
                    ),
                  )
                : const Center(
                    child: Text(
                      'No user data',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
            loading: () => const Center(
              child: CircularProgressIndicator(color: Colors.purpleAccent),
            ),
            error: (error, _) => Center(
              child: Text(
                'Error: $error',
                style: const TextStyle(color: Colors.redAccent),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeHeader(
    BuildContext context,
    AuthUser user,
    AppLocalizations l10n,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GlassContainer(
        padding: const EdgeInsets.all(24),
        opacity: 0.1,
        borderRadius: BorderRadius.circular(24),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.purpleAccent.withValues(alpha: 0.5),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purpleAccent.withValues(alpha: 0.2),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(
                Icons.star,
                size: 32,
                color: Colors.purpleAccent,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${l10n.welcomeMessage} ${user.name}!',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.category ?? 'Content Creator',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.purple.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.purple.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      l10n.influencerAccount.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.purpleAccent,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          Expanded(
            child: _StatCard(
              title: l10n.activeProjects,
              value: '5',
              icon: Icons.work,
              color: Colors.greenAccent,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatCard(
              title: l10n.totalEarnings,
              value: '\$3.2K',
              icon: Icons.monetization_on,
              color: Colors.orangeAccent,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatCard(
              title: l10n.followers,
              value: '12.5K',
              icon: Icons.people,
              color: Colors.blueAccent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardGrid(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.0,
        children: [
          _DashboardCard(
            title: l10n.myCampaigns,
            subtitle: l10n.myCampaignsDesc,
            icon: Icons.work,
            color: Colors.purpleAccent,
            onTap: () => _showComingSoon(context, l10n.myCampaigns, l10n),
          ),
          _DashboardCard(
            title: l10n.contentLibrary,
            subtitle: l10n.contentLibraryDesc,
            icon: Icons.photo_library,
            color: Colors.blueAccent,
            onTap: () => _showComingSoon(context, l10n.contentLibrary, l10n),
          ),
          _DashboardCard(
            title: l10n.earningsPayments,
            subtitle: l10n.earningsPaymentsDesc,
            icon: Icons.account_balance_wallet,
            color: Colors.greenAccent,
            onTap: () => _showComingSoon(context, l10n.earningsPayments, l10n),
          ),
          _DashboardCard(
            title: l10n.performanceAnalytics,
            subtitle: l10n.performanceAnalyticsDesc,
            icon: Icons.trending_up,
            color: Colors.orangeAccent,
            onTap: () =>
                _showComingSoon(context, l10n.performanceAnalytics, l10n),
          ),
          _DashboardCard(
            title: l10n.brandCollaborations,
            subtitle: l10n.brandCollaborationsDesc,
            icon: Icons.handshake,
            color: Colors.tealAccent,
            onTap: () =>
                _showComingSoon(context, l10n.brandCollaborations, l10n),
          ),
          _DashboardCard(
            title: l10n.profileSettings,
            subtitle: l10n.profileSettingsDesc,
            icon: Icons.person,
            color: Colors.grey,
            onTap: () => _showComingSoon(context, l10n.profileSettings, l10n),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF240b36),
        title: Text(l10n.logout, style: const TextStyle(color: Colors.white)),
        content: Text(
          l10n.logoutConfirmation,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(
              l10n.cancel,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.6)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              context.pop();
              ref.read(authStateProvider.notifier).logout();
              context.go('/');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(l10n.logout),
          ),
        ],
      ),
    );
  }

  Widget _buildConnectedAccounts(AuthUser user) {
    // Helper to get platform info
    (IconData, Color) getPlatformInfo(String id) {
      switch (id) {
        case 'instagram':
          return (FontAwesomeIcons.instagram, Colors.pinkAccent);
        case 'x':
          return (FontAwesomeIcons.xTwitter, Colors.white);
        case 'tiktok':
          return (FontAwesomeIcons.tiktok, Colors.cyanAccent);
        case 'youtube':
          return (FontAwesomeIcons.youtube, Colors.redAccent);
        default:
          return (Icons.link, Colors.grey);
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GlassContainer(
        padding: const EdgeInsets.all(16),
        opacity: 0.1,
        borderRadius: BorderRadius.circular(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Social Profile',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: user.socialHandles!.entries.map((entry) {
                  final id = entry.key;
                  final handle = entry.value;
                  final count = user.followerCounts?[id] ?? '0';
                  final (icon, color) = getPlatformInfo(id);

                  return Container(
                    width: 100,
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FaIcon(icon, color: color, size: 24),
                        const SizedBox(height: 8),
                        Text(
                          count,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          handle,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.6),
                            fontSize: 10,
                          ),
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showComingSoon(
    BuildContext context,
    String feature,
    AppLocalizations l10n,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          l10n.comingSoon(feature),
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.purple.withValues(alpha: 0.8),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(20),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _DashboardCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      opacity: 0.1,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: color.withValues(alpha: 0.3)),
                ),
                child: Icon(icon, size: 28, color: color),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 11,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
      opacity: 0.1,
      borderRadius: BorderRadius.circular(24),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
