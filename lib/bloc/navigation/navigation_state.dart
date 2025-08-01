abstract class NavigationState {
  int get selectedIndex;
}

class NavigationSelectedState extends NavigationState {
  @override
  final int selectedIndex;

  NavigationSelectedState(this.selectedIndex);
}
