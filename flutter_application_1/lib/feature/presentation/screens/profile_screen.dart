import 'package:flutter/material.dart';
import 'package:flutter_application_1/statemanagement/theme/cubit/dark_mode_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  
  @override
  Widget build(BuildContext context) {
    final colorAccess=Theme.of(context).colorScheme ;
    return Scaffold(
      backgroundColor: colorAccess.background,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomProfileImage(),
                SizedBox(height: 20),
                Text(
                  'Shereen Elsamadisy',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: colorAccess.onSurface,
                    fontSize: 30,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'shereenelsamadisy@gmail.com',
                  style: TextStyle(
                    color: colorAccess.outline,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: 150,
                  alignment: Alignment.center,
                  margin: EdgeInsets.all(8),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [colorAccess.secondary, colorAccess.tertiary],
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Text(
                    'Edit Profile',
                    style: TextStyle(fontSize: 16, color: colorAccess.onPrimary),
                  ),
                ),
                SizedBox(height: 30),
                Row(
                  children: [
                    Expanded(
                      child: CustomContainer(
                        subText: '124',
                        textColor: colorAccess.primary,
                        textName: 'Completed',
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: CustomContainer(
                        subText: '92 %',
                        textColor:colorAccess.onError,
                        textName: 'Productivity',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'SETTINGS',
                      style: TextStyle(
                        fontSize: 14,
                        color: colorAccess.outline,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: colorAccess.surfaceContainer,
                  ),
                  child: Column(
                    children: [
                      CustomAccountSetting(),
                      Divider(color:colorAccess.surfaceContainer),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListTile(
                          leading: Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: colorAccess.surfaceTint,
                            ),
                            child: Icon(
                              Icons.dark_mode_outlined,
                              color: colorAccess.onError,
                            ),
                          ),
                          trailing: BlocBuilder<DarkModeCubit, DarkModeState>(
                            builder: (context, state) {
                            
                              return Switch(
                                activeColor: colorAccess.surfaceTint,
                                activeThumbColor: colorAccess.onError,
                                inactiveThumbColor:colorAccess.onPrimary,
                                inactiveTrackColor: colorAccess.surfaceContainerLow,
                                value: state.themeMode==ThemeMode.dark,
                                onChanged: (value) {
                                    context.read<DarkModeCubit>().changeAppMode( value);
                                  
                                },
                              );
                            },
                          ),
                          subtitle: Text(
                            'Switch between light and dark themes',style: TextStyle(color: colorAccess.outline),
                          ),
                          title: Text(
                            'Dark Mode',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: colorAccess.onSurface,
                            ),
                          ),
                        ),
                      ),
                      Divider(color: colorAccess.surfaceContainer),
                      CustomNotification(),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'DANDER ZONE',
                      style: TextStyle(
                        fontSize: 14,
                        color: colorAccess.error,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: colorAccess.surfaceContainer,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: GestureDetector(
                      onTap: () {},
                      child: Row(
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: colorAccess.surfaceTint,
                            ),
                            child: Icon(
                              Icons.logout_outlined,
                              color: colorAccess.error,
                            ),
                          ),
                          SizedBox(width: 15),
                          Text(
                            'Sign Out',
                            style: TextStyle(
                              color: colorAccess.error,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomNotification extends StatelessWidget {
  const CustomNotification({super.key});

  @override
  Widget build(BuildContext context) {
    final colorAccess=Theme.of(context).colorScheme ;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: colorAccess.surfaceTint,
          ),
          child: Icon(
            Icons.notifications_active_outlined,
            color: colorAccess.error,
          ),
        ),
        trailing: IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.arrow_forward_ios_rounded,
            color: colorAccess.surfaceContainerLow,
          ),
        ),
        subtitle: Text('Manage your alerts and reminders',style: TextStyle(color: colorAccess.outline),),
        title: Text(
          'Notifications',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: colorAccess.onSurface,
          ),
        ),
      ),
    );
  }
}

class CustomAccountSetting extends StatelessWidget {
  const CustomAccountSetting({super.key});

  @override
  Widget build(BuildContext context) {
    final colorAccess=Theme.of(context).colorScheme ;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: colorAccess.surfaceContainerHighest,
          ),
          child: Icon(Icons.person_outline, color: colorAccess.primary),
        ),
        trailing: IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.arrow_forward_ios_rounded,
            color: colorAccess.surfaceContainerLow,
          ),
        ),
        subtitle: Text('Security, privacy, and personal info',style: TextStyle(color: colorAccess.outline),),
        title: Text(
          'Account Settings',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: colorAccess.onSurface,
          ),
        ),
      ),
    );
  }
}

class CustomProfileImage extends StatelessWidget {
  const CustomProfileImage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorAccess=Theme.of(context).colorScheme ;
    return Stack(
      alignment: AlignmentGeometry.center,
      children: [
        CircleAvatar(radius: 55, backgroundImage: AssetImage('assets/images/image2.jpg')),
        Positioned(
          right: 2,
          bottom: 3,
          child: GestureDetector(
            onTap: () {},
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: colorAccess.primary,
              ),
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Icon(
                  Icons.mode_edit_outline_outlined,
                  color: colorAccess.onPrimary,
                  size: 15,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CustomContainer extends StatelessWidget {
  CustomContainer({
    super.key,
    required this.textColor,
    required this.subText,
    required this.textName,
  });
  String textName;
  Color textColor;
  String subText;
  @override
  Widget build(BuildContext context) {
    final colorAccess=Theme.of(context).colorScheme ;
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorAccess.surfaceContainer,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            textName,
            style: TextStyle(
              color: textColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(subText
            ,
            style: TextStyle(
              color: colorAccess.outline,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
