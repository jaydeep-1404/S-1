import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/documents/providers/doc_download_provider.dart';
import 'package:sufalamtech_s_application_2/src/support/ticket_details/widgets/attatch_document_tile.dart';
import 'package:sufalamtech_s_application_2/src/support/ticket_details/widgets/schemmers.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_button.dart';
import '../../../../core/app_export.dart';
import '../../../../core/services/date_time_helper.dart';
import '../model/ticket_conversatio_model.dart';
import '../model/timeline_item_model.dart';
import '../provider/ticket_detail_provider.dart';
import '../widgets/components.dart';

class TicketDetailSrc extends StatefulWidget {
  const TicketDetailSrc({Key? key}) : super(key: key);

  @override
  State<TicketDetailSrc> createState() => _TicketDetailSrcState();
}

class _TicketDetailSrcState extends State<TicketDetailSrc> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final args = ModalRoute.of(context)!.settings.arguments;
      final ticketId = int.tryParse(args.toString()) ?? 0;

      if (ticketId != 0) {
        final provider = Provider.of<TicketDetailProvider>(context, listen: false);
        provider.fetchData(ticketId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final downloadProvider = Provider.of<DocDownloadProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: appTheme.gray100,
      appBar: _buildAppBar(context),
      body: Consumer<TicketDetailProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    final args = ModalRoute.of(context)!.settings.arguments;
                    final ticketId = int.tryParse(args.toString()) ?? 0;
                    if (ticketId != 0) {
                      provider.fetchData(ticketId);
                    }
                  },
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16.h),
                    child: Column(
                      children: [
                        provider.isLoading ? TicketInfoCardSkeleton() : TicketInfoCard(
                          title: provider.ticketDetail?.subject ?? '',
                          ticketNumber: provider.ticketDetail?.id != null ? "#TK-${provider.ticketDetail?.id}" : '',
                          createdOn: DateTimeHelper.isoToShortMonthDayYear(provider.ticketDetail?.createdAt.toString() ?? "") ?? '',
                          channel: "In-app Support",
                          status: provider.ticketDetail?.status ?? 0,
                        ),
                        SizedBox(height: 16.h),
                        provider.isLoading ? YourQueryCardSkeleton() : YourQueryCard(
                          queryText: provider.ticketDetail?.description_text ?? '',
                          queryTime: provider.ticketDetail?.createdAt ?? '',
                        ),
                        SizedBox(height: 16.h),
                        provider.isLoading ? SupportResponseCardSkeleton() : SupportResponseCard(
                          conversation: provider.conversations,
                        ),
                        SizedBox(height: 16.h),
                        provider.isLoading ? TimelineCardSkeleton() : TimelineCard(
                          timelineItems: [
                            TimelineItemModel(
                              title: 'Ticket Created',
                              time: DateTimeHelper.isoToLongDateTime(provider.ticketDetail?.createdAt),
                              isCompleted: true,
                            ),
                            if (getLastSupportReplyDate(provider.conversations) != null)
                              TimelineItemModel(
                                title: 'Response Sent',
                                time: DateTimeHelper.isoToLongDateTime(getLastSupportReplyDate(provider.conversations).toString()), // format as needed
                                isCompleted: true,
                              ),
                            if (provider.ticketDetail?.status == 2 || provider.ticketDetail?.status == 3)
                              TimelineItemModel(
                              title: 'Update Expected',
                              time: 'Within 24 hours',
                              isCompleted: false,
                            ),
                          ].map((e) => TimelineItemModel(
                            title: e.title ?? '',
                            time: e.time ?? '',
                            isCompleted: e.isCompleted ?? false,
                          )).toList(),
                        ),
                        SizedBox(height: 16.h),
                        _buildDocs(provider, downloadProvider)
                      ],
                    ),
                  ),
                ),
              ),
              if (provider.ticketDetail?.status == 2 || provider.ticketDetail?.status == 3)...[
                tempWarning(),
                // provider.isLoading ? SizedBox.shrink() : FollowUpSection(
                //   messageController: provider.msgCtrl,
                //   isLoading: provider.isSendingReply,
                //   onSendMessage: ()=> provider.sendMessage(provider.ticketDetail?.id),
                //   onMessageChanged: provider.updateMessage,
                // ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _buildDocs(TicketDetailProvider provider, downloadProvider) {
    if (provider.isLoading) {
      return AttachedFileTileSkeleton();
    }

    final attachments = provider.ticketDetail?.attachments ?? [];

    if (attachments.isEmpty) {
      return SizedBox.shrink();
    }
    return Column(
      children: attachments.map((attachment) {
        final fileName =
            "${attachment.id}.${downloadProvider.isPdf(attachment.attachmentUrl ?? '') ? 'pdf' : 'jpg'}";

        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: AttachedFileTile(
            fileName: attachment.name ?? "",
            contentType: attachment.contentType ?? "",
            fileSize: attachment.size != null
                ? "${(attachment.size / 1024 / 1024).toStringAsFixed(2)} MB"
                : "",
            fileUrl: attachment.attachmentUrl ?? "",
            onDownload: () {
              if (attachment.attachmentUrl != null) {
                downloadProvider.downloadDocument(
                  context,
                  attachment.attachmentUrl!,
                  fileName,
                  attachment.id.toString(),
                );
              }
            },
          ),
        );
      }).toList(),
    );
  }


  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: appTheme.gray100,
      surfaceTintColor: appTheme.transparentCustom,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BackButtonWidget(
          onTap: () => NavigatorService.goBack(),
        ),
      ),
      title: Padding(
        padding: EdgeInsets.only(left: 16.h),
        child: Text(
          "ticket_details_lbl".tr(context),
          style: TextStyle(
            color: appTheme.colorFF2C3E50,
            fontSize: 20.fSize,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      titleSpacing: 0,
    );
  }

  DateTime? getLastSupportReplyDate(List<TicketConversationModel> conversations) {
    final supportConvos = conversations.where((c) => c.incoming == false).toList();
    if (supportConvos.isEmpty) return null;

    supportConvos.sort((a, b) {
      final dateA = DateTime.parse(a.createdAt.toString());
      final dateB = DateTime.parse(b.createdAt.toString());
      return dateB.compareTo(dateA);
    });

    return DateTime.parse(supportConvos.first.createdAt.toString());
  }

  Widget tempWarning(){
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.h),
      // margin: EdgeInsets.symmetric(vertical: 12.h),
      decoration: BoxDecoration(
        color: appTheme.colorFFE5E7EB, // light neutral background
        borderRadius: BorderRadius.circular(8.h),
        border: Border.all(color: appTheme.gray100),
      ),
      child: Text(
        "Temporary: Send follow-up via mail",
        style: TextStyle(
          color: appTheme.colorFF2C3E50,
          fontSize: 14.fSize,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }


}

