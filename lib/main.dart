import 'package:flutter/material.dart';

void main() => runApp(const CarouselDemoApp());

class CarouselDemoApp extends StatelessWidget {
  const CarouselDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CarouselView : Tony',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color(0xFF0A3A78)),
      home: const CarouselHomePage(),
    );
  }
}

class CarouselHomePage extends StatefulWidget {
  const CarouselHomePage({super.key});

  @override
  State<CarouselHomePage> createState() => _CarouselHomePageState();
}

class _CarouselHomePageState extends State<CarouselHomePage> {
  final CarouselController _heroController = CarouselController(initialItem: 1);

  @override
  void dispose() {
    _heroController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CarouselView : Tony'),
      ),
      body: ListView(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
            child: Text(
              'Hero layout (weighted)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: height / 2),
            child: CarouselView.weighted(
              controller: _heroController,
              itemSnapping: true,
              flexWeights: const <int>[1, 7, 1],
              children: DemoImage.values
                  .map((DemoImage image) => _HeroCard(imageInfo: image))
                  .toList(),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Text(
              'Multi-browse layout (weighted)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 60),
            child: CarouselView.weighted(
              flexWeights: const <int>[1, 2, 3, 2, 1],
              consumeMaxWeight: false,
              children: List<Widget>.generate(20, (int index) {
                return ColoredBox(
                  color: Colors.primaries[index % Colors.primaries.length].withOpacity(0.85),
                  child: const SizedBox.expand(),
                );
              }),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Text(
              'Uncontained layout (fixed itemExtent)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 200),
            child: CarouselView(
              itemExtent: 320,
              shrinkExtent: 200,
              children: List<Widget>.generate(12, (int index) {
                return _UncontainedCard(index: index, label: 'Item $index');
              }),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: FilledButton.tonal(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const FullScreenExtentPage()),
                );
              },
              child: const Text('Open full-screen (itemExtent, vertical)'),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: FilledButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const FullScreenWeightedPage()),
                );
              },
              child: const Text('Open full-screen (weighted, vertical)'),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.imageInfo});

  final DemoImage imageInfo;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    return Stack(
      alignment: AlignmentDirectional.bottomStart,
      children: <Widget>[
        ClipRect(
          child: OverflowBox(
            maxWidth: width * 7 / 8,
            minWidth: width * 7 / 8,
            child: Image(
              fit: BoxFit.cover,
              image: NetworkImage(
                'https://flutter.github.io/assets-for-api-docs/assets/material/${imageInfo.url}',
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                imageInfo.title,
                overflow: TextOverflow.clip,
                softWrap: false,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                imageInfo.subtitle,
                overflow: TextOverflow.clip,
                softWrap: false,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _UncontainedCard extends StatelessWidget {
  const _UncontainedCard({required this.index, required this.label});

  final int index;
  final String label;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.primaries[index % Colors.primaries.length].withOpacity(0.6),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 18),
          overflow: TextOverflow.clip,
          softWrap: false,
        ),
      ),
    );
  }
}

class FullScreenExtentPage extends StatelessWidget {
  const FullScreenExtentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Full-screen (itemExtent)')),
      body: CarouselView(
        scrollDirection: Axis.vertical,
        itemExtent: double.infinity,
        children: List<Widget>.generate(10, (int index) {
          return Center(
            child: Text(
              'Extent Item $index',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          );
        }),
      ),
    );
  }
}

class FullScreenWeightedPage extends StatelessWidget {
  const FullScreenWeightedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Full-screen (weighted)')),
      body: CarouselView.weighted(
        scrollDirection: Axis.vertical,
        flexWeights: const <int>[1],
        children: List<Widget>.generate(10, (int index) {
          return Center(
            child: Text(
              'Weighted Item $index',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          );
        }),
      ),
    );
  }
}

enum DemoImage {
  image0('The Flow', 'Sponsored | Season 1 Now Streaming', 'content_based_color_scheme_1.png'),
  image1('Through the Pane', 'Sponsored | Season 1 Now Streaming', 'content_based_color_scheme_2.png'),
  image2('Iridescence', 'Sponsored | Season 1 Now Streaming', 'content_based_color_scheme_3.png'),
  image3('Sea Change', 'Sponsored | Season 1 Now Streaming', 'content_based_color_scheme_4.png'),
  image4('Blue Symphony', 'Sponsored | Season 1 Now Streaming', 'content_based_color_scheme_5.png'),
  image5('When It Rains', 'Sponsored | Season 1 Now Streaming', 'content_based_color_scheme_6.png');

  const DemoImage(this.title, this.subtitle, this.url);
  final String title;
  final String subtitle;
  final String url;
}


