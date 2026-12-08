import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class ButtonWidget extends StatelessWidget {
  const new({
    super.key,
    required this.onPressed,
  });
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: .circular(30),
          boxShadow: [BoxShadow(
              color: Color(0xFFed591e),
              offset: Offset(0,4),
              blurRadius: 0,
              spreadRadius: 0
          )]
      ),
      child: ElevatedButton(style: ElevatedButton.styleFrom(
        elevation: 0,
        shadowColor: Colors.transparent,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),onPressed: onPressed, child: Text("Generate!", style: GoogleFonts.googleSansFlex(
          fontSize: 18,
          fontWeight: .bold,
          color: Color(0xFFfa4e03)
      ),)),
    );
  }
}