import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/theme/theme_helper.dart';
import 'package:sufalamtech_s_application_2/src/support/chat/widgets/chat_schemer.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_button.dart';
import '../../../../core/app_export.dart';
import '../../../../widgets/custom_image_view.dart';
import '../provider/chat_provider.dart';
import '../widgets/chat_message_widget.dart';

class ChatSrc extends StatefulWidget {
  const ChatSrc({Key? key}) : super(key: key);

  @override
  State<ChatSrc> createState() => _ChatSrcState();
}

class _ChatSrcState extends State<ChatSrc> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<ChatProvider>(context, listen: false).loadMessages();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorFFF5F5F5,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(child: _buildChatMessages()),
          _buildMessageInput(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: appTheme.colorFFF5F5F5,
      surfaceTintColor: appTheme.transparentCustom,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BackButtonWidget(
          onTap: () => NavigatorService.goBack(),
        ),
      ),
      title: Row(
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgFrame4107,
            height: 44.h,
            width: 44.h,
            radius: BorderRadius.circular(22.h),
          ),
          SizedBox(width: 16.h),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hasan Ali',
                style: TextStyleHelper.instance.heading18,
              ),
              Text(
                'From Trip Mate',
                style: TextStyleHelper.instance.body12Regular,
              ),
            ],
          ),
        ],
      ),
      titleSpacing: 0,
    );
  }

  Widget _buildChatMessages() {
    return Consumer<ChatProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading && provider.messages.isEmpty) {
          return ChatSkeletonListWidget();
        }
        if (!provider.isLoading && provider.messages.isEmpty) {
          return Center(child: Text("Empty"));
        }
        return ListView.separated(
          padding: EdgeInsets.all(16.h),
          itemCount: provider.messages.length,
          separatorBuilder: (context, index) => SizedBox(height: 16.h),
          itemBuilder: (context, index) {
            return ChatMessageWidget(chatMessage: provider.messages[index]);
          },
        );
      },
    );
  }

  Widget _buildMessageInput() {
    return Consumer<ChatProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: EdgeInsets.all(16.h),
          decoration: BoxDecoration(
            color: appTheme.white,
            border: Border(
              top: BorderSide(color: appTheme.colorFFD1D5DB, width: 1.h),
            ),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: provider.attachFile,
                child: CustomImageView(
                  imagePath: ImageConstant.imgPaperclip,
                  height: 24.h,
                  width: 24.h,
                ),
              ),
              SizedBox(width: 16.h),
              Expanded(
                child: TextField(
                  controller: provider.messageCtrl,
                  onSubmitted: (_) => provider.sendMessage(),
                  decoration: InputDecoration(
                    hintText: "type_a_message_lbl".tr(context),
                    hintStyle: TextStyle(
                      fontSize: 16.fSize,
                      color: appTheme.gray400,
                    ),
                    border: InputBorder.none,
                  ),
                  style: TextStyle(
                    fontSize: 16.fSize,
                    color: appTheme.colorFF1F2937,
                  ),
                ),
              ),
              SizedBox(width: 16.h),
              GestureDetector(
                onTap: provider.sendMessage,
                child: CustomImageView(
                  imagePath: ImageConstant.imgSend,
                  height: 24.h,
                  width: 24.h,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
