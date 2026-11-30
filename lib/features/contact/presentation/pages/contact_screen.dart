import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/animations/editorial_reveal.dart';
import '../../../../core/config/portfolio_config.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/utils/input_validators.dart';
import '../../../../core/utils/portfolio_actions.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/editorial_buttons.dart';
import '../../../../core/widgets/editorial_divider.dart';
import '../../../../core/widgets/editorial_icons.dart';
import '../../../../core/widgets/section_header.dart';
import '../cubit/contact_cubit.dart';
import '../cubit/contact_state.dart';
import '../widgets/contact_detail_row.dart';

/// Ivory Editorial Contact screen with direct links and Firestore inquiry form.
class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<ContactCubit>().submitInquiry(
          name: _nameController.text,
          email: _emailController.text,
          subject: _subjectController.text,
          message: _messageController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    const profile = PortfolioConfig.profile;
    final horizontalPadding = Responsive.horizontalPadding(context);
    final hasGitHub = profile.githubUrl.trim().isNotEmpty;

    return BlocListener<ContactCubit, ContactState>(
      listener: (context, state) {
        if (state is ContactSuccess) {
          _formKey.currentState?.reset();
          _nameController.clear();
          _emailController.clear();
          _subjectController.clear();
          _messageController.clear();
        }
      },
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: AppSpacing.xl,
          ),
          child: ResponsiveContentBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const EditorialReveal(
                  child: SectionHeader(
                    eyebrow: 'HAVE A PROJECT IN MIND?',
                    title: "Let's build something meaningful.",
                    subtitle:
                        "Have an interesting idea, project opportunity or collaboration in mind? I'd love to hear from you.",
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Quick Action Buttons (GitHub hidden until configured)
                EditorialReveal(
                  delay: AppDurations.staggerDelay,
                  child: Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      EditorialPrimaryButton(
                        label: 'Email',
                        icon: Icons.mail_outline_rounded,
                        onPressed: () => PortfolioActions.openEmail(context),
                      ),
                      EditorialSecondaryButton(
                        label: 'Phone',
                        icon: Icons.phone_outlined,
                        onPressed: () => PortfolioActions.callPhone(context),
                      ),
                      EditorialSecondaryButton(
                        label: 'LinkedIn',
                        onPressed: () => PortfolioActions.openLinkedIn(context),
                      ),
                      EditorialSecondaryButton(
                        label: 'Download Resume',
                        icon: Icons.description_outlined,
                        onPressed: () =>
                            PortfolioActions.openOrPreviewResume(context),
                      ),
                      if (hasGitHub)
                        EditorialSecondaryButton(
                          label: 'GitHub',
                          onPressed: () => PortfolioActions.openGitHub(context),
                        ),
                    ],
                  ),
                ),

                const EditorialDivider(verticalPadding: AppSpacing.xl),

                // Contact Directory Rows
                EditorialReveal(
                  delay: AppDurations.staggerDelay * 2,
                  child: Column(
                    children: [
                      ContactDetailRow(
                        label: 'Email',
                        value: profile.email,
                        icon: Icon(
                          Icons.mail_outline_rounded,
                          size: 19,
                          color: palette.primaryAccent,
                        ),
                        onTap: () => PortfolioActions.openEmail(context),
                      ),
                      const EditorialDivider(),
                      ContactDetailRow(
                        label: 'Phone',
                        value: profile.phone,
                        icon: Icon(
                          Icons.phone_outlined,
                          size: 19,
                          color: palette.primaryText,
                        ),
                        onTap: () => PortfolioActions.callPhone(context),
                      ),
                      const EditorialDivider(),
                      ContactDetailRow(
                        label: 'Location',
                        value: profile.locationShort,
                        icon: Icon(
                          Icons.location_on_outlined,
                          size: 19,
                          color: palette.primaryText,
                        ),
                      ),
                      const EditorialDivider(),
                      ContactDetailRow(
                        label: 'LinkedIn',
                        value: 'linkedin.com/in/ajith-ravi-ab72a5255',
                        icon: EditorialBrandIcon.linkedin(
                          color: palette.primaryText,
                          size: 18,
                        ),
                        onTap: () => PortfolioActions.openLinkedIn(context),
                      ),
                      if (hasGitHub) ...[
                        const EditorialDivider(),
                        ContactDetailRow(
                          label: 'GitHub',
                          value: profile.githubUrl,
                          icon: EditorialBrandIcon.github(
                            color: palette.primaryText,
                            size: 18,
                          ),
                          onTap: () => PortfolioActions.openGitHub(context),
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Editorial Contact Form Card
                EditorialReveal(
                  delay: AppDurations.staggerDelay * 3,
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: palette.card,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: palette.border),
                    ),
                    child: BlocBuilder<ContactCubit, ContactState>(
                      builder: (context, state) {
                        final isSubmitting = state is ContactSubmitting;

                        return Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Send a Message',
                                style: context.textTheme.headlineSmall,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Messages are delivered directly to ${profile.email} and logged to Cloud Firestore when enabled.',
                                style: context.textTheme.bodySmall,
                              ),
                              const SizedBox(height: AppSpacing.md),

                              if (state is ContactSuccess) ...[
                                _FeedbackBanner(
                                  color: palette.success,
                                  icon: Icons.check_circle_outline_rounded,
                                  message: state.message,
                                ),
                                const SizedBox(height: AppSpacing.md),
                              ] else if (state is ContactError) ...[
                                _FeedbackBanner(
                                  color: state.isFirebaseUnconfigured
                                      ? palette.secondaryAccent
                                      : palette.error,
                                  icon: state.isFirebaseUnconfigured
                                      ? Icons.info_outline_rounded
                                      : Icons.error_outline_rounded,
                                  message: state.message,
                                  actionLabel: state.isFirebaseUnconfigured
                                      ? 'Send via Email App'
                                      : null,
                                  onAction: state.isFirebaseUnconfigured
                                      ? () => PortfolioActions.openEmail(
                                            context,
                                            subject: _subjectController.text,
                                            body:
                                                'From: ${_nameController.text} (${_emailController.text})\n\n${_messageController.text}',
                                          )
                                      : null,
                                ),
                                const SizedBox(height: AppSpacing.md),
                              ],

                              TextFormField(
                                controller: _nameController,
                                enabled: !isSubmitting,
                                textInputAction: TextInputAction.next,
                                validator: InputValidators.validateName,
                                onChanged: (_) =>
                                    context.read<ContactCubit>().resetStatus(),
                                decoration: const InputDecoration(
                                  labelText: 'Name',
                                  hintText: 'Your full name',
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),

                              TextFormField(
                                controller: _emailController,
                                enabled: !isSubmitting,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                validator: InputValidators.validateEmail,
                                onChanged: (_) =>
                                    context.read<ContactCubit>().resetStatus(),
                                decoration: const InputDecoration(
                                  labelText: 'Email',
                                  hintText: 'name@company.com',
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),

                              TextFormField(
                                controller: _subjectController,
                                enabled: !isSubmitting,
                                textInputAction: TextInputAction.next,
                                validator: InputValidators.validateSubject,
                                onChanged: (_) =>
                                    context.read<ContactCubit>().resetStatus(),
                                decoration: const InputDecoration(
                                  labelText: 'Subject',
                                  hintText: 'Flutter role or project scope',
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),

                              TextFormField(
                                controller: _messageController,
                                enabled: !isSubmitting,
                                maxLines: 4,
                                minLines: 4,
                                textInputAction: TextInputAction.newline,
                                validator: InputValidators.validateMessage,
                                onChanged: (_) =>
                                    context.read<ContactCubit>().resetStatus(),
                                decoration: const InputDecoration(
                                  labelText: 'Message',
                                  hintText:
                                      'Share role details, timeline, or project goals...',
                                  alignLabelWithHint: true,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.lg),

                              SizedBox(
                                width: double.infinity,
                                child: EditorialPrimaryButton(
                                  label: isSubmitting
                                      ? 'Sending Message...'
                                      : 'Send Message',
                                  icon: Icons.arrow_forward_rounded,
                                  isLoading: isSubmitting,
                                  onPressed: isSubmitting ? null : _submitForm,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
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

class _FeedbackBanner extends StatelessWidget {
  const _FeedbackBanner({
    required this.color,
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final Color color;
  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 19),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  message,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.palette.primaryText,
                  ),
                ),
              ),
            ],
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: Alignment.centerRight,
              child: OutlinedButton(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
