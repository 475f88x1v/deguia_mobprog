import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constant.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String _coverImage = 'assets/images/elise_cover.png';
  final String _profileImage = 'assets/images/moon_profile.png';

  ImageProvider? _getImageProvider(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    final coverProvider = _getImageProvider(_coverImage);
    final avatarProvider = _getImageProvider(_profileImage);

    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: coverProvider != null
                          ? DecorationImage(
                              image: coverProvider,
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: coverProvider == null
                        ? const Center(
                            child: Icon(
                              Icons.image,
                              size: 48,
                              color: Colors.grey,
                            ),
                          )
                        : null,
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundColor: Colors.grey[200],
                          backgroundImage: avatarProvider,
                          child: avatarProvider == null
                              ? Icon(
                                  Icons.person,
                                  size: ScreenUtil().setWidth(45),
                                  color: Colors.grey[600],
                                )
                              : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Enhancement 1: Customized Profile Name
                    CustomText(
                      text: 'Zyrell Grace De Guia',
                      fontSize: ScreenUtil().setSp(16),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    // Enhancement 2: Customized Followers & Following
                    Row(
                      children: [
                        CustomText(
                          text: '1.2K',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(6)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        CustomText(
                          text: '340',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(6)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: "Follow", onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: "Message",
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(1100),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Enhancement 3: Reusing PostCard
  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: 'Zyrell Grace De Guia',
          postContent:
              'Building cross-platform Flutter UIs for Mobile Programming!',
          date: 'Today at 10:30 AM',
          numOfLikes: 142,
          avatarImage: _profileImage,
        ),
        PostCard(
          userName: 'Zyrell Grace De Guia',
          postContent: 'Kinda nervous for our capstone next term TT',
          date: 'Yesterday at 4:15 PM',
          numOfLikes: 98,
          avatarImage: _profileImage,
        ),
        PostCard(
          userName: 'Zyrell Grace De Guia',
          postContent: 'Elise Zakaria, please marry me',
          date: '3 days ago',
          numOfLikes: 215,
          avatarImage: _profileImage,
        ),
      ],
    );
  }

  // Enhancement 4: Personalized About Tab
  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Education',
          post: 'BS Information Technology',
          description: 'Studying at National University - Manila',
          avatarImage: _profileImage,
        ),
        CustomInfo(
          name: 'Certifications',
          post: 'PMI Project Management Ready & IT Specialist',
          description: 'Certified in Project Management and Databases',
          avatarImage: _profileImage,
        ),
        CustomInfo(
          name: 'Interests',
          post: 'Mobile and Web Development',
          description: 'Still learning and exploring',
          avatarImage: _profileImage,
        ),
      ],
    );
  }

  // Enhancement 5: Photos Tab using GridView
  Widget _photos() {
    final List<String> photoUrls = [
      'https://picsum.photos/seed/nu_campus/300/300',
      'https://picsum.photos/seed/flutter_dev/300/300',
      'https://picsum.photos/seed/manila_city/300/300',
      'https://picsum.photos/seed/workspace_setup/300/300',
    ];

    return GridView.builder(
      primary: false,
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: photoUrls.length,
      itemBuilder: (context, index) {
        final path = photoUrls[index];
        final isNetwork =
            path.startsWith('http://') || path.startsWith('https://');

        return ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: path.isEmpty
              ? Container(
                  color: Colors.grey[300],
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                )
              : isNetwork
              ? Image.network(
                  path,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  ),
                )
              : Image.asset(
                  path,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
        );
      },
    );
  }
}
