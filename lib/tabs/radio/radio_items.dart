import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:islami/shared/app_theme.dart';


class RadioItems extends StatefulWidget {
  final String title;
  final String url;

  const RadioItems({super.key, required this.title, required this.url});

  @override
  State<RadioItems> createState() => _RadioItemsState();
}

class _RadioItemsState extends State<RadioItems> {
  bool isPlaying = false;
  final AudioPlayer _player = AudioPlayer();

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _togglePlay() async {
    try {
      if (isPlaying) {
        await _player.pause();
      } else {
        await _player.play(UrlSource(widget.url));


        
      }
      setState(() {
        isPlaying = !isPlaying;
      });
    } catch (e) {
      // ignore: avoid_print
      print('Error playing radio: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('حدث خطأ أثناء تشغيل الإذاعة'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 15),
      padding: const EdgeInsets.all(8),
      height: size.height * 0.14,
      width: double.infinity,
      decoration: BoxDecoration(
        image: const DecorationImage(
          alignment: Alignment.bottomCenter,
          image: AssetImage('assets/images/Mosque-02 2 (1).png'),
        ),
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            widget.title,
            textAlign: TextAlign.center,
            maxLines: 1,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.black,
            ),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.favorite_border,
                  color: AppTheme.black,
                  size: 30,
                ),
              ),
              IconButton(
                onPressed: _togglePlay,
                icon: Icon(
                  isPlaying ? Icons.pause_circle : Icons.play_circle,
                  color: AppTheme.black,
                  size: 40,
                ),
              ),
              IconButton(
                onPressed: () {
                  _player.stop();
                  setState(() => isPlaying = false);
                },
                icon: Icon(Icons.stop, color: AppTheme.black, size: 30),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
