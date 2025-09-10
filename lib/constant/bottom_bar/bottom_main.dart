import 'package:flutter/material.dart';


class BottomMain extends StatefulWidget {
  const BottomMain({super.key});

  @override
  State<BottomMain> createState() => _BottomMainState();
}

class _BottomMainState extends State<BottomMain> {
  int _selectedIndex = 0;
  int? roles;

  List<Widget> get _screen {
    return [
     Center(child: Text('home_page_title')),
      Center(child: Text('chat_page_title')),
      Center(child: Text('mitra_page_title')),
      Center(child: Text('profile_page_title')),];
  }

  





  void _onTapSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isOwner = roles == 1;

    return Scaffold(
      body: _screen.elementAt(_selectedIndex),
      bottomNavigationBar: isOwner
          ? Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  height: 80,
                  child: ClipPath(
                    clipper: BottomNavClipper(),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Color(0xFFF5EFD6),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildNavItem(
                            index: 0,
                            icon: Icons.home,
                            label: 'home_button',
                            isSelected: _selectedIndex == 0,
                          ),
                          _buildNavItem(
                            index: 1,
                            icon: Icons.chat_bubble_outline,
                            label: 'chat_button',
                            isSelected: _selectedIndex == 1,
                          ),
                          const SizedBox(width: 60),
                          _buildNavItem(
                            index: 2,
                            icon: Icons.business_center_outlined,
                            label: 'mitra_button',
                            isSelected: _selectedIndex == 2,
                          ),
                          _buildNavItem(
                            index: 3,
                            icon: Icons.person_outline,
                            label: 'profile_button',
                            isSelected: _selectedIndex == 3,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: -20,
                  left: MediaQuery.of(context).size.width / 2 - 30,
                  child: GestureDetector(
                    onTap: () async {
                  

                      if (!context.mounted) return;


                  
                    },
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        color: Color(0xFF6B4C3A),
                        shape: BoxShape.circle,
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const Icon(Icons.home, color: Colors.white, size: 24),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              width: 16,
                              height: 16,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.add,
                                color: Color(0xFF6B4C3A),
                                size: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            )
          : Container(
              height: 80,
              decoration: const BoxDecoration(
                color: Color(0xFFF5EFD6),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildNavItem(
                    index: 0,
                    icon: Icons.home,
                    label: 'home_button',
                    isSelected: _selectedIndex == 0,
                  ),
                  _buildNavItem(
                    index: 1,
                    icon: Icons.chat_bubble_outline,
                    label: 'chat_button',
                    isSelected: _selectedIndex == 1,
                  ),
                  _buildNavItem(
                    index: 2,
                    icon: Icons.business_center_outlined,
                    label: 'mitra_button',
                    isSelected: _selectedIndex == 2,
                  ),
                  _buildNavItem(
                    index: 3,
                    icon: Icons.person_outline,
                    label: 'profile_button',
                    isSelected: _selectedIndex == 3,
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => _onTapSelected(index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: isSelected
                  ? BoxDecoration(
                      color: const Color(0xFF6B4C3A),
                      borderRadius: BorderRadius.circular(20),
                    )
                  : null,
              child: Icon(
                icon,
                color: isSelected ? Colors.white : const Color(0xFF8B8B8B),
                size: 24,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              // style: isSelected 
                //  ? TextConfig.alertMedium.copyWith(color: const Color(0xFF6B4C3A))
                //  : TextConfig.alertSmall.copyWith(color: const Color(0xFF8B8B8B)),
            ),
          ],
        ),
      ),
    );
  }
}

class BottomNavClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    double w = size.width;
    double h = size.height;

    path.lineTo(0, 0);

    path.lineTo(w * 0.35, 0);

    path.quadraticBezierTo(w * 0.40, 0, w * 0.40, 20);
    path.arcToPoint(
      Offset(w * 0.60, 20),
      radius: const Radius.circular(30),
      clockwise: false,
    );
    path.quadraticBezierTo(w * 0.60, 0, w * 0.65, 0);

    path.lineTo(w, 0);

    path.lineTo(w, h);

    path.lineTo(0, h);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
