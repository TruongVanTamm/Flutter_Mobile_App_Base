import 'dart:convert';

import 'package:easychinese_app/core/extensions/num.dart';
import 'package:easychinese_app/core/services/hanzi_writer_service.dart';
import 'package:easychinese_app/core/utils/common.dart';
import 'package:easychinese_app/presentation/widgets/common/rounded_container.dart';
import 'package:flutter/material.dart';
import 'package:stroke_order_animator/stroke_order_animator.dart';

class TestStrokeScreen extends StatefulWidget {
  const TestStrokeScreen({super.key});

  @override
  TestStrokeScreenState createState() => TestStrokeScreenState();
}

class TestStrokeScreenState extends State<TestStrokeScreen>
    with TickerProviderStateMixin {
  final _textController = TextEditingController();

  StrokeOrderAnimationController? _completedController;
  late Future<StrokeOrderAnimationController> _animationController;

  final _listCharExample = ["永", "你", "㼌", "丸", "亟", "罵"];

  @override
  void initState() {
    super.initState();

    _animationController = _loadStrokeOrder('永');
    _animationController.then((a) => _completedController = a);
  }

  @override
  void dispose() {
    _completedController?.dispose();
    super.dispose();
  }

  Future<StrokeOrderAnimationController> _loadStrokeOrder(
    String character,
  ) async {
    final strokeOrder = await _getStrokeOrder(character);

    final controller = StrokeOrderAnimationController(
      StrokeOrder(strokeOrder),
      this,
      onQuizCompleteCallback: (summary) {
        debugPrint('Quiz finished. ${summary.nTotalMistakes} mistakes');
        // Fluttertoast.showToast(
        //   msg: 'Quiz finished. ${summary.nTotalMistakes} mistakes',
        // );

        setState(() {});
      },
    );

    return controller;
  }

  Future<String> _getStrokeOrder(String character) async {
    if (!isChineseCharacter(character)) {
      throw Exception("Failed to get stroke order for '$character'");
    }

    final charData = HanziWriterService.jsonData[character];
    return jsonEncode(charData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          child: Column(
            children: [
              const SizedBox(height: 50),
              _buildCharacterInputField(),
              const SizedBox(height: 20),
              _buildStrokeOrderAnimationAndControls(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCharacterInputField() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.s),
          child: RoundedContainer(
            padding: EdgeInsets.symmetric(horizontal: 16.s, vertical: 12.s),
            borderRadius: 5.s,
            boxBorder: Border.all(width: 1.s, color: const Color(0xffF5F5F5)),
            child: TextField(
              controller: _textController,
              cursorHeight: 24.s,
              autofocus: true,
              style: const TextStyle(color: Colors.black),
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'Enter a character or tap example char',
                counterText: '',
              ),
              onChanged: _onTextFieldChanged,
            ),
          ),
        ),
        8.s.heightBox,
        Wrap(
          children: [
            Text('Examples: '),
            ..._listCharExample.asMap().entries.map((entry) {
              final index = entry.key;
              final char = entry.value;
              final isLast = index == _listCharExample.length - 1;

              return GestureDetector(
                onTap: () {
                  _textController.text = char;
                  _onTextFieldChanged(char);
                  FocusScope.of(context).unfocus();
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.0),
                  child: Text(isLast ? char : '$char,'),
                ),
              );
            }),
          ],
        ),
      ],
    );
  }

  void _onTextFieldChanged(String value) {
    if (value.characters.isEmpty) {
      return;
    }

    if (value.characters.length > 1) {
      _textController.text = value.characters.last;
      // Move cursor to end
      _textController.selection = TextSelection.fromPosition(
        TextPosition(offset: _textController.text.length),
      );
    }

    setState(() {
      _animationController = _loadStrokeOrder(_textController.text);
      _animationController.then((a) => _completedController = a);
    });
  }

  FutureBuilder<StrokeOrderAnimationController>
  _buildStrokeOrderAnimationAndControls() {
    return FutureBuilder(
      future: _animationController,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const CircularProgressIndicator();
        }
        if (snapshot.hasData) {
          return Expanded(
            child: Column(
              children: [
                _buildStrokeOrderAnimation(snapshot.data!),
                _buildAnimationControls(snapshot.data!),
              ],
            ),
          );
        }
        if (snapshot.hasError) {
          // debugPrint(snapshot.stackTrace.toString());
          return Text(snapshot.error.toString());
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildStrokeOrderAnimation(StrokeOrderAnimationController controller) {
    return StrokeOrderAnimator(
      controller,
      size: const Size(300, 300),
      key: UniqueKey(),
    );
  }

  Widget _buildAnimationControls(StrokeOrderAnimationController controller) {
    return ListenableBuilder(
      listenable: controller,
      builder:
          (context, child) => Flexible(
            child: GridView(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio: 3,
                crossAxisCount: 2,
                mainAxisSpacing: 10,
              ),
              primary: false,
              children: <Widget>[
                // CupertinoButton(
                //   child: const Text('Test'),
                //   onPressed: () {
                //     debugPrint('test run');

                //     // 釣.json
                //     final char = HanziWriterService.jsonData['釣'];
                //     debugPrint(char.toString());
                //   },
                // ),
                MaterialButton(
                  onPressed:
                      controller.isQuizzing
                          ? null
                          : (controller.isAnimating
                              ? controller.stopAnimation
                              : controller.startAnimation),
                  child:
                      controller.isAnimating
                          ? const Text('Stop animation')
                          : const Text('Start animation'),
                ),
                MaterialButton(
                  onPressed:
                      controller.isQuizzing
                          ? controller.stopQuiz
                          : controller.startQuiz,
                  child:
                      controller.isQuizzing
                          ? const Text('Stop quiz')
                          : const Text('Start quiz'),
                ),
                MaterialButton(
                  onPressed:
                      controller.isQuizzing ? null : controller.nextStroke,
                  child: const Text('Next stroke'),
                ),
                MaterialButton(
                  onPressed:
                      controller.isQuizzing ? null : controller.previousStroke,
                  child: const Text('Previous stroke'),
                ),
                MaterialButton(
                  onPressed:
                      controller.isQuizzing
                          ? null
                          : controller.showFullCharacter,
                  child: const Text('Show full character'),
                ),
                MaterialButton(
                  onPressed: controller.reset,
                  child: const Text('Reset'),
                ),
                MaterialButton(
                  onPressed: () {
                    controller.setShowOutline(!controller.showOutline);
                  },
                  child:
                      controller.showOutline
                          ? const Text('Hide outline')
                          : const Text('Show outline'),
                ),
                MaterialButton(
                  onPressed: () {
                    controller.setShowBackground(!controller.showBackground);
                  },
                  child:
                      controller.showBackground
                          ? const Text('Hide background')
                          : const Text('Show background'),
                ),
                MaterialButton(
                  onPressed: () {
                    controller.setShowMedian(!controller.showMedian);
                  },
                  child:
                      controller.showMedian
                          ? const Text('Hide medians')
                          : const Text('Show medians'),
                ),
                MaterialButton(
                  onPressed: () {
                    controller.setHighlightRadical(
                      !controller.highlightRadical,
                    );
                  },
                  child:
                      controller.highlightRadical
                          ? const Text('Unhighlight radical')
                          : const Text('Highlight radical'),
                ),
                MaterialButton(
                  onPressed: () {
                    controller.setShowUserStroke(!controller.showUserStroke);
                  },
                  child:
                      controller.showUserStroke
                          ? const Text('Hide user strokes')
                          : const Text('Show user strokes'),
                ),
              ],
            ),
          ),
    );
  }
}
