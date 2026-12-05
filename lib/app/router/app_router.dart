import 'package:go_router/go_router.dart';

import '../../core/widgets/placeholder_page.dart';
import '../../features/addresses/presentation/pages/addresses_page.dart';
import '../../features/appointments/domain/entities/appointment.dart';
import '../../features/family/presentation/pages/family_members_page.dart';
import '../../features/favorites/presentation/pages/favorite_doctors_page.dart';
import '../../features/hospital_info/presentation/pages/about_hospital_page.dart';
import '../../features/invoices/presentation/pages/invoices_page.dart';
import '../../features/medications/presentation/pages/med_reminders_page.dart';
import '../../features/payment_methods/presentation/pages/payment_methods_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/visits/presentation/pages/rate_doctor_page.dart';
import '../../features/visits/presentation/pages/visit_summary_page.dart';
import '../../features/vitals/presentation/pages/vitals_page.dart';
import '../../features/appointments/presentation/pages/appointments_page.dart';
import '../../features/auth/presentation/pages/confirm_account_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/auth/presentation/pages/reset_password_page.dart';
import '../../features/doctors/data/datasources/doctors_sample_data.dart';
import '../../features/doctors/domain/entities/doctor.dart';
import '../../features/doctors/presentation/pages/book_appointment_page.dart';
import '../../features/doctors/presentation/pages/doctor_details_page.dart';
import '../../features/doctors/presentation/pages/doctors_page.dart';
import '../../features/emergency_contacts/presentation/pages/emergency_contacts_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/insurance/presentation/pages/insurance_page.dart';
import '../../features/insurance/presentation/pages/insurance_update_page.dart';
import '../../features/medical_records/domain/entities/medical_record.dart';
import '../../features/medical_records/presentation/pages/lab_result_page.dart';
import '../../features/medical_records/presentation/pages/prescription_details_page.dart';
import '../../features/medical_records/presentation/pages/radiology_details_page.dart';
import '../../features/medical_records/presentation/pages/medical_records_page.dart';
import '../../features/notifications/presentation/pages/notification_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/pharmacy/domain/entities/product.dart';
import '../../features/pharmacy/presentation/pages/cart_page.dart';
import '../../features/pharmacy/presentation/pages/my_orders_page.dart';
import '../../features/pharmacy/presentation/pages/order_tracking_page.dart';
import '../../features/pharmacy/presentation/pages/pharmacy_page.dart';
import '../../features/pharmacy/presentation/pages/product_details_page.dart';
import '../../features/profile/presentation/pages/personal_info_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/support/presentation/pages/live_chat_page.dart';
import '../../features/support/presentation/pages/support_page.dart';
import '../../features/video_call/presentation/pages/video_call_page.dart';
import '../shell/main_shell.dart';
import 'app_routes.dart';

abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: AppRoutes.otp,
        builder: (context, state) =>
            ConfirmAccountPage(email: state.extra as String? ?? ''),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        builder: (context, state) => const ResetPasswordPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.doctors,
                builder: (context, state) => const DoctorsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.records,
                builder: (context, state) => const MedicalRecordsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.pharmacy,
                builder: (context, state) => const PharmacyPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.bookAppointment,
        builder: (context, state) {
          final doctor = state.extra as Doctor?;
          if (doctor == null) {
            return const PlaceholderPage(title: 'حجز موعد');
          }
          return BookAppointmentPage(doctor: doctor);
        },
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (context, state) => const NotificationsPage(),
      ),
      GoRoute(
        path: AppRoutes.support,
        builder: (context, state) => const SupportPage(),
      ),
      GoRoute(
        path: AppRoutes.productDetails,
        builder: (context, state) {
          final product = state.extra as Product?;
          if (product == null) {
            return const PlaceholderPage(title: 'المنتج غير موجود');
          }
          return ProductDetailsPage(product: product);
        },
      ),
      GoRoute(
        path: AppRoutes.cart,
        builder: (context, state) => const CartPage(),
      ),
      GoRoute(
        path: AppRoutes.orderTracking,
        builder: (context, state) => const OrderTrackingPage(),
      ),
      GoRoute(
        path: AppRoutes.appointments,
        builder: (context, state) => const AppointmentsPage(),
      ),
      GoRoute(
        path: AppRoutes.personalInfo,
        builder: (context, state) => const PersonalInfoPage(),
      ),
      GoRoute(
        path: AppRoutes.emergencyContacts,
        builder: (context, state) => const EmergencyContactsPage(),
      ),
      GoRoute(
        path: AppRoutes.insurance,
        builder: (context, state) => const InsurancePage(),
      ),
      GoRoute(
        path: AppRoutes.doctorDetails,
        builder: (context, state) {
          final doctor = state.extra as Doctor?;
          if (doctor == null) {
            return const PlaceholderPage(title: 'الطبيب غير موجود');
          }
          return DoctorDetailsPage(doctor: doctor);
        },
      ),
      GoRoute(
        path: AppRoutes.radiologyDetails,
        builder: (context, state) {
          final record = state.extra as MedicalRecord?;
          if (record == null) {
            return const PlaceholderPage(title: 'الأشعة غير موجودة');
          }
          return RadiologyDetailsPage(record: record);
        },
      ),
      GoRoute(
        path: AppRoutes.prescriptionDetails,
        builder: (context, state) {
          final record = state.extra as MedicalRecord?;
          if (record == null) {
            return const PlaceholderPage(title: 'الوصفة غير موجودة');
          }
          return PrescriptionDetailsPage(record: record);
        },
      ),
      GoRoute(
        path: AppRoutes.videoCall,
        builder: (context, state) => VideoCallPage(
          doctor: state.extra as Doctor? ?? sampleDoctors.first,
        ),
      ),
      GoRoute(
        path: AppRoutes.liveChat,
        builder: (context, state) => const LiveChatPage(),
      ),
      GoRoute(
        path: AppRoutes.insuranceUpdate,
        builder: (context, state) => const InsuranceUpdatePage(),
      ),
      GoRoute(
        path: AppRoutes.myOrders,
        builder: (context, state) => const MyOrdersPage(),
      ),
      GoRoute(
        path: AppRoutes.labResult,
        builder: (context, state) {
          final record = state.extra as MedicalRecord?;
          if (record == null) {
            return const PlaceholderPage(title: 'التحليل غير موجود');
          }
          return LabResultPage(record: record);
        },
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: AppRoutes.favoriteDoctors,
        builder: (context, state) => const FavoriteDoctorsPage(),
      ),
      GoRoute(
        path: AppRoutes.medReminders,
        builder: (context, state) => const MedRemindersPage(),
      ),
      GoRoute(
        path: AppRoutes.addresses,
        builder: (context, state) => const AddressesPage(),
      ),
      GoRoute(
        path: AppRoutes.paymentMethods,
        builder: (context, state) => const PaymentMethodsPage(),
      ),
      GoRoute(
        path: AppRoutes.familyMembers,
        builder: (context, state) => const FamilyMembersPage(),
      ),
      GoRoute(
        path: AppRoutes.visitSummary,
        builder: (context, state) {
          final appointment = state.extra as Appointment?;
          if (appointment == null) {
            return const PlaceholderPage(title: 'الزيارة غير موجودة');
          }
          return VisitSummaryPage(appointment: appointment);
        },
      ),
      GoRoute(
        path: AppRoutes.rateDoctor,
        builder: (context, state) => RateDoctorPage(
          doctor: state.extra as Doctor? ?? sampleDoctors.first,
        ),
      ),
      GoRoute(
        path: AppRoutes.vitals,
        builder: (context, state) => const VitalsPage(),
      ),
      GoRoute(
        path: AppRoutes.aboutHospital,
        builder: (context, state) => const AboutHospitalPage(),
      ),
      GoRoute(
        path: AppRoutes.invoices,
        builder: (context, state) => const InvoicesPage(),
      ),
    ],
  );
}
