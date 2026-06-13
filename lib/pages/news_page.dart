import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/news_cubit.dart';
import '../cubit/news_state.dart';

/// Premium visual presentation interface hosting compiled telemetry logs for sport feeds.
class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Global Sports Feed", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () => context.read<NewsCubit>().loadSportsNews(),
          )
        ],
      ),
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          if (state is NewsLoading) {
            return const Center(child: CircularProgressIndicator(color: Colors.deepOrangeAccent));
          }
          
          if (state is NewsLoaded) {
            if (state.articles.isEmpty) {
              return const Center(child: Text("No sports broadcast logs found active."));
            }
            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: state.articles.length,
              itemBuilder: (context, index) {
                final article = state.articles[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "[ ${article.source.toUpperCase()} ]",
                          style: const TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold, fontSize: 11),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          article.title,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, height: 1.2),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          article.description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.grey[600], fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          if (state is NewsError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(state.errorMessage, textAlign: TextAlign.center, style: const TextStyle(color: Colors.red)),
              ),
            );
          }

          return const Center(child: Text("Initialize systemic handshake to pool articles."));
        },
      ),
    );
  }
}