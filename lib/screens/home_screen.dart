// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/orange_model.dart';
import '../repository/orange_repository.dart';
import '../utils/constants.dart';
import '../widgets/orange_card.dart';
import 'detail_screen.dart';
import 'inapp_privacy_policy.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final OrangeRepository _repository = OrangeRepository();
  List<Orange> _oranges = [];
  List<Orange> _filteredOranges = [];
  bool _isLoading = true;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadOranges();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadOranges() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final oranges = await _repository.loadOranges();
      setState(() {
        _oranges = oranges;
        _filteredOranges = oranges;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading oranges: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _filterOranges(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredOranges = _oranges;
      } else {
        _filteredOranges = _oranges.where((orange) {
          return orange.name.toLowerCase().contains(query.toLowerCase()) ||
                 orange.description.toLowerCase().contains(query.toLowerCase()) ||
                 orange.location.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  void _navigateToDetail(Orange orange) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(orange: orange),
      ),
    );
  }

  void _navigateToPrivacyPolicy() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PrivacyPolicyScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppConstants.primaryColor,
        // Privacy Policy icon on the LEFT side
        leading: IconButton(
          icon: const Icon(Icons.privacy_tip_outlined, color: Colors.white),
          onPressed: _navigateToPrivacyPolicy,
          tooltip: 'Privacy Policy',
        ),
        title: Text(
          AppConstants.appName,
          style: GoogleFonts.poppins(
            fontSize: AppConstants.titleSize,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadOranges,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: AppConstants.primaryColor,
              boxShadow: [
                BoxShadow(
                  // ignore: duplicate_ignore
                  // ignore: deprecated_member_use
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: _filterOranges,
                decoration: InputDecoration(
                  hintText: 'Search oranges by name, location...',
                  hintStyle: GoogleFonts.openSans(
                    color: AppConstants.textSecondary,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppConstants.primaryColor,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            _filterOranges('');
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.paddingMedium,
                    vertical: AppConstants.paddingSmall,
                  ),
                ),
              ),
            ),
          ),
          
          // Results Count
          if (_searchQuery.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.paddingMedium,
                vertical: AppConstants.paddingSmall,
              ),
              color: AppConstants.accentColor.withOpacity(0.2),
              child: Text(
                '${_filteredOranges.length} result${_filteredOranges.length != 1 ? 's' : ''} found',
                style: GoogleFonts.openSans(
                  fontSize: AppConstants.captionSize,
                  fontWeight: FontWeight.w600,
                  color: AppConstants.textPrimary,
                ),
              ),
            ),
          
          // Orange List
          Expanded(
            child: _isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppConstants.primaryColor,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Loading oranges...',
                          style: GoogleFonts.openSans(
                            fontSize: AppConstants.bodySize,
                            color: AppConstants.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                : _filteredOranges.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 80,
                              color: AppConstants.textSecondary.withOpacity(0.5),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _searchQuery.isEmpty
                                  ? 'No oranges available'
                                  : 'No oranges found',
                              style: GoogleFonts.poppins(
                                fontSize: AppConstants.headingSize,
                                fontWeight: FontWeight.w600,
                                color: AppConstants.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (_searchQuery.isNotEmpty)
                              Text(
                                'Try different search terms',
                                style: GoogleFonts.openSans(
                                  fontSize: AppConstants.bodySize,
                                  color: AppConstants.textSecondary,
                                ),
                              ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        color: AppConstants.primaryColor,
                        onRefresh: _loadOranges,
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppConstants.paddingMedium,
                          ),
                          itemCount: _filteredOranges.length,
                          itemBuilder: (context, index) {
                            final orange = _filteredOranges[index];
                            return OrangeCard(
                              orange: orange,
                              onTap: () => _navigateToDetail(orange),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
      floatingActionButton: _filteredOranges.isNotEmpty
          ? Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(
                  colors: [
                    AppConstants.primaryColor,
                    AppConstants.secondaryColor,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppConstants.primaryColor.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: FloatingActionButton.extended(
                onPressed: () {},
                backgroundColor: Colors.transparent,
                elevation: 0,
                label: Text(
                  'Total: ${_filteredOranges.length}',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                icon: const Icon(Icons.local_florist, color: Colors.white),
              ),
            )
          : null,
    );
  }
}