import 'dart:io';
import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/modules/userDetailScreen/widget/volume_text.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:zego_express_engine/zego_express_engine.dart';
import 'package:zego_uikit/zego_uikit.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import '../controllers/chate_detail_screen_controller.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/repository/chatRepo.dart';
import 'package:ability_amore/app/commanModels/chatRoomModel.dart';
import 'package:open_filex/open_filex.dart';

class ChateDetailScreenView extends GetView<ChateDetailScreenController> {
  final TextEditingController addController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ImagePicker _imagePicker = ImagePicker(); // Image picker instance
  ChateDetailScreenView({super.key});

  @override
  Widget build(BuildContext context) {



    // var oppositeParticipant = controller.chatRoomData.value.participants!
    //     .firstWhere((participant) =>
    //         participant.userId != FirebaseAuth.instance.currentUser!.uid);
    // print(oppositeParticipant.userId);
    // print(FirebaseAuth.instance.currentUser!.uid);
    // print('+++++++++++++++++++++++++++++++++++++++++++++++++');
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    // controller.getOppUser(oppositeParticipant.userId);


    WidgetsBinding.instance.addPostFrameCallback((_) async {
      controller.platinum.refresh(); // Ensure the UI reacts to the change
      print("!!!!!!!!55!");
      print(controller.platinum.value);  // Check if it prints the correct value
    });

    print(controller.platinum.value);
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new, size: width * 0.05),
            onPressed: () => Get.back(),
          ),
          title: Obx(
            () => controller.initializeData.value
                ? Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: width * 0.3,
                          height: width * 0.05,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(width * 0.025)),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          width: width * 0.2,
                          height: width * 0.03,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(width * 0.025)),
                        ),
                      ],
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MySubHeadingText(
                        text: controller.userName.value,
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                      ),
                      MySubHeadingText(
                        text: "Today",
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        fontSize: width * 0.03,
                      ),
                    ],
                  ),
          ),
          actions: [
            Obx(
                  () {
                bool isBlocked = controller.isBlocked.value;
                bool isBlockedByOppositeUser = controller.isBlockedByOppositeUser.value;
                bool isPremium = controller.platinum.value;
                bool initializedData = controller.initializeData.value;
      print(isPremium);
      print('11111');
                if (controller.platinum.value) {
                  return Row(
                    children: [
                      // For Voice Call
                      !isBlocked && !isBlockedByOppositeUser
                          ? initializedData
                          ? Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          width: width * 0.1,
                          height: height * 0.05,
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(width * 0.025),
                          ),
                        ),
                      )
                          : ZegoSendCallInvitationButton(
                        isVideoCall: false,
                        timeoutSeconds: 30,
                        clickableBackgroundColor: Colors.white,
                        buttonSize: Size(width * 0.1, height * 0.05),
                        invitees: [
                          ZegoUIKitUser(
                            id: controller.oppositeUser.value!.uid,
                            name: controller.oppositeUser.value!.name,
                          ),
                        ],
                        onPressed: (code, message, p2) {
                          print("onpressed call----");
                          print('Code: $code, Message: $message, P2: $p2');
                          ZegoExpressEngine.instance.setAudioRouteToSpeaker(true);
                        },
                        iconSize: Size(width * 0.08, width * 0.08),
                        icon: ButtonIcon(
                          icon: SvgPicture.asset('assets/svg/icons/Call_icon.svg'),
                        ),
                      )
                          : const SizedBox(),
      
                      // For Video Call
                      !isBlocked && !isBlockedByOppositeUser
                          ? initializedData
                          ? Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          width: width * 0.1,
                          height: height * 0.05,
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(width * 0.025),
                          ),
                        ),
                      )
                          : ZegoSendCallInvitationButton(
                        isVideoCall: true,
                        clickableBackgroundColor: Colors.white,
                        timeoutSeconds: 30,
                        buttonSize: Size(width * 0.1, height * 0.05),
                        onPressed: (code, message, p2) {
                          print("onpressed call----");
                          print('Code: $code, Message: $message, P2: $p2');
                          ZegoExpressEngine.instance.setAudioRouteToSpeaker(true);
                        },
                        invitees: [
                          ZegoUIKitUser(
                            id: controller.oppositeUser.value!.uid,
                            name: controller.oppositeUser.value!.name,
                          ),
                        ],
                        iconSize: Size(width * 0.08, width * 0.08),
                        icon: ButtonIcon(
                          icon: SvgPicture.asset('assets/svg/icons/Video_Icon.svg'),
                        ),
                      )
                          : const SizedBox(),
                    ],
                  );
                } else {
                  return const SizedBox(); // If not premium, return an empty widget.
                }
              },
            ),
            // The Popup Menu Button remains unchanged
            PopupMenuButton<String>(
              icon: Icon(Icons.more_vert_outlined, size: width * 0.06),
              onSelected: (String result) {
                print(result);
                if (result == 'Block' || result == 'Unblock') {
                  controller.blockUser(controller.oppositeUser.value!.uid,
                      !controller.isBlocked.value);
                }
      
                else if(result =="Report"){
                  controller.reportUser(reportedBy: controller.userData.value?.uid??'', reportedUser: controller.oppositeUser.value?.uid??'');
                }
              },
              itemBuilder: (BuildContext context) {
                return <PopupMenuEntry<String>>[
                  PopupMenuItem<String>(
                    value: controller.isBlocked.value ? 'Unblock' : 'Block',
                    child: Row(
                      children: [
                        Icon(
                          controller.isBlocked.value ? Icons.undo : Icons.block,
                          size: width * 0.05,
                        ),
                        SizedBox(width: width * 0.01),
                        Obx(
                              () => MySubHeadingText(
                            text: controller.isBlocked.value ? 'Unblock' : 'Block',
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: width * 0.03,
                          ),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'Report',
                    child: Row(
                      children: [
                        Icon(
                          Icons.flag_outlined,
                          size: width * 0.05,
                        ),
                        SizedBox(width: width * 0.01),
                        MySubHeadingText(
                          text: 'Report',
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: width * 0.03,
                        ),
                      ],
                    ),
                  ),
                ];
              },
            ),
            SizedBox(width: width * 0.03),
          ],
      
          // actions: [
          //   if (controller.platinum.value) ...[
          //     Obx(
          //       () => !controller.isBlocked.value &&
          //               !controller.isBlockedByOppositeUser.value
          //           ? controller.initializeData.value
          //               ? Shimmer.fromColors(
          //                   baseColor: Colors.grey[300]!,
          //                   highlightColor: Colors.grey[100]!,
          //                   child: Container(
          //                     width: width * 0.1,
          //                     height: height * 0.05,
          //                     margin: const EdgeInsets.symmetric(horizontal: 8),
          //                     decoration: BoxDecoration(
          //                         color: Colors.white,
          //                         borderRadius:
          //                             BorderRadius.circular(width * 0.025)),
          //                   ),
          //                 )
          //               : ZegoSendCallInvitationButton(
          //                   isVideoCall: false,
          //                   timeoutSeconds: 30,
          //                   clickableBackgroundColor: Colors.white,
          //                   buttonSize: Size(
          //                     width * 0.1,
          //                     height * 0.05,
          //                   ),
          //                   invitees: [
          //                     ZegoUIKitUser(
          //                       id: controller.oppositeUser.value!.uid,
          //                       name: controller.oppositeUser.value!.name,
          //                     ),
          //                   ],
          //                   onPressed: (code, message, p2) {
          //                     print('Code: $code, Message: $message, P2: $p2');
          //                     ZegoExpressEngine.instance
          //                         .setAudioRouteToSpeaker(false);
          //                   },
          //                   iconSize: Size(width * 0.08, width * 0.08),
          //                   icon: ButtonIcon(
          //                     icon: SvgPicture.asset(
          //                         'assets/svg/icons/Call_icon.svg'),
          //                   ),
          //                 )
          //           : const SizedBox(),
          //     ),
          //     Obx(
          //       () => !controller.isBlocked.value &&
          //               !controller.isBlockedByOppositeUser.value
          //           ? controller.initializeData.value
          //               ? Shimmer.fromColors(
          //                   baseColor: Colors.grey[300]!,
          //                   highlightColor: Colors.grey[100]!,
          //                   child: Container(
          //                     width: width * 0.1,
          //                     height: height * 0.05,
          //                     margin: const EdgeInsets.symmetric(horizontal: 8),
          //                     decoration: BoxDecoration(
          //                         color: Colors.white,
          //                         borderRadius:
          //                             BorderRadius.circular(width * 0.025)),
          //                   ),
          //                 )
          //               : ZegoSendCallInvitationButton(
          //                   isVideoCall: true,
          //                   clickableBackgroundColor: Colors.white,
          //                   timeoutSeconds: 30,
          //                   buttonSize: Size(
          //                     width * 0.1,
          //                     height * 0.05,
          //                   ),
          //                   invitees: [
          //                     ZegoUIKitUser(
          //                       id: controller.oppositeUser.value!.uid,
          //                       name: controller.oppositeUser.value!.name,
          //                     ),
          //                   ],
          //                   iconSize: Size(width * 0.08, width * 0.08),
          //                   icon: ButtonIcon(
          //                     icon: SvgPicture.asset(
          //                         'assets/svg/icons/Video_Icon.svg'),
          //                   ),
          //                 )
          //           : const SizedBox(),
          //     ),
          //   ],
          //   PopupMenuButton<String>(
          //     icon: Icon(Icons.more_vert_outlined, size: width * 0.06),
          //     onSelected: (String result) {
          //       if (result == 'Block' || result == 'Unblock') {
          //         controller.blockUser(controller.oppositeUser.value!.uid,
          //             !controller.isBlocked.value);
          //       }
          //     },
          //     itemBuilder: (BuildContext context) {
          //       return <PopupMenuEntry<String>>[
          //         PopupMenuItem<String>(
          //           value: controller.isBlocked.value ? 'Unblock' : 'Block',
          //           child: Row(
          //             children: [
          //               Icon(
          //                 controller.isBlocked.value ? Icons.undo : Icons.block,
          //                 size: width * 0.05,
          //               ),
          //               SizedBox(width: width * 0.01),
          //               Obx(
          //                 () => MySubHeadingText(
          //                   text:
          //                       controller.isBlocked.value ? 'Unblock' : 'Block',
          //                   color: Colors.black,
          //                   fontWeight: FontWeight.w600,
          //                   fontSize: width * 0.03,
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ),
          //         PopupMenuItem<String>(
          //           value: 'Report',
          //           child: Row(
          //             children: [
          //               Icon(
          //                 Icons.flag_outlined,
          //                 size: width * 0.05,
          //               ),
          //               SizedBox(width: width * 0.01),
          //               MySubHeadingText(
          //                 text: 'Report',
          //                 color: Colors.black,
          //                 fontWeight: FontWeight.w600,
          //                 fontSize: width * 0.03,
          //               ),
          //             ],
          //           ),
          //         ),
          //       ];
          //     },
          //   ),
          //   SizedBox(width: width * 0.03),
          // ],
        ),
        body: Column(
          children: [
            // TextFormField(
            //   controller: addController,
            // ),
            // ElevatedButton(onPressed: ()async{
            //       // Navigator.push(
            //       //   context,
            //       //   MaterialPageRoute(
            //       //     builder: (context) => CallAcceptDeclinePage(
            //       //       user: controller.oppositeUser.value!,
            //       //       callStatus: DuringCallStatus.accepted,
            //       //       roomId: addController.text,
            //       //       callType: CallType.video,
            //       //
            //       //       // Optional, if you want to handle it
            //       //     ),
            //       //   ),
            //       // );
            //   // Fetch the opposite user
            //   await controller.getOppUser();
            //
            //   // Check if oppositeUser is non-null before proceeding
            //   if (controller.oppositeUser.value != null) {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(
            //         builder: (context) => CallAcceptDeclinePage(
            //           user: controller.oppositeUser.value!,
            //           callType: CallType.video,
            //                 callStatus: DuringCallStatus.accepted,
            //               roomId: addController.text,
            //             ),
            //       ),
            //     );
            //   } else {
            //     // Handle the case where the user could not be fetched
            //     print('Opposite user is null. Cannot initiate video call.');
            //   }
            //
            // }, child: MySubHeadingText(text: 'Add',)),
            Expanded(
              child: Obx(
                () {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (_scrollController.hasClients) {
                      _scrollController.animateTo(
                        _scrollController.position.minScrollExtent,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                      );
                    }
                  });
                  ChatRepository().markMessagesAsSeen(
                      controller.chatRoomData.value.chatRoomId?? '');
                  return ListView.separated(
                    controller: _scrollController,
                    padding: EdgeInsets.symmetric(
                        horizontal: width * 0.04, vertical: width * 0.02),
                    reverse: true,
                    itemCount: controller.messages.value.length,
                    separatorBuilder: (context, index) =>
                        SizedBox(height: width * 0.02),
                    itemBuilder: (context, index) {
                      var message = controller.messages[index];
                      bool isSent = message.senderID ==
                          FirebaseAuth.instance.currentUser?.uid;
                      var messageTime = DateFormat('hh:mm a')
                          .format(DateTime.parse(message.createdAt));
                      IconData statusIcon;
                      Color iconColor;
                      // Check if the message has been seen by the other user
                      if (isSent) {
                        if (message.isSeenBy.keys.any((id) =>
                            id != FirebaseAuth.instance.currentUser?.uid &&
                            message.isSeenBy[id] == true)) {
                          statusIcon = Icons.check;
                          iconColor = Colors.blue; // Seen by other user
                        } else {
                          statusIcon = Icons.check_circle;
                          iconColor = Colors.grey; // Delivered but not seen
                        }
                      } else {
                        statusIcon = Icons.check;
                        iconColor = Colors.grey; // Sent but not delivered
                      }
      
                      return Row(
                        mainAxisAlignment: isSent
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                        children: [
                          Container(
                            constraints: BoxConstraints(maxWidth: width * 0.75),
                            padding: EdgeInsets.symmetric(
                                // horizontal: message.message.isEmpty &&
                                //         message.attachmentUrl != null &&
                                //         message.attachmentUrl!.isNotEmpty
                                horizontal:
                                    message.messageType == MessageType.image
                                        ? 0
                                        : width * 0.03,
                                // vertical: message.message.isEmpty &&
                                //         message.attachmentUrl!.isNotEmpty
                                vertical: message.messageType == MessageType.image
                                    ? 0
                                    : width * 0.02),
                            decoration: BoxDecoration(
                              // color: message.message.isEmpty &&
                              //         message.attachmentUrl!.isNotEmpty
                              color: message.messageType == MessageType.image
                                  ? Colors.transparent
                                  : isSent
                                      ? AppColor.appColorPink
                                      : AppColor.appColorPurpleLight,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(width * 0.025),
                                topRight: Radius.circular(width * 0.025),
                                bottomLeft: isSent
                                    ? Radius.circular(width * 0.025)
                                    : Radius.zero,
                                bottomRight: isSent
                                    ? Radius.zero
                                    : Radius.circular(width * 0.025),
                              ),
                              boxShadow: [
                                if (message.message.isNotEmpty)
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 6,
                                    offset: const Offset(0, 3),
                                  ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                // Display the message text if available
                                if (message.message.isNotEmpty &&
                                    message.messageType == MessageType.text)
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Flexible(
                                        child: MySubHeadingText(
                                          text: message.message,
                                          color: isSent
                                              ? Colors.white
                                              : Colors.black,
                                          fontSize: width * 0.045,
                                          fontWeight: FontWeight.w500,
                                          textAlign: TextAlign.start,
                                        ),
                                      ),
                                      // VolumeText(
                                      //   text: "This is",
                                      //   holeText: "a reusable widget for text-to-speech.",
                                      //   textSize: 18.0,
                                      //   color: Colors.black,
                                      //   iconColor: Colors.red,
                                      // ),
      // VolumeText(text: "text", holeText: "holeText"),
      
                                      VolumeText(
                                        iconColor: isSent
                                            ? Colors.white
                                            : AppColor.appColorPurple,
                                        text: '',
                                        holeText: message.message,
                                        textSize: 18.0,
                                      ),
                                      // InkWell(
                                      //   onTap: () {
                                      //
                                      //   },
                                      //   child: Icon(
                                      //     Icons.volume_down_outlined,
                                      //     size: width * 0.06,
                                      //     color: isSent
                                      //         ? Colors.white
                                      //         : Colors.black,
                                      //   ),
                                      // )
                                    ],
                                  ),
      
                                if (message.attachmentUrl != null &&
                                    message.attachmentUrl!.isNotEmpty &&
                                    _isImageFile(message.attachmentUrl!) &&
                                    message.messageType == MessageType.image)
                                  GestureDetector(
                                    onTap: () {
                                      _openFile(message
                                          .attachmentUrl!); // Open with OpenFilex
                                    },
                                    child: ClipRRect(
                                      borderRadius:
                                          BorderRadius.circular(width * 0.02),
                                      child: CachedNetworkImage(
                                        imageUrl: message.attachmentUrl!,
                                        fit: BoxFit.contain,
                                        height: height * 0.22,
                                        width: width * 0.36,
                                        placeholder: (context, url) =>
                                            Shimmer.fromColors(
                                          baseColor: Colors.grey[300]!,
                                          highlightColor: Colors.grey[100]!,
                                          child: Container(
                                            color: Colors.white,
                                            height: height * 0.22,
                                            width: width * 0.36,
                                          ),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            const Icon(Icons.error),
                                      ),
                                    ),
                                  ),
      
                                if (message.audioUrl != null &&
                                    message.audioUrl!.isNotEmpty &&
                                    message.messageType == MessageType.audio)
                                  Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Icon(Icons.audiotrack,
                                              color: isSent
                                                  ? Colors.white
                                                  : Colors.black,
                                              size: width * 0.05),
                                          SizedBox(width: width * 0.02),
                                          MySubHeadingText(
                                            text: 'Audio Message',
                                            color: isSent
                                                ? Colors.white
                                                : Colors.black,
                                            fontSize: width * 0.03,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          Expanded(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                MySubHeadingText(
                                                    text: message.audioDuration ??
                                                        '00:00',
                                                    color: isSent
                                                        ? Colors.white
                                                        : Colors.black,
                                                    fontSize: width * 0.03,
                                                    fontWeight: FontWeight.w700),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      Obx(() => Row(
                                            children: [
                                              IconButton(
                                                  onPressed: () {
                                                    controller.playAudioFromUrl(
                                                        message.audioUrl!,
                                                        message.audioDuration!);
                                                  },
                                                  icon: message.audioUrl ==
                                                          controller
                                                              .playingUrl.value
                                                      ? Icon(
                                                          Icons.pause,
                                                          color: isSent
                                                              ? Colors.white
                                                              : Colors.black,
                                                          size: width * 0.08,
                                                        )
                                                      : Icon(
                                                          Icons
                                                              .play_arrow_outlined,
                                                          color: isSent
                                                              ? Colors.white
                                                              : Colors.black,
                                                          size: width * 0.08,
                                                        )),
                                              SizedBox(
                                                width: width * 0.02,
                                              ),
                                              MySubHeadingText(
                                                  text: message.audioUrl ==
                                                          controller
                                                              .playingUrl.value
                                                      ? controller.formatDuration(
                                                          controller
                                                              .progressDuration
                                                              .value)
                                                      : "00:00",
                                                  color: isSent
                                                      ? Colors.white
                                                      : Colors.black,
                                                  fontSize: width * 0.03,
                                                  fontWeight: FontWeight.w700),
                                            ],
                                          ))
                                    ],
                                  ),
      
                                if (message.messageType == MessageType.image &&
                                    message.message.isEmpty &&
                                    (message.attachmentUrl == null ||
                                        message.attachmentUrl!.isEmpty))
                                  ClipRRect(
                                    borderRadius:
                                        BorderRadius.circular(width * 0.02),
                                    child: Shimmer.fromColors(
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: Container(
                                        color: Colors.white,
                                        height: height * 0.25,
                                        width: width * 0.36,
                                      ),
                                    ),
                                  ),
      
                                if (message.messageType == MessageType.audio &&
                                    message.message.isEmpty &&
                                    (message.audioUrl == null ||
                                        message.audioUrl!.isEmpty))
                                  Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Icon(Icons.audiotrack,
                                              color: Colors.white,
                                              size: width * 0.05),
                                          SizedBox(width: width * 0.02),
                                          MySubHeadingText(
                                            text: 'Audio Message',
                                            color: Colors.white,
                                            fontSize: width * 0.03,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          Expanded(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                MySubHeadingText(
                                                    text: '00:00',
                                                    color: Colors.white,
                                                    fontSize: width * 0.03,
                                                    fontWeight: FontWeight.w700),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: width * 0.025,
                                                vertical: height * 0.015),
                                            child: SizedBox(
                                              width: width * 0.07,
                                              height: width * 0.07,
                                              child:
                                                  const CircularProgressIndicator(
                                                color: Colors.white,
                                                strokeWidth: 3,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width * 0.02,
                                          ),
                                          MySubHeadingText(
                                              text: "00:00",
                                              color: Colors.white,
                                              fontSize: width * 0.03,
                                              fontWeight: FontWeight.w700),
                                        ],
                                      )
                                    ],
                                  ),
      
                                if (message.messageType != MessageType.audio)
                                  SizedBox(height: width * 0.01),
      
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      messageTime,
                                      style: TextStyle(
                                        color: message.messageType ==
                                                MessageType.image
                                            ? Colors.black
                                            : isSent
                                                ? Colors.white70
                                                : Colors.black54,
                                        fontSize: width * 0.03,
                                      ),
                                    ),
                                    SizedBox(width: width * 0.01),
                                    isSent
                                        ? SvgPicture.asset(
                                            'assets/svg/icons/doubleCheckIcon.svg',
                                            color: iconColor,
                                            width: width * 0.045,
                                          )
                                        : const SizedBox(),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
      
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Obx(
                  () => controller.isRecording.value
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            MySubHeadingText(
                              text: 'Swipe Up ↑ Or Click Here To Cancel',
                              color: Colors.black,
                              fontSize: width * 0.03,
                              fontWeight: FontWeight.w500,
                            ),
                            Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: width * 0.06,
                                    vertical: height * 0.02),
                                padding: EdgeInsets.all(width * 0.02),
                                decoration: BoxDecoration(
                                  color: Colors.redAccent,
                                  borderRadius:
                                      BorderRadius.circular(width * 0.1),
                                ),
                                child: IconButton(
                                    onPressed: () {
                                      controller.cancelRecording();
                                    },
                                    icon: Icon(
                                      Icons.delete_outline,
                                      color: Colors.white,
                                      size: width * 0.08,
                                    ))),
                          ],
                        )
                      : const SizedBox(),
                ),
                Obx(
                  () => !controller.isBlocked.value &&
                          !controller.isBlockedByOppositeUser.value
                      ? Container(
                          color: AppColor.chatScreenBlue,
                          height: height * 0.1,
                          child: Padding(
                            padding:
                                EdgeInsets.symmetric(horizontal: width * 0.02),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.circular(width * 0.1),
                                    ),
                                    child: TextField(
                                      controller: controller.textController.value,
                                      onChanged: (value) {
                                        controller.messageText.value = value;
                                      },
                                      decoration: InputDecoration(
                                        suffixIcon: Obx(() {
                                          return Row(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              controller.messageText.value.isEmpty
                                                  ? IconButton(
                                                      onPressed: () {
                                                        _showAttachmentOptions(
                                                            context,
                                                            width,
                                                            controller
                                                                .chatRoomData
                                                                .value
                                                                .chatRoomId!);
                                                      },
                                                      icon: SvgPicture.asset(
                                                          'assets/svg/icons/chatDetailScreen/clipIcon.svg'),
                                                    )
                                                  : const SizedBox(),
                                              IconButton(
                                                  onPressed: () async {
                                                    if (!controller
                                                        .isListening.value) {
                                                      await controller
                                                          .startListening();
                                                      print('Started Listening');
                                                    } else {
                                                      controller.stopListening();
                                                    }
                                                  },
                                                  icon: Icon(
                                                    Icons.mic_none,
                                                    color: controller
                                                            .isListening.value
                                                        ? Colors.green
                                                        : AppColor.appColorPurple,
                                                  ))
      
                                              // SizedBox(
                                              //   width: width * 0.035,
                                              // ),
      
                                              // IconButton(
                                              //   onPressed: () {
                                              //     if (controller.textController.value.text
                                              //         .isNotEmpty) {
                                              //       controller.sendMessage(controller
                                              //           .textController.value.text);
                                              //       controller.textController.value
                                              //           .clear();
                                              //       _scrollController.animateTo(
                                              //         _scrollController
                                              //             .position.minScrollExtent,
                                              //         duration: const Duration(
                                              //             milliseconds: 300),
                                              //         curve: Curves.easeOut,
                                              //       );
                                              //     }
                                              //   },
                                              //   icon: SvgPicture.asset(
                                              //       'assets/svg/icons/chatDetailScreen/Send.svg'),
                                              // ),
                                            ],
                                          );
                                        }),
                                        fillColor: Colors.white,
                                        hintText: 'Start typing...',
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide.none,
                                        ),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 16.0, vertical: 14.0),
                                        hintStyle:
                                            TextStyle(fontSize: width * 0.04),
                                      ),
                                      style: TextStyle(fontSize: width * 0.04),
                                    ),
                                  ),
                                ),
                                Obx(() => AnimatedContainer(
                                      duration: const Duration(milliseconds: 500),
                                      width: controller.isRecording.value
                                          ? width * 0.2
                                          : 0,
                                      height: controller.isRecording.value
                                          ? height * 0.1
                                          : 0,
                                      child: Lottie.asset(
                                        'assets/lottieFiles/soundAnimation1.json',
                                        height: height * 0.5,
                                      ),
                                    )),
                                Obx(() => AnimatedContainer(
                                      // color: Colors.green,
                                      duration: const Duration(milliseconds: 500),
                                      width: controller.isRecording.value
                                          ? width * 0.18
                                          : 0,
                                      // Pulsing effect
                                      height: controller.isRecording.value
                                          ? height * 0.1
                                          : 0,
      
                                      child: Center(
                                        child: MySubHeadingText(
                                          text:
                                              controller.recordingDuration.value,
                                          color: Colors.black,
                                          fontSize: width * 0.04,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    )),
                                Obx(() {
                                  return controller.messageText.value.isNotEmpty
                                      ? Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: height * 0.01,
                                              horizontal: width * 0.03),
                                          child: Obx(() {
                                            return GestureDetector(
                                              onTap: () {
                                                if (controller.textController
                                                    .value.text.isNotEmpty) {
                                                  controller.sendMessage(
                                                      controller.textController
                                                          .value.text);
                                                  controller.messageText.value =
                                                      '';
                                                  print(controller
                                                      .messageText.value);
                                                  controller.textController.value
                                                      .clear();
                                                  _scrollController.animateTo(
                                                    _scrollController
                                                        .position.minScrollExtent,
                                                    duration: const Duration(
                                                        milliseconds: 300),
                                                    curve: Curves.easeOut,
                                                  );
                                                  controller.stopListening();
                                                }
                                              },
                                              child: Container(
                                                width: width * 0.13,
                                                height: height * 0.1,
                                                decoration: const BoxDecoration(
                                                  color: AppColor.appColorPurple,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(
                                                      width * 0.035),
                                                  child: SvgPicture.asset(
                                                    'assets/svg/icons/chatDetailScreen/sendicon_white.svg',
                                                  ),
                                                ),
                                              ),
                                            );
                                          }),
                                        )
                                      : Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: height * 0.01,
                                              horizontal: width * 0.03),
                                          child: Obx(() {
                                            return GestureDetector(
                                              onTapDown: (_) async {
                                                // controller.isRecording.value = true;
                                                await controller.startRecording();
                                                print('tttttttt');
                                              },
                                              onTapUp: (_) async {
                                                // Stop recording and send the audio when button is released
                                                print('ttttyyyyyyyyyyy');
      
                                                print(controller
                                                    .durationToSeconds(controller
                                                        .audioDuration.value));
      
                                                if (!controller
                                                    .isCancelled.value) {
                                                  print(
                                                      '{{{{{{{{{{{{{{{{{{{{{{{{{{{{{object}}}}}}}}}}}}}}}}}}}}}}}}}}}}}');
                                                  await controller
                                                      .stopAndSendAudio(controller
                                                          .chatRoomData
                                                          .value
                                                          .chatRoomId!);
                                                }
      
                                                // controller.isRecording.value = false;
                                              },
                                              onPanUpdate: (details) {
                                                // Detect swipe up gesture to cancel the recording
      
                                                if (details.delta.dy < -10) {
                                                  controller.cancelRecording();
                                                  print(
                                                      'Swipe up detected, cancelling recording');
                                                  print(
                                                      '+++++++++++++++++++++++++++++++++++++++++++++++++');
                                                }
                                              },
                                              onPanEnd: (_) {
                                                if (controller
                                                    .isCancelled.value) {
                                                  // Handle cancel action if swipe up is confirmed
                                                  print(
                                                      'Recording cancelled due to swipe up');
                                                }
                                              },
                                              // onLongPressUp: () {
                                              //   controller.cancelRecording();
                                              // },
                                              child: AnimatedContainer(
                                                duration: const Duration(
                                                    milliseconds: 500),
                                                width:
                                                    controller.isRecording.value
                                                        ? width * 0.16
                                                        : width * 0.13,
                                                height:
                                                    controller.isRecording.value
                                                        ? height * 0.1
                                                        : height * 0.1,
                                                decoration: BoxDecoration(
                                                  color: AppColor.appColorPurple,
                                                  shape: BoxShape.circle,
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: controller
                                                              .isRecording.value
                                                          ? Colors.green
                                                          : Colors.grey,
                                                      blurRadius: controller
                                                              .isRecording.value
                                                          ? width * 0.01
                                                          : 0,
                                                      spreadRadius: controller
                                                              .isRecording.value
                                                          ? width * 0.012
                                                          : 0,
                                                    ),
                                                  ],
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(
                                                      width * 0.04),
                                                  child: SvgPicture.asset(
                                                    'assets/svg/icons/chatDetailScreen/Voice.svg',
                                                    color: controller
                                                            .isRecording.value
                                                        ? Colors.green
                                                        : Colors.white,
                                                    width: width * 0.08,
                                                    height: width * 0.08,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }),
                                        );
                                })
                              ],
                            ),
                          ),
                        )
                      : controller.isBlocked.value
                          ? Container(
                              color: AppColor.chatScreenBlue,
                              height: height * 0.1,
                              width: width,
                              child: Center(
                                child: InkWell(
                                  onTap: () {
                                    controller.blockUser(
                                        controller.oppositeUser.value!.uid,
                                        !controller.isBlocked.value);
                                  },
                                  child: const MySubHeadingText(
                                    text: '(Click here to Unblock User)',
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            )
                          : Container(
                              color: AppColor.chatScreenBlue,
                              height: height * 0.1,
                              width: width,
                              child: const Center(
                                child: MySubHeadingText(
                                  text: '(You are Blocked)',
                                  color: Colors.red,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAttachmentOptions(
      BuildContext context, double width, String chatRoomId)
  {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildAttachmentOption(context, Icons.camera_alt, 'Camera',
                  AppColor.chatScreenBlue, chatRoomId),
              // _buildAttachmentOption(context, Icons.insert_drive_file, 'Document', Colors.red, chatRoomId),
              _buildAttachmentOption(
                  context, Icons.photo, 'Gallery', Colors.blue, chatRoomId),


              IconButton(
                icon: const Icon(
                  Icons.gif_box_outlined,
                  color: Colors.orange,
                  size: 30,
                ),
                onPressed: () {
                  showGiftSelectionBottomSheet(context, chatRoomId);
                }
              )
              // _buildAttachmentOption(context, Icons.audiotrack, 'Audio', Colors.orange, chatRoomId),
            ],
          ),
        );
      },
    );
  }

  Future<void> _handleImageSelectionFromCamera(String chatRoomId) async {
    final XFile? image =
        await _imagePicker.pickImage(source: ImageSource.camera);
    if (image != null) {
      File file = File(image.path);
      // _buildImagePreview(file,Get.context!);

      // await _uploadImageFile(chatRoomId, file);
      Get.to(() => FullScreenImageViewLocalImage(
            file: file,
            chatRoomId: chatRoomId,
          ));
    }
  }

  Future<void> _handleImageSelectionFromGallery(String chatRoomId) async {
    final XFile? image =
        await _imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      File file = File(image.path);
      // await _uploadImageFile(chatRoomId, file);
      // _buildImagePreview(file,Get.context!);
      Get.to(() => FullScreenImageViewLocalImage(
            file: file,
            chatRoomId: chatRoomId,
          ));
    }
  }

  Widget _buildAttachmentOption(BuildContext context, IconData icon,
      String label, Color color, String chatRoomId) {
    return GestureDetector(
      onTap: () {
        print('7777777777');
        if (label == 'Camera') {
          _handleImageSelectionFromCamera(chatRoomId);
          // _handleAudioMessage(chatRoomId);
        } else {
          _handleImageSelectionFromGallery(chatRoomId);
          // _handleFileSelection(chatRoomId);
        }
        Navigator.pop(context);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: color,
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  bool _isImageFile(String url) {
    // First, remove any query parameters by splitting the URL at the first "?"
    final uri = Uri.parse(url); // Parse the URL
    final path = uri.path; // Get the path, which contains the file name

    print(path);
    return path.endsWith('.png') ||
        path.endsWith('.jpg') ||
        path.endsWith('.jpeg') ||
        path.endsWith('.gif');
  }

  Future<void> _openFile(String url) async {
    try {
      // Get the local directory to store the file
      final dir = await getApplicationDocumentsDirectory();

      // Extract the file name from the URL (strip query parameters if any)
      final fileName = url.split('/').last.split('?').first;
      final file = File('${dir.path}/$fileName');

      // Check if the file already exists locally
      if (file.existsSync()) {
        print('File exists locally, opening it...');
        await OpenFilex.open(file.path); // Open the local file
      } else {
        // If the file doesn't exist, download it
        print('Downloading file...');
        final response = await HttpClient().getUrl(Uri.parse(url));
        final downloadData = await response.close();
        final bytes = await consolidateHttpClientResponseBytes(downloadData);
        await file.writeAsBytes(bytes); // Save the file locally

        print('File downloaded, opening it...');
        await OpenFilex.open(file.path); // Open the downloaded file
      }
    } catch (e) {
      print('Error opening file: $e');
    }
  }


  void showGiftSelectionBottomSheet( BuildContext context, String chatRoomId) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Select a Gift",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              // Use Obx to make the UI reactive
              Obx(() {
                if (controller.giftsList.isEmpty) {
                  return Center(child: Text("No gifts available"));
                } else {
                  return GridView.builder(
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, // 3 items in each row
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: controller.giftsList.length,
                    itemBuilder: (context, index) {
                      final gift = controller.giftsList[index];
                      return GestureDetector(
                        onTap: () {
                          // Handle gift selection here, e.g., sending gift in chat

                          controller.sendGift(chatRoomId, gift.imageUrl);
                          // print("Selected gift: ${gift.id}");
                        },

                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey),
                          ),
                          child: gift.active
                              ? Image.network(
                            gift.imageUrl,
                            fit: BoxFit.cover,
                          )
                              : Center(child: Text("Inactive")),
                        ),
                      );
                    },
                  );
                }
              }),
            ],
          ),
        );
      },
    );
  }

}

class FullScreenImageViewLocalImage
    extends GetView<ChateDetailScreenController> {
  final File file;
  String chatRoomId;

  FullScreenImageViewLocalImage({required this.file, required this.chatRoomId});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: AppBar(
          title: MySubHeadingText(
            text: 'Image Preview',
            fontSize: width * 0.05,
            color: Colors.black,
          ),
          centerTitle: true,
          leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(Icons.close)),
        ),
        body: Container(
          // color: Colors.red,
          margin: EdgeInsets.symmetric(
              vertical: height * 0.02, horizontal: width * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(width * 0.05),
                child: Image.file(
                  file,
                  height: height * 0.7,
                  width: width,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.error);
                  },
                ),
              ),
              Obx(() {
                if (controller.isUploading.value) {
                  return const CircularProgressIndicator();
                } else {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: height * 0.02, horizontal: width * 0.02),
                    child: CustomButton(
                      onPressed: () {
                        controller.uploadImageFile(chatRoomId, file);
                      },
                      text: "Send",
                      horizontalPadding: height * 0.08,
                    ),
                  );
                }
              }),
            ],
          ),
        ));
  }
}

// : Padding(
//     padding: EdgeInsets.symmetric(
//       vertical: height * 0.01,
//       horizontal: width * 0.03,
//     ),
//     child: Obx(() {
//       return GestureDetector(
//         onTapDown: (_) async {
//           if (!controller
//               .isListening.value) {
//             await controller
//                 .startListening();
//             print('Started Listening');
//           }
//         },
//         onTapUp: (_) async {
//           if (controller
//               .isListening.value) {
//             await controller
//                 .stopListening();
//             print('Stopped Listening');
//           }
//         },
//         child: AnimatedContainer(
//           duration: const Duration(
//               milliseconds: 500),
//           width:
//               controller.isListening.value
//                   ? width * 0.16
//                   : width * 0.13,
//           height:
//               controller.isListening.value
//                   ? height * 0.1
//                   : height * 0.1,
//           decoration: BoxDecoration(
//             color: AppColor.appColorPurple,
//             shape: BoxShape.circle,
//             boxShadow: [
//               BoxShadow(
//                 color: controller
//                         .isListening.value
//                     ? Colors.green
//                     : Colors.grey,
//                 blurRadius: controller
//                         .isListening.value
//                     ? width * 0.01
//                     : 0,
//                 spreadRadius: controller
//                         .isListening.value
//                     ? width * 0.012
//                     : 0,
//               ),
//             ],
//           ),
//           child: Padding(
//             padding: EdgeInsets.all(
//                 width * 0.04),
//             child: SvgPicture.asset(
//               'assets/svg/icons/chatDetailScreen/Voice.svg',
//               color: controller
//                       .isListening.value
//                   ? Colors.green
//                   : Colors.white,
//               width: width * 0.08,
//               height: width * 0.08,
//             ),
//           ),
//         ),
//       );
//     }),
//   );
// Padding(
//   padding: EdgeInsets.symmetric(
//       vertical: height * 0.01, horizontal: width * 0.03),
//   child: Container(
//     decoration: const BoxDecoration(
//       color: AppColor.appColorPurple,
//       shape: BoxShape.circle,
//     ),
//     child: GestureDetector(
//       onTapDown: (_) async {
//         // Start recording when button is pressed
//         // await controller.startRecording();
//         print('tttttttt');
//       },
//       onTapUp: (_) async {
//         // Stop recording and send the audio when button is released
//         // await controller.stopAndSendAudio(controller.chatRoomData.value.chatRoomId!);
//         print('ttttyyyyyyyyyyy');
//       },
//       child: Padding(
//         padding:  EdgeInsets.all(15.0),
//         child: SvgPicture.asset('assets/svg/icons/chatDetailScreen/Voice.svg'),
//       ),
//     ),
//   ),
// ),

// Padding(
//   padding: EdgeInsets.symmetric(
//       vertical: height * 0.01, horizontal: width * 0.03),
//   child: Container(
//     decoration: const BoxDecoration(
//       color: AppColor.appColorPurple,
//       shape: BoxShape.circle,
//     ),
//     child: IconButton(
//       icon: SvgPicture.asset(
//           'assets/svg/icons/chatDetailScreen/Voice.svg'),
//       onPressed: () {
//         // Handle voice input
//       },
//     ),
//   ),
// ),
// appBar: AppBar(
//   leading: IconButton(
//     icon: Icon(Icons.arrow_back_ios_new, size: width * 0.05),
//     onPressed: () => Get.back(),
//   ),
//   title: Obx(
//     () => Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         MySubHeadingText(
//           text: controller.userName.value,
//           color: Colors.black,
//           fontWeight: FontWeight.w700,
//         ),
//         MySubHeadingText(
//           text: "Today",
//           color: Colors.grey,
//           fontWeight: FontWeight.w500,
//           fontSize: width * 0.03,
//         ),
//       ],
//     ),
//   ),
//   actions: [
//     Container(
//       width: width * 0.1,
//       height: height * 0.05,
//       // height: ,
//       // color: Colors.green,
//       padding: EdgeInsets.zero,
//       child: ZegoSendCallInvitationButton(
//           // buttonSize: ,
//           isVideoCall: false,
//           invitees: [
//             ZegoUIKitUser(
//               id: controller.oppositeUser.value!.uid,
//               name: controller.oppositeUser.value!.name,
//             ),
//           ],
//           // buttonSize: const Size(200, 50),
//           iconSize: Size(width * 0.08, width * 0.08),
//           // clickableBackgroundColor: Colors.white,
//           icon: ButtonIcon(
//             icon: SvgPicture.asset('assets/svg/icons/Call_icon.svg'),
//           )
//           // text: 'Send ${isVideoCall ? 'Video' : 'Audio'} Call Invitation',
//           ),
//     ),
//     Container(
//       // color: Colors.red,
//       width: width * 0.1,
//       height: height * 0.05,
//       child: ZegoSendCallInvitationButton(
//           isVideoCall: true,
//           invitees: [
//             ZegoUIKitUser(
//               id: controller.oppositeUser.value!.uid,
//               name: controller.oppositeUser.value!.name,
//             ),
//           ],
//           // buttonSize: const Size(200, 50),
//           iconSize: Size(width * 0.08, width * 0.08),
//           icon: ButtonIcon(
//             icon: SvgPicture.asset('assets/svg/icons/Video_Icon.svg'),
//           )
//           // text: 'Send ${isVideoCall ? 'Video' : 'Audio'} Call Invitation',
//           ),
//     ),
//     // IconButton(
//     //   icon: SvgPicture.asset('assets/svg/icons/Call_icon.svg'),
//     //   onPressed: () async {
//     //     Get.to(() => CallPage(
//     //           // callID: '2',
//     //           // userID: controller.currentUser!.uid,
//     //           inviteeID: controller.oppositeUser.value!.uid,
//     //           inviteeName: controller.oppositeUser.value!.name,
//     //       isVideoCall: true,
//     //         ));
//     //     // // Fetch the opposite user
//     //     // await controller.getOppUser();
//     //     //
//     //     // // Check if oppositeUser is non-null before proceeding
//     //     // if (controller.oppositeUser.value != null) {
//     //     //   Get.to(
//     //     //     CallAcceptDeclinePage(
//     //     //       user: controller.oppositeUser.value!,
//     //     //       callType: CallType.audio,
//     //     //     ),
//     //     //     // arguments: {
//     //     //     //   'user': controller.oppositeUser.value!,      // Pass the user model
//     //     //     //   'callType': CallType.audio,     // or CallType.audio based on your requirement
//     //     //     //   'callStatus': DuringCallStatus.calling, // Set call status
//     //     //     //   'roomId': 'your-room-id-here',  // If joining an existing room
//     //     //     // },
//     //     //   );
//     //     //   // Navigator.push(
//     //     //   //   context,
//     //     //   //   MaterialPageRoute(
//     //     //   //     builder: (context) => CallAcceptDeclinePage(
//     //     //   //       user: controller.oppositeUser.value!,
//     //     //   //       callType: CallType.audio,
//     //     //   //     ),
//     //     //   //   ),
//     //     //   // );
//     //     // } else {
//     //     //   // Handle the case where the user could not be fetched
//     //     //   print('Opposite user is null. Cannot initiate video call.');
//     //     // }
//     //   },
//     // ),
//
//     // IconButton(
//     //   icon: SvgPicture.asset('assets/svg/icons/Video_Icon.svg'),
//     //   onPressed: () async {
//     //     // Fetch the opposite user
//     //     await controller.getOppUser();
//     //
//     //     // Check if oppositeUser is non-null before proceeding
//     //     if (controller.oppositeUser.value != null) {
//     //       Get.to(
//     //         CallAcceptDeclinePage(
//     //           user: controller.oppositeUser.value!,
//     //           callType: CallType.video,
//     //         ),
//     //         // arguments: {
//     //         //   'user': controller.oppositeUser.value!,      // Pass the user model
//     //         //   'callType': CallType.video,     // or CallType.audio based on your requirement
//     //         //   'callStatus': DuringCallStatus.calling, // Set call status
//     //         //   'roomId': 'your-room-id-here',  // If joining an existing room
//     //         // },
//     //       );
//     //       // Navigator.push(
//     //       //   context,
//     //       //   MaterialPageRoute(
//     //       //     builder: (context) => CallAcceptDeclinePage(
//     //       //       user: controller.oppositeUser.value!,
//     //       //       callType: CallType.video,
//     //       //     ),
//     //       //   ),
//     //       // );
//     //     } else {
//     //       // Handle the case where the user could not be fetched
//     //       print('Opposite user is null. Cannot initiate video call.');
//     //     }
//     //   },
//     // ),
//
//     //           PopupMenuButton<String>(
//     PopupMenuButton<String>(
//       icon: Icon(Icons.more_vert_outlined, size: width * 0.06),
//       onSelected: (String result) {
//         if (result == 'Block' || result == 'Unblock') {
//           // Toggle block status using the current value of `isBlocked`
//           controller.blockUser(controller.oppositeUser.value!.uid,
//               !controller.isBlocked.value);
//         }
//       },
//       itemBuilder: (BuildContext context) {
//         return <PopupMenuEntry<String>>[
//           PopupMenuItem<String>(
//             value: controller.isBlocked.value ? 'Unblock' : 'Block',
//             child: Row(
//               children: [
//                 Icon(
//                   controller.isBlocked.value ? Icons.undo : Icons.block,
//                   size: width * 0.05,
//                 ),
//                 SizedBox(width: width * 0.01),
//                 Obx(
//                   () => MySubHeadingText(
//                     text:
//                         controller.isBlocked.value ? 'Unblock' : 'Block',
//                     color: Colors.black,
//                     fontWeight: FontWeight.w600,
//                     fontSize: width * 0.03,
//                   ),
//                 )
//               ],
//             ),
//           ),
//           PopupMenuItem<String>(
//             value: 'Report',
//             child: Row(
//               children: [
//                 Icon(
//                   Icons.flag_outlined,
//                   size: width * 0.05,
//                 ),
//                 SizedBox(width: width * 0.01),
//                 MySubHeadingText(
//                   text: 'Report',
//                   color: Colors.black,
//                   fontWeight: FontWeight.w600,
//                   fontSize: width * 0.03,
//                 ),
//               ],
//             ),
//           ),
//         ];
//       },
//     ),
//
//     SizedBox(
//       width: width * 0.03,
//     )
//
//     // IconButton(onPressed: (){}, icon: Icon)
//
//     // IconButton(
//     //   icon: Icon(Icons.video_call),
//     //   onPressed: () {
//     //     String currentUserId = FirebaseAuth.instance.currentUser!.uid;
//     //     //String chatRoomId = controller.chatRoomData.value.chatRoomId!;  // Replace with your logic to get chatRoomId
//     //    // String receiverUserId = oppositeParticipant.userId;  // Replace with the ID of the user you're chatting with
//     //     // Get.to(
//     //     //   VideoCallScreen(
//     //     //     currentUserId: currentUserId,  // Current user ID
//     //     //     chatId: chatRoomId,         // Chat or call session ID
//     //     //     receiverUserId: receiverUserId, // Receiver's user ID
//     //     //     isCaller: true,             // Whether this user is the caller
//     //     //   ),
//     //     // );
//     //     // Navigator.push(
//     //     //   context,
//     //     //   MaterialPageRoute(
//     //     //     builder: (context) => VideoCallScreen(
//     //     //       currentUserId: currentUserId,
//     //     //       chatId: chatRoomId,
//     //     //       receiverUserId: receiverUserId,
//     //     //       isCaller: true,
//     //     //
//     //     //       // Optional, if you want to handle it
//     //     //     ),
//     //     //   ),
//     //     // );
//     //   },
//     // ),
//   ],
// ),
// if (message.audioUrl != null && message.audioUrl!.isNotEmpty)
//   Obx(() {
//     bool isThisMessagePlaying = controller.playingMessageId.value == message.messageId && controller.isPlaying.value;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 // Play or pause audio based on the current state
//                 controller.playAudioFromUrl(message.messageId, message.audioUrl!);
//               },
//               child: Icon(
//                 isThisMessagePlaying
//                     ? Icons.pause_circle_filled
//                     : Icons.play_circle_filled,
//                 color: Colors.blue,
//                 size: 36,
//               ),
//             ),
//             SizedBox(width: 8),
//             Expanded(
//               child: Slider(
//                 value: isThisMessagePlaying ? controller.audioProgress.value : 0.0,
//                 min: 0,
//                 max: controller.audioDuration.value.inMilliseconds.toDouble(),
//                 onChanged: (value) {
//                   if (isThisMessagePlaying) {
//                     controller.seekAudio(Duration(milliseconds: value.toInt()));
//                   }
//                 },
//               ),
//             ),
//             Text(
//               "${isThisMessagePlaying ? controller.currentAudioTime.value : '00:00'}",
//               style: TextStyle(color: Colors.black),
//             ),
//           ],
//         ),
//         LinearProgressIndicator(
//           value: isThisMessagePlaying
//               ? (controller.audioDuration.value.inMilliseconds > 0)
//               ? controller.audioProgress.value /
//               controller.audioDuration.value.inMilliseconds
//               : 0.0
//               : 0.0, // Ensure valid value is provided
//           backgroundColor: Colors.grey[300],
//           valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
//         ),
//       ],
//     );
//   }),
// Future<void> _handleAudioMessage(String chatRoomId) async {
//   File audioFile = File('path_to_audio_file'); // Replace with actual audio file path
//   Reference storageRef = FirebaseStorage.instance.ref().child('chat_audio/$chatRoomId/audio_file.mp3');
//
//   try {
//     UploadTask uploadTask = storageRef.putFile(audioFile);
//     TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
//     String audioUrl = await taskSnapshot.ref.getDownloadURL();
//
//     await ChatRepository().sendMessage(
//       chatRoomId: chatRoomId,
//       textMessage: '',
//       audioUrl: audioUrl,
//     );
//
//     print('Audio uploaded and message sent.');
//   } catch (e) {
//     print('Error uploading audio: $e');
//   }
// }
//
//
// Future<void> _handleFileSelection(String chatRoomId) async {
//   FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image);
//   if (result != null) {
//     File file = File(result.files.single.path!);
//     String fileName = result.files.single.name;
//     Reference storageRef = FirebaseStorage.instance.ref().child('chat_attachments/$chatRoomId/$fileName');
//
//     try {
//       UploadTask uploadTask = storageRef.putFile(file);
//       TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
//       String downloadUrl = await taskSnapshot.ref.getDownloadURL();
//
//       await ChatRepository().sendMessage(
//         chatRoomId: chatRoomId,
//         textMessage: '',
//         attachmentUrl: downloadUrl,
//       );
//       print('File uploaded and message sent.');
//     } catch (e) {
//       print('Error uploading file: $e');
//     }
//   }
// }
// void _playAudio(String audioUrl) async {
//   final player = AudioPlayer();
//   await player.play(audioUrl as Source);
// }

// void _buildImagePreview(File file, BuildContext context) {
//   showBottomSheet(
//     context: context,
//     builder: (context) {
//       return Container(
//         padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//         child: Row(
//           children: [
//             Image.file(
//               file,
//               height: 100,
//               width: 100,
//               fit: BoxFit.cover,
//             ),
//             const SizedBox(width: 16),
//             Obx(() {
//               if (controller.isUploading.value) {
//                 return CircularProgressIndicator();
//               } else {
//                 return Row(
//                   children: [
//                     ElevatedButton(
//                       onPressed: () async {
//                         // await _uploadImageFile(
//                         //     controller.chatRoomData.value.chatRoomId!, file);
//                       },
//                       child: const Text("Send"),
//                     ),
//                     const SizedBox(width: 16),
//                     ElevatedButton(
//                       onPressed: () {
//                         Get.back();
//                         // controller.cancelImageSelection(); // Cancel selected image
//                       },
//                       child: const Text("Cancel"),
//                     ),
//                   ],
//                 );
//               }
//             }),
//           ],
//         ),
//       );
//     },
//   );
// }

// bool _isImageFile(String url) {
//   print('url0)))))))))))))))))))))))))))))))))))))))))))))');
//   print(url);
//   return url.endsWith('.png') ||
//       url.endsWith('.jpg') ||
//       url.endsWith('.jpeg') ||
//       url.endsWith('.gif');
// }

// Display an image if the attachment is an image URL

// Display a document link if it's a document
// if (message.attachmentUrl != null &&
//     message.attachmentUrl!.isNotEmpty &&
//     _isImageFile(message.attachmentUrl!))
//   GestureDetector(
//     onTap: () {
//       _openFile(message
//           .attachmentUrl!); // Open with OpenFilex
//     },
//     child: ClipRRect(
//       borderRadius:
//           BorderRadius.circular(width * 0.02),
//       child: Image.network(
//         message.attachmentUrl!,
//         fit: BoxFit.contain,
//       ),
//     ),
//     // child: Row(
//     //   children: [
//     //     Icon(Icons.insert_drive_file,
//     //         color: Colors.blue, size: 24),
//     //     SizedBox(width: 8),
//     //     Text('Open Document',
//     //         style: TextStyle(color: Colors.blue)),
//     //   ],
//     // ),
//   ),

// Display audio player if it's an audio file
// class FullScreenImageView extends GetView<ChateDetailScreenController> {
//   final String imageUrl;
//   FullScreenImageView({required this.imageUrl});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Image Preview'),
//       ),
//       body: Center(
//         child: Image.network(imageUrl),
//       ),
//     );
//   }
// }

// Message input field
// Container(
//   color: AppColor.chatScreenBlue,
//   height: height * 0.1,
//   child: Padding(
//     padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//     child: Row(
//       children: [
//         // AnimatedSwitcher for smooth transition between TextField and recording view
//         Expanded(
//           child: AnimatedSwitcher(
//             duration: const Duration(milliseconds: 500),
//             transitionBuilder:
//                 (Widget child, Animation<double> animation) {
//               return FadeTransition(opacity: animation, child: child);
//             },
//             child:Obx(()=> controller.isRecording.value
//                 ? Row(
//               key: ValueKey(1),
//               children: [
//                 Icon(Icons.mic,
//                     color: Colors.redAccent,
//                     size: width * 0.08),
//                 SizedBox(width: width * 0.02),
//                 // Timer to show recording time
//                 Obx(() => Text(
//                   controller.recordingDuration.value,
//                   style: TextStyle(
//                       color: Colors.redAccent,
//                       fontSize: width * 0.05,
//                       fontWeight: FontWeight.bold),
//                 )),
//                 SizedBox(width: width * 0.02),
//                 // Sound effect icon
//                 Icon(Icons.volume_up,
//                     color: Colors.redAccent,
//                     size: width * 0.06),
//               ],
//             )
//                 : Container(
//               key: ValueKey(2),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius:
//                 BorderRadius.circular(width * 0.1),
//               ),
//               child: TextField(
//                 controller: _textController,
//                 decoration: InputDecoration(
//                   suffixIcon: SizedBox(
//                     width: width * 0.3,
//                     child: Row(
//                       children: [
//                         IconButton(
//                           onPressed: () {
//                             _showAttachmentOptions(
//                                 context,
//                                 width,
//                                 controller.chatRoomData.value
//                                     .chatRoomId!);
//                           },
//                           icon: SvgPicture.asset(
//                               'assets/svg/icons/chatDetailScreen/clipIcon.svg'),
//                         ),
//                         IconButton(
//                           onPressed: () {
//                             if (_textController
//                                 .text.isNotEmpty) {
//                               controller.sendMessage(
//                                   _textController.text);
//                               _textController.clear();
//                               _scrollController.animateTo(
//                                 _scrollController
//                                     .position.minScrollExtent,
//                                 duration: const Duration(
//                                     milliseconds: 300),
//                                 curve: Curves.easeOut,
//                               );
//                             }
//                           },
//                           icon: SvgPicture.asset(
//                               'assets/svg/icons/chatDetailScreen/Send.svg'),
//                         ),
//                       ],
//                     ),
//                   ),
//                   fillColor: Colors.white,
//                   hintText: 'Start typing...',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(15),
//                     borderSide: BorderSide.none,
//                   ),
//                   contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 16.0, vertical: 14.0),
//                   hintStyle: TextStyle(fontSize: width * 0.04),
//                 ),
//                 style: TextStyle(fontSize: width * 0.04),
//               ),
//             ),)
//           ),
//         ),
//
//
//         // The recording button
//         Padding(
//           padding: EdgeInsets.symmetric(
//               vertical: height * 0.01, horizontal: width * 0.03),
//           child: Obx(() {
//             return GestureDetector(
//               onTapDown: (_) async {
//                 controller.isRecording.value = true;
//                 await controller.startRecording();
//               },
//               onTapUp: (_) async {
//                 controller.isRecording.value = false;
//                 await controller.stopAndSendAudio(
//                     controller.chatRoomData.value.chatRoomId!);
//               },
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 500),
//                 width: controller.isRecording.value ? 80 : 60,
//                 height: controller.isRecording.value ? 80 : 60,
//                 decoration: BoxDecoration(
//                   color: AppColor.appColorPurple,
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                       color: controller.isRecording.value
//                           ? Colors.redAccent
//                           : Colors.grey,
//                       blurRadius:
//                           controller.isRecording.value ? 20 : 5,
//                       spreadRadius:
//                           controller.isRecording.value ? 2 : 0,
//                     ),
//                   ],
//                 ),
//                 child: Padding(
//                   padding: EdgeInsets.all(15.0),
//                   child: SvgPicture.asset(
//                     'assets/svg/icons/chatDetailScreen/Voice.svg',
//                     color: controller.isRecording.value
//                         ? Colors.red
//                         : Colors.white,
//                   ),
//                 ),
//               ),
//             );
//           }),
//         ),
//       ],
//     ),
//   ),
// ),

// class ChateDetailScreenView extends GetView<ChateDetailScreenController> {
//   final TextEditingController _textController = TextEditingController();
//   final ScrollController _scrollController =
//       ScrollController(); // Add ScrollController
//
//   ChateDetailScreenView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios_new, size: width * 0.05),
//           onPressed: () => Get.back(),
//         ),
//         title: Obx(
//           () => Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(controller.userName.value,
//                   style: TextStyle(
//                       fontWeight: FontWeight.bold, fontSize: width * 0.045)),
//               Text('Today', style: TextStyle(fontSize: width * 0.03)),
//             ],
//           ),
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.video_call, size: width * 0.06),
//             onPressed: () => Get.toNamed('/video_call'),
//           ),
//           IconButton(
//             icon: Icon(Icons.call, size: width * 0.06),
//             onPressed: () => Get.toNamed('/audio_call'),
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: Obx(
//               () {
//                 WidgetsBinding.instance.addPostFrameCallback((_) {
//                   if (_scrollController.hasClients) {
//                     _scrollController.animateTo(
//                       _scrollController.position.minScrollExtent,
//                       duration: const Duration(milliseconds: 300),
//                       curve: Curves.easeOut,
//                     );
//                   }
//                 });
//
//                 ChatRepository().markMessagesAsSeen(
//                     controller.chatRoomData.value.chatRoomId!);
//                 return ListView.separated(
//                   controller: _scrollController,
//                   padding: EdgeInsets.symmetric(
//                       horizontal: width * 0.04, vertical: width * 0.02),
//                   reverse: true,
//                   itemCount: controller.messages.value.length,
//                   separatorBuilder: (context, index) =>
//                       SizedBox(height: width * 0.02),
//                   itemBuilder: (context, index) {
//                     var message = controller.messages[index];
//                     bool isSent = message.senderID ==
//                         FirebaseAuth.instance.currentUser?.uid;
//                     var messageTime = DateFormat('hh:mm a')
//                         .format(DateTime.parse(message.createdAt));
//                     IconData statusIcon;
//                     Color iconColor;
//
//                     // Updated logic to check if the message has been seen by the other user
//                     if (isSent) {
//                       if (message.isSeenBy.keys.any((id) =>
//                           id != FirebaseAuth.instance.currentUser?.uid &&
//                           message.isSeenBy[id] == true)) {
//                         // Message seen by at least one other user (not the sender)
//                         statusIcon = Icons.check;
//                         iconColor = Colors.blue; // Seen by other user
//                       } else {
//                         statusIcon = Icons.check_circle;
//                         iconColor = Colors.grey; // Delivered but not seen
//                       }
//                     } else {
//                       statusIcon = Icons.check;
//                       iconColor = Colors.grey; // Sent but not delivered
//                     }
//
//
//                     return Row(
//                       mainAxisAlignment: isSent
//                           ? MainAxisAlignment.end
//                           : MainAxisAlignment.start,
//                       children: [
//                         Container(
//                           constraints: BoxConstraints(maxWidth: width * 0.75),
//                           padding: EdgeInsets.symmetric(
//                             horizontal: width * 0.03,
//                             vertical: width * 0.02,
//                           ),
//                           decoration: BoxDecoration(
//                             color: isSent
//                                 ? AppColor.appColorPink
//                                 : AppColor.appColorPurpleLight,
//                             borderRadius: BorderRadius.only(
//                               topLeft: const Radius.circular(12),
//                               topRight: const Radius.circular(12),
//                               bottomLeft: isSent
//                                   ? const Radius.circular(12)
//                                   : Radius.zero,
//                               bottomRight: isSent
//                                   ? Radius.zero
//                                   : const Radius.circular(12),
//                             ),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.1),
//                                 blurRadius: 6,
//                                 offset: const Offset(0, 3),
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.end,
//                             children: [
//                               MySubHeadingText(
//                                 text: message.message,
//                                 color: isSent ? Colors.white : Colors.black,
//                                 fontSize: width * 0.045,
//                                 fontWeight: FontWeight.w500,
//                                 textAlign: TextAlign.start,
//                               ),
//                               SizedBox(height: width * 0.01),
//                               Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   Text(
//                                     messageTime,
//                                     style: TextStyle(
//                                       color: isSent
//                                           ? Colors.white70
//                                           : Colors.black54,
//                                       fontSize: width * 0.03,
//                                     ),
//                                   ),
//                                   SizedBox(width: width * 0.01),
//                                   isSent
//                                       ? SvgPicture.asset(
//                                           'assets/svg/icons/doubleCheckIcon.svg',
//                                           color: iconColor,
//                                           width: width * 0.045,
//
//                                         )
//                                       : SizedBox(),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//           // Message input field
//           Container(
//             color: AppColor.chatScreenBlue,
//             height: height * 0.1,
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(width * 0.1),
//                       ),
//                       child: TextField(
//                         controller: _textController,
//                         decoration: InputDecoration(
//                           suffixIcon: SizedBox(
//                             width: width * 0.3,
//                             child: Row(
//                               children: [
//                                 IconButton(
//                                   onPressed: () {
//                                     // _showAttachmentOptions(context, width);
//                                     _showAttachmentOptions(context, width,  controller.chatRoomData.value.chatRoomId!);
//                                   },
//                                   icon: SvgPicture.asset(
//                                       'assets/svg/icons/chatDetailScreen/clipIcon.svg'),
//                                 ),
//                                 IconButton(
//                                   onPressed: () {
//                                     if (_textController.text.isNotEmpty) {
//                                       controller
//                                           .sendMessage(_textController.text);
//                                       _textController.clear();
//                                       // Scroll to the bottom after sending a message
//                                       _scrollController.animateTo(
//                                         _scrollController
//                                             .position.minScrollExtent,
//                                         duration:
//                                             const Duration(milliseconds: 300),
//                                         curve: Curves.easeOut,
//                                       );
//                                     }
//                                   },
//                                   icon: SvgPicture.asset(
//                                       'assets/svg/icons/chatDetailScreen/Send.svg'),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           fillColor: Colors.white,
//                           hintText: 'Start typing...',
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(15),
//                             // Match the Container's borderRadius
//                             borderSide: BorderSide
//                                 .none, // No border for InputDecoration
//                           ),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 16.0, vertical: 14.0),
//                           hintStyle: TextStyle(fontSize: width * 0.04),
//                         ),
//                         style: TextStyle(fontSize: width * 0.04),
//                       ),
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.symmetric(
//                         vertical: height * 0.01, horizontal: width * 0.03),
//                     child: Container(
//                       decoration: const BoxDecoration(
//                         color: AppColor.appColorPurple,
//                         shape: BoxShape.circle,
//                       ),
//                       child: IconButton(
//                         icon: SvgPicture.asset(
//                             'assets/svg/icons/chatDetailScreen/Voice.svg'),
//                         onPressed: () {
//                           // Handle voice input
//                         },
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(height: height * 0.02),
//         ],
//       ),
//     );
//   }
//   Future<void> _handleAudioMessage(String chatRoomId) async {
//     // Code to record audio and save it to a file...
//
//     // Once audio recording is done, upload it
//     File audioFile = File('path_to_audio_file'); // Replace with actual audio file path
//
//     Reference storageRef = FirebaseStorage.instance
//         .ref()
//         .child('chat_audio/$chatRoomId/audio_file.mp3');
//
//     try {
//       UploadTask uploadTask = storageRef.putFile(audioFile);
//       TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
//       String audioUrl = await taskSnapshot.ref.getDownloadURL();
//
//       // Send the message with the audio URL
//       await ChatRepository().sendMessage(
//         chatRoomId: chatRoomId,
//         textMessage: '',  // Empty message as it's an audio message
//         audioUrl: audioUrl,  // Audio URL
//       );
//
//       print('Audio uploaded and message sent.');
//     } catch (e) {
//       print('Error uploading audio: $e');
//     }
//   }
//   Future<void> _handleFileSelection(String chatRoomId) async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.any);
//     if (result != null) {
//       File file = File(result.files.single.path!);
//       // Upload the file to Firebase Storage
//       String fileName = result.files.single.name;
//       Reference storageRef = FirebaseStorage.instance
//           .ref()
//           .child('chat_attachments/$chatRoomId/$fileName');
//       try {
//         UploadTask uploadTask = storageRef.putFile(file);
//         TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
//         String downloadUrl = await taskSnapshot.ref.getDownloadURL();
//
//         // Send the message with the file URL as an attachment
//         await ChatRepository().sendMessage(
//           chatRoomId: chatRoomId,
//           textMessage: '',  // Empty text since it's a file message
//           attachmentUrl: downloadUrl,  // File URL
//         );
//
//         print('File uploaded and message sent.');
//       } catch (e) {
//         print('Error uploading file: $e');
//       }
//     }
//   }
//   void _showAttachmentOptions(BuildContext context, double width, String chatRoomId) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         return Container(
//           padding: const EdgeInsets.all(16),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               _buildAttachmentOption(context, Icons.camera_alt, 'Camera', AppColor.chatScreenBlue, chatRoomId),
//               _buildAttachmentOption(context, Icons.insert_drive_file, 'Document', Colors.red, chatRoomId),
//               _buildAttachmentOption(context, Icons.photo, 'Gallery', Colors.blue, chatRoomId),
//               _buildAttachmentOption(context, Icons.audiotrack, 'Audio', Colors.orange, chatRoomId),
//             ],
//           ),
//         );
//       },
//     );
//   }
//   // void _showAttachmentOptions(BuildContext context, double width) {
//   //   showModalBottomSheet(
//   //     context: context,
//   //     shape: const RoundedRectangleBorder(
//   //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//   //     ),
//   //     builder: (context) {
//   //       return Container(
//   //         padding: const EdgeInsets.all(16),
//   //         child: Row(
//   //           mainAxisAlignment: MainAxisAlignment.spaceAround,
//   //           children: [
//   //             _buildAttachmentOption(
//   //                 context, Icons.camera_alt, 'Camera', AppColor.chatScreenBlue),
//   //             _buildAttachmentOption(
//   //                 context, Icons.insert_drive_file, 'Document', Colors.red),
//   //             _buildAttachmentOption(
//   //                 context, Icons.photo, 'Gallery', Colors.blue),
//   //             _buildAttachmentOption(
//   //                 context, Icons.audiotrack, 'Audio', Colors.orange),
//   //           ],
//   //         ),
//   //       );
//   //     },
//   //   );
//   // }
//   Widget _buildAttachmentOption(BuildContext context, IconData icon, String label, Color color, String chatRoomId) {
//     return GestureDetector(
//       onTap: () {
//         if (label == 'Audio') {
//           _handleAudioMessage(chatRoomId); // Handle audio message
//         } else {
//           _handleFileSelection(chatRoomId); // Handle file message
//         }
//         Navigator.pop(context); // Close the modal
//       },
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           CircleAvatar(
//             radius: 30,
//             backgroundColor: color,
//             child: Icon(icon, color: Colors.white, size: 30),
//           ),
//           const SizedBox(height: 8),
//           Text(label, style: const TextStyle(fontSize: 14)),
//         ],
//       ),
//     );
//   }
//   // Widget _buildAttachmentOption(
//   //     BuildContext context, IconData icon, String label, Color color) {
//   //   return Column(
//   //     mainAxisSize: MainAxisSize.min,
//   //     children: [
//   //       CircleAvatar(
//   //         radius: 30,
//   //         backgroundColor: color,
//   //         child: Icon(icon, color: Colors.white, size: 30),
//   //       ),
//   //       const SizedBox(height: 8),
//   //       Text(label, style: const TextStyle(fontSize: 14)),
//   //     ],
//   //   );
//   // }
// }

// class ChateDetailScreenView extends GetView<ChateDetailScreenController> {
//   final TextEditingController _textController = TextEditingController();
//   final RxBool _isEmojiVisible = false.obs; // Make it reactive
//   ChateDetailScreenView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios_new, size: width * 0.05),
//           onPressed: () {
//             Get.back();
//           },
//         ),
//         title: Obx(
//               () => Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               MySubHeadingText(
//                 text: controller.userName.value,
//                 color: Colors.black,
//                 fontWeight: FontWeight.bold,
//                 fontSize: width * 0.045,
//               ),
//               MySubHeadingText(
//                 text: 'Today',
//                 color: Colors.black,
//                 fontWeight: FontWeight.bold,
//                 fontSize: width * 0.03,
//               ),
//             ],
//           ),
//         ),
//         centerTitle: false,
//         actions: [
//           IconButton(
//             icon: Icon(Icons.video_call, size: width * 0.06),
//             onPressed: () {
//               Get.toNamed(Routes.VEDIO_CALL_SCREEN);
//             },
//           ),
//           IconButton(
//             icon: Icon(Icons.call, size: width * 0.06),
//             onPressed: () {
//               Get.toNamed(Routes.AUDIO_CALL_SCREEN);
//             },
//           ),
//           PopupMenuButton<String>(
//             icon:  Icon(Icons.more_vert_outlined, size: width * 0.06),
//             onSelected: (String result) {
//             },
//
//             itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
//               PopupMenuItem<String>(
//                 value: 'Text',
//                 child: Row(
//                   children: [
//                     Icon(
//                       Icons.dark_mode_outlined,
//                       size: width * 0.05,
//                     ),
//                     SizedBox(width: width * 0.01),
//                     MySubHeadingText(
//                       text: 'Theme',
//                       color: Colors.black,
//                       fontWeight: FontWeight.w600,
//                       fontSize: width * 0.03,
//                     ),
//                   ],
//                 ),
//               ),
//               PopupMenuItem<String>(
//                 value: 'Text',
//                 child: Row(
//                   children: [
//                     Icon(
//                       Icons.block,
//                       size: width * 0.05,
//                     ),
//                     SizedBox(width: width * 0.01),
//                     MySubHeadingText(
//                       text: 'Block',
//                       color: Colors.black,
//                       fontWeight: FontWeight.w600,
//                       fontSize: width * 0.03,
//                     ),
//                   ],
//                 ),
//               ),
//               PopupMenuItem<String>(
//                 value: 'Text',
//                 child: Row(
//                   children: [
//                     Icon(
//                       Icons.flag_outlined,
//                       size: width * 0.05,
//                     ),
//                     SizedBox(width: width * 0.01),
//                     MySubHeadingText(
//                       text: 'Report',
//                       color: Colors.black,
//                       fontWeight: FontWeight.w600,
//                       fontSize: width * 0.03,
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Displaying the list of messages
//           Expanded(
//             child: Obx(
//                   () => ListView.builder(
//                 padding: EdgeInsets.all(width * 0.04),
//                 itemCount: controller.messages.length,
//                 itemBuilder: (context, index) {
//                   var message = controller.messages[index];
//                   bool isSent = message["isSent"];
//                   return Align(
//                     alignment: isSent ? Alignment.centerRight : Alignment.centerLeft,
//                     child: Container(
//                       width: width * 0.6,
//                       padding: EdgeInsets.all(width * 0.03),
//                       margin: EdgeInsets.only(bottom: width * 0.03),
//                       decoration: BoxDecoration(
//                         color: isSent ? Colors.pinkAccent.shade100 : Colors.purple.shade100,
//                         borderRadius: BorderRadius.circular(width * 0.04),
//                       ),
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Icon(Icons.mic, size: width * 0.05, color: isSent ? Colors.white : Colors.black54),
//                           SizedBox(width: width * 0.02),
//                           SizedBox(
//                             width: width * 0.3,
//                             child: Text(
//                               message["text"],
//                               style: TextStyle(color: isSent ? Colors.white : Colors.black),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//           // Message input field and buttons
//           Container(
//             color: AppColor.chatScreenBlue,
//             height: height * 0.1,
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(width * 0.1),
//                       ),
//                       child: TextField(
//                         controller: _textController,
//                         decoration: InputDecoration(
//                           // prefixIcon: IconButton(
//                           //   icon: SvgPicture.asset('assets/svg/icons/chatDetailScreen/smileIcon.svg'),
//                           //   onPressed: () {
//                           //     ();
//                           //   },
//                           // ),
//                           suffixIcon: SizedBox(
//                             width: width * 0.3,
//                             child: Row(
//                               children: [
//                                 IconButton(
//                                   onPressed: () {
//                                     _showAttachmentOptions(context, width);
//                                   },
//                                   icon: SvgPicture.asset('assets/svg/icons/chatDetailScreen/clipIcon.svg'),
//                                 ),
//                                 IconButton(
//                                   onPressed: () {
//                                     controller.sendMessage(_textController.text);
//                                     _textController.clear();
//                                   },
//                                   icon: SvgPicture.asset('assets/svg/icons/chatDetailScreen/Send.svg'),
//                                 ),
//                               ],
//                             ),
//                           ),
//
//
//                           fillColor: Colors.white,
//                           hintText: 'Start typing...',
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(15), // Match the Container's borderRadius
//                             borderSide: BorderSide.none, // No border for InputDecoration
//                           ),
//                           contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
//                           hintStyle: TextStyle(fontSize: width * 0.04),
//                         ),
//                         style: TextStyle(fontSize: width * 0.04),
//                         onTap: () {
//                           if (_isEmojiVisible.value) {
//                           }
//                         },
//                       ),
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.symmetric(vertical: height * 0.01, horizontal: width * 0.03),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: AppColor.appColorPurple,
//                         shape: BoxShape.circle,
//                       ),
//                       child: IconButton(
//                         icon: SvgPicture.asset('assets/svg/icons/chatDetailScreen/Voice.svg'),
//                         onPressed: () {
//                           // Handle voice input
//                         },
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(height: height * 0.02), // Padding at the bottom of the screen
//         ],
//       ),
//     );
//   }
//   void _showAttachmentOptions(BuildContext context, double width) {
//     showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         return Container(
//           padding: EdgeInsets.all(16),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               _buildAttachmentOption(context, Icons.camera_alt, 'Camera', AppColor.chatScreenBlue),
//               _buildAttachmentOption(context, Icons.insert_drive_file, 'Document', Colors.red),
//               _buildAttachmentOption(context, Icons.photo, 'Gallery', Colors.blue),
//               _buildAttachmentOption(context, Icons.audiotrack, 'Audio', Colors.orange),
//             ],
//           ),
//         );
//       },
//     );
//   }
//   Widget _buildAttachmentOption(BuildContext context, IconData icon, String label, Color color) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         CircleAvatar(
//           radius: 30,
//           backgroundColor: color,
//           child: Icon(icon, color: Colors.white, size: 30),
//         ),
//         SizedBox(height: 8),
//         Text(label, style: TextStyle(fontSize: 14)),
//       ],
//     );
//   }
// }

// import 'package:ability_amore/app/routes/app_pages.dart';
// import 'package:ability_amore/app/utils/constants/application_colors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import '../controllers/chate_detail_screen_controller.dart';
// class ChateDetailScreenView extends GetView<ChateDetailScreenController> {
//   final TextEditingController _textController = TextEditingController();
//   ChateDetailScreenView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios_new, size: width * 0.05),
//           onPressed: () {
//             Get.back();
//           },
//         ),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Margaret',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: width * 0.045,
//               ),
//             ),
//             Text(
//               'Today',
//               style: TextStyle(
//                 fontSize: width * 0.03,
//               ),
//             ),
//           ],
//         ),
//         centerTitle: false,
//         actions: [
//           IconButton(
//             icon: Icon(Icons.video_call, size: width * 0.06),
//             onPressed: () {
//               Get.toNamed(Routes.VEDIO_CALL_SCREEN);
//               // Handle video call
//             },
//           ),
//           IconButton(
//             icon: Icon(Icons.call, size: width * 0.06),
//             onPressed: () {
//               Get.toNamed(Routes.AUDIO_CALL_SCREEN);
//               // Handle voice call
//             },
//           ),
//           IconButton(
//             icon: Icon(Icons.more_vert, size: width * 0.06),
//             onPressed: () {
//               // Handle options
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Displaying the list of messages
//           Expanded(
//             child: Obx(
//                   () => ListView.builder(
//                 padding: EdgeInsets.all(width * 0.04),
//                 itemCount: controller.messages.length,
//                 itemBuilder: (context, index) {
//                   var message = controller.messages[index];
//                   bool isSent = message["isSent"];
//                   return Align(
//                     alignment: isSent ? Alignment.centerRight : Alignment.centerLeft,
//                     child: Container(
//                       width: width * 0.6,
//                       padding: EdgeInsets.all(width * 0.03),
//                       margin: EdgeInsets.only(bottom: width * 0.03),
//                       decoration: BoxDecoration(
//                         color: isSent
//                             ? Colors.pinkAccent.shade100
//                             : Colors.purple.shade100,
//                         borderRadius: BorderRadius.circular(width * 0.04),
//                       ),
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Icon(Icons.mic, size: width * 0.05, color: isSent ? Colors.white : Colors.black54),
//                           SizedBox(width: width * 0.02),
//                           SizedBox(
//                             width: width * 0.3,
//                             child: Text(
//                               message["text"],
//                               style: TextStyle(color: isSent ? Colors.white : Colors.black),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//           // Message input field and buttons
//           Container(
//             color: AppColor.chatScreenBlue,
//             height: height*0.1,
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(width*0.1)
//
//                       ),
//                       child: TextField(
//                         controller: _textController,
//                         decoration: InputDecoration(
//                           prefixIcon:IconButton(icon:  SvgPicture.asset('assets/svg/icons/chatDetailScreen/smileIcon.svg'),onPressed: (){},),
//                       suffixIcon: SizedBox(
//                         width: width*0.3,
//                         child: Row(children: [
//
//                           IconButton(onPressed: (){}, icon: SvgPicture.asset('assets/svg/icons/chatDetailScreen/clipIcon.svg'),),
//                           IconButton(onPressed: (){}, icon: SvgPicture.asset('assets/svg/icons/chatDetailScreen/Send.svg'),)
//                         ],),
//                       ),
//                           fillColor: Colors.white,
//                           hintText: 'Start typing...',
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(15), // Match the Container's borderRadius
//                             borderSide: BorderSide.none, // No border for InputDecoration
//                           ),
//                           contentPadding: EdgeInsets.symmetric(
//                               horizontal: 16.0, vertical: 14.0),
//                           hintStyle: TextStyle(fontSize: width * 0.04),
//                         ),
//
//                         style: TextStyle(fontSize: width * 0.04),
//                       ),
//                     ),
//                   ),
//                   Padding(
//                     padding:  EdgeInsets.symmetric(vertical: height*0.01,horizontal: width*0.03),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: AppColor.appColorPurple,
//                         shape: BoxShape.circle
//                       ),
//                       child: IconButton(
//                         icon: SvgPicture.asset('assets/svg/icons/chatDetailScreen/Voice.svg'),
//                         onPressed: () {
//                           // Handle voice input
//                         },
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(height: height * 0.02), // Padding at the bottom of the screen
//         ],
//       ),
//
//     );
//   }
// }
