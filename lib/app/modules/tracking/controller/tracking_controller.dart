import 'package:get/get.dart';
import '../model/tracking_step_model.dart';

class TrackingController extends GetxController {

  var progress = 0.75.obs;

  var steps = <TrackingStep>[
    TrackingStep(
      title: "Under Review",
      subtitle: "Initial scan and measurements verified",
      date: "Completed Oct 12",
      isCompleted: true, isCurrent: true,
    ),
    TrackingStep(
      title: "Doctor Approved",
      subtitle: "Medical clearance received",
      date: "Completed Oct 14",
      isCompleted: true, isCurrent: true,
    ),
    TrackingStep(
      title: "With Technician",
      subtitle: "Design finalized",
      date: "Completed Oct 18",
      isCompleted: true, isCurrent: true,
    ),
    TrackingStep(
      title: "In Factory",
      subtitle: "In Progress",
      date: "",
      isCurrent: true, isCompleted: false,
    ),
    TrackingStep(
      title: "Ready for Pickup",
      subtitle: "Estimated Oct 25",
      date: "", isCompleted: false, isCurrent: false,
    ),
  ].obs;
}