import 'package:cached_network_image/cached_network_image.dart';
import 'package:clean_architecture/core/networking/api_constants.dart';
import 'package:clean_architecture/movies/domain/entities/movie.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class SearchMovieItem extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;

  const SearchMovieItem({super.key, required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Material(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 104,
            child: Row(
              children: [
                SizedBox(
                  width: 144,
                  height: double.infinity,
                  child: _MovieImage(path: movie.backdropPath),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movie.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              _year(movie.releaseDate),
                              style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 13,
                              ),
                            ),
                            if (movie.voteAverage > 0) ...[
                              const SizedBox(width: 10),
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 15,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                movie.voteAverage.toStringAsFixed(1),
                                style: TextStyle(
                                  color: Colors.grey[300],
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _year(String releaseDate) {
    if (releaseDate.isEmpty) return 'Unknown year';
    return releaseDate.split('-').first;
  }
}

class _MovieImage extends StatelessWidget {
  final String path;

  const _MovieImage({required this.path});

  @override
  Widget build(BuildContext context) {
    // The data layer maps a null backdrop_path to ''. Do not build an image
    // URL from an empty path: it would request the image base URL.
    if (path.isEmpty) {
      return const _ImagePlaceholder();
    }

    return CachedNetworkImage(
      imageUrl: ApiConstants.imageUrl(path),
      fit: BoxFit.cover,
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: Colors.grey[850]!,
        highlightColor: Colors.grey[800]!,
        child: Container(color: Colors.black),
      ),
      errorWidget: (context, url, error) => const _ImagePlaceholder(),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[850],
      child: Icon(Icons.movie_outlined, color: Colors.grey[600], size: 32),
    );
  }
}
