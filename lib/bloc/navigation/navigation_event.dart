abstract class NavigationEvent {}

class NavigationSelectIndexEvent extends NavigationEvent {
  final int selectedIndex;

  NavigationSelectIndexEvent(this.selectedIndex);
}
