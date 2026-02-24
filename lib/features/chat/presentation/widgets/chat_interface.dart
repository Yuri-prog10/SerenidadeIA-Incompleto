import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/features/chat/data/providers/subscription_provider.dart';

class ChatInterface extends ConsumerStatefulWidget {
  const ChatInterface({Key? key}) : super(key: key);

  @override
  ConsumerState<ChatInterface> createState() => _ChatInterfaceState();
}

class _ChatInterfaceState extends ConsumerState<ChatInterface> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    ref.read(chatMessagesProvider.notifier).addMessage(text, true);
    _messageController.clear();

    // Scroll para a última mensagem
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(chatMessagesProvider);

    return Column(
      children: [
        // ===== HEADER COM INFO =====
        Container(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.lavandaLight.withOpacity(0.2),
                AppColors.bluSereneLight.withOpacity(0.2),
              ],
            ),
            border: Border(
              bottom: BorderSide(
                color: AppColors.lavandaPrimary.withOpacity(0.2),
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          AppColors.lavandaPrimary,
                          AppColors.bluSerenePrimary
                        ],
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.psychology,
                      color: AppColors.whitePure,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: AppConstants.paddingMedium),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🧠 Mentor IA - Psicóloga Virtual',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.greyDark,
                                  ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.mentaGreen,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Online agora',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: AppColors.greyMedium,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingMedium),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingMedium,
                  vertical: AppConstants.paddingSmall,
                ),
                decoration: BoxDecoration(
                  borderRadius: AppTheme.radiusSmall,
                  color: AppColors.mentaGreen.withOpacity(0.1),
                ),
                child: Text(
                  '✨ Suas conversas são privadas e criptografadas',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.mentaGreen,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            ],
          ),
        ),

        // ===== MESSAGES LIST =====
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final message = messages[index];
              return _buildMessageBubble(message, context, index);
            },
          ),
        ),

        // ===== INPUT AREA =====
        Container(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          decoration: BoxDecoration(
            color: AppColors.whitePure,
            border: Border(
              top: BorderSide(
                color: AppColors.lavandaPrimary.withOpacity(0.2),
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            children: [
              // Input field
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: AppTheme.radiusMedium,
                    gradient: LinearGradient(
                      colors: [
                        AppColors.lavandaLight.withOpacity(0.1),
                        AppColors.bluSereneLight.withOpacity(0.1),
                      ],
                    ),
                    border: Border.all(
                      color: AppColors.lavandaPrimary.withOpacity(0.2),
                    ),
                  ),
                  child: TextField(
                    controller: _messageController,
                    maxLines: null,
                    decoration: InputDecoration(
                      hintText: 'Digite sua mensagem...',
                      hintStyle:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.greyMedium,
                              ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.paddingMedium,
                        vertical: AppConstants.paddingMedium,
                      ),
                    ),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.greyDark,
                        ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
              ),
              const SizedBox(width: AppConstants.paddingMedium),

              // Send button
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.lavandaPrimary,
                      AppColors.bluSerenePrimary
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.lavandaPrimary.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _sendMessage,
                    customBorder: const CircleBorder(),
                    child: const Padding(
                      padding: EdgeInsets.all(AppConstants.paddingMedium),
                      child: Icon(
                        Icons.send_rounded,
                        color: AppColors.whitePure,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMessageBubble(
      ChatMessage message, BuildContext context, int index) {
    final isUser = message.isUser;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar (apenas para IA)
          if (!isUser) ...[
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    AppColors.lavandaPrimary,
                    AppColors.bluSerenePrimary
                  ],
                ),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.psychology,
                color: AppColors.whitePure,
                size: 16,
              ),
            ),
            const SizedBox(width: AppConstants.paddingMedium),
          ],

          // Message bubble
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.paddingMedium,
                vertical: AppConstants.paddingMedium,
              ),
              decoration: BoxDecoration(
                borderRadius: AppTheme.radiusMedium,
                gradient: isUser
                    ? LinearGradient(
                        colors: [
                          AppColors.lavandaPrimary.withOpacity(0.8),
                          AppColors.bluSerenePrimary.withOpacity(0.8),
                        ],
                      )
                    : LinearGradient(
                        colors: [
                          AppColors.whitePure,
                          AppColors.whitePure,
                        ],
                      ),
                border: Border.all(
                  color: isUser
                      ? Colors.transparent
                      : AppColors.lavandaPrimary.withOpacity(0.2),
                ),
                boxShadow: isUser
                    ? []
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
              ),
              child: Text(
                message.text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isUser ? AppColors.whitePure : AppColors.greyDark,
                      height: 1.4,
                    ),
              ),
            ),
          )
              .animate()
              .fadeIn(
                delay: Duration(milliseconds: 100 * (index % 3)),
                duration: const Duration(milliseconds: 400),
              )
              .slideX(
                begin: isUser ? 0.3 : -0.3,
                end: 0,
                delay: Duration(milliseconds: 100 * (index % 3)),
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
              ),

          // Space para avatar do user
          if (isUser) const SizedBox(width: AppConstants.paddingMedium),
        ],
      ),
    );
  }
}
