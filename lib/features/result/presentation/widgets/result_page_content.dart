import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unity_apps_generator/core/consts.dart';
import 'package:unity_apps_generator/features/result/bloc/result_bloc.dart';
import 'package:unity_apps_generator/features/result/bloc/result_state.dart';
import 'package:unity_apps_generator/features/result/presentation/widgets/result_error.dart';
import 'package:unity_apps_generator/features/result/presentation/widgets/result_success.dart';

class ResultPageContent extends StatefulWidget {
  const ResultPageContent({super.key});

  @override
  State<StatefulWidget> createState() => _ResultPageContentState();
}

class _ResultPageContentState extends State<ResultPageContent>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<int> _animation;
  late CurvedAnimation _curvedAnimation;

  void _animateTo(int value) {
    _controller.reset();
    _animation = IntTween(begin: 1, end: value).animate(
      _curvedAnimation,
    );
    _controller.forward();
  }

  @override
  void initState() {
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 350));
    _curvedAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.linear);
    _animation = IntTween(begin: 1, end: maxPercent).animate(_curvedAnimation);
    _controller.forward();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ResultBloc, ResultState>(
        listenWhen: (p, c) => p.isLoading == true && c.isLoading == false,
        listener: (context, state) => _animateTo(maxPercent),
        child: BlocBuilder<ResultBloc, ResultState>(
          builder: (context, state) {
            final result = state.result;
            return state.isLoading
                ? Center(child: CupertinoActivityIndicator())
                : AnimatedBuilder(
                animation: _animation,
                builder: (context, child) => Opacity(
                    opacity: _animation.value / maxPercent,
                    child: state.error != null
                        ? ResultError()
                        : result != null
                        ? ResultSuccess(imgPath: result)
                        : SizedBox.shrink()));
          },
        ));
  }
}
