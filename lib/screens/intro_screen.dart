import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({Key? key}) : super(key: key);

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  PageController _controller = PageController();
  bool onLastPage = false;

  Widget _slide(String title, String subtitle, String image) {
    return Container(
      color: const Color(0xFF1E2B4D), // same navy as your app
      padding: const EdgeInsets.fromLTRB(24, 80, 24, 0),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: Colors.white70),
          ),
          Expanded(
            child: Image.asset(image, fit: BoxFit.contain),
          ),
          const SizedBox(height: 110), // space for the skip / dots / done row
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
          children: [
            PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  onLastPage = (index == 2);
                  print("$index, $onLastPage");
                });
              },
              children: [
                _slide(
                  "Plan your day",
                  "Write down everything you need to do in one place.",
                  'assets/images/plan.png',
                ),
                _slide(
                  "Tick off tasks",
                  "Tap a task to mark it as done.",
                  'assets/images/tick.png',
                ),
                _slide(
                  "Stay on track",
                  "Add due dates so nothing slips past you.",
                  'assets/images/track.png',
                ),
              ],
            ),
            Container(
              alignment: Alignment(0, 0.85),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, 'tasks');
                    },
                    child: Text(
                      'skip',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                  SmoothPageIndicator(
                    controller: _controller,
                    count: 3,
                    effect: SwapEffect(
                        dotColor: Colors.blue,
                        activeDotColor: Colors.white,
                        type: SwapType.yRotation),
                  ),
                  onLastPage
                      ? GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, 'tasks');
                      },
                      child: Text('done', style: TextStyle(color: Colors.grey)))
                      : GestureDetector(
                    onTap: () {
                      _controller.nextPage(
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeIn);
                    },
                    child: Icon(
                      Icons.arrow_forward,
                      color: Colors.grey,
                    ),
                  )
                ],
              ),
            )
          ],
        ));
  }
}
