// widgets/movie_tile.dart
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../modelos/movie.dart';
import '../config.dart';

class MovieTile extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  const MovieTile({required this.movie, required this.onTap, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final posterUrl = movie.posterPath.isNotEmpty ? '$IMAGE_BASE_URL${movie.posterPath}' : null;
    return ListTile(
      leading: posterUrl != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: CachedNetworkImage(
                imageUrl: posterUrl,
                width: 50,
                height: 75,
                fit: BoxFit.cover,
                placeholder: (c, u) => Container(width:50,height:75,color:Colors.grey[300]),
                errorWidget: (c, u, e) => Icon(Icons.broken_image),
              ),
            )
          : Container(width:50,height:75,color:Colors.grey[300]),
      title: Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Row(
        children: [
          Icon(Icons.star, size: 14, color: Colors.amber),
          SizedBox(width: 4),
          Text(movie.voteAverage.toString()),
        ],
      ),
      onTap: onTap,
    );
  }
}
