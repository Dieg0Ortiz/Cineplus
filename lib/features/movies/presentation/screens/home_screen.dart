import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/movie_provider.dart';
import '../widgets/movie_list.dart';
import '../widgets/featured_movie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<MovieProvider>().loadMovies();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Consumer<MovieProvider>(
        builder: (context, provider, child) {
          return RefreshIndicator(
            onRefresh: () => provider.loadMovies(),
            child: CustomScrollView(
              slivers: [
                SliverAppBar.large(
                  floating: true,
                  backgroundColor: theme.colorScheme.surface,
                  title: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              theme.colorScheme.primary,
                              theme.colorScheme.tertiary,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.movie_filter_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'CinePlus',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    IconButton(
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.search_rounded,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      onPressed: () => context.go('/search'),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
                if (provider.error != null)
                  SliverToBoxAdapter(
                    child: Container(
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.errorContainer,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.error_outline_rounded,
                            color: theme.colorScheme.onErrorContainer,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Error al cargar. Desliza para reintentar.',
                              style: TextStyle(
                                color: theme.colorScheme.onErrorContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (provider.popularMovies.isNotEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      child: FeaturedMovie(
                        movie: provider.popularMovies.first,
                        onTap: () {
                          context.push(
                            '/movie/${provider.popularMovies.first.id}',
                          );
                        },
                      ),
                    ),
                  ),
                SliverToBoxAdapter(
                  child: MovieList(
                    title: '🔥 Populares',
                    movies: provider.popularMovies.skip(1).take(10).toList(),
                    isLoading:
                        provider.isLoading && provider.popularMovies.isEmpty,
                    onMovieTap: (movie) {
                      context.push('/movie/${movie.id}');
                    },
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
                SliverToBoxAdapter(
                  child: MovieList(
                    title: '🎬 En Cartelera',
                    movies: provider.nowPlayingMovies,
                    isLoading:
                        provider.isLoading && provider.nowPlayingMovies.isEmpty,
                    onMovieTap: (movie) {
                      context.push('/movie/${movie.id}');
                    },
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
                SliverToBoxAdapter(
                  child: MovieList(
                    title: '🚀 Próximamente',
                    movies: provider.upcomingMovies,
                    isLoading:
                        provider.isLoading && provider.upcomingMovies.isEmpty,
                    onMovieTap: (movie) {
                      context.push('/movie/${movie.id}');
                    },
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
                SliverToBoxAdapter(
                  child: MovieList(
                    title: '⭐ Mejor Valoradas',
                    movies: provider.topRatedMovies,
                    isLoading:
                        provider.isLoading && provider.topRatedMovies.isEmpty,
                    onMovieTap: (movie) {
                      context.push('/movie/${movie.id}');
                    },
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ),
          );
        },
      ),
    );
  }
}
