abstract class MenuItemState {}

class MenuItemInit extends MenuItemState {}

class MenuItemIncreaseItem extends MenuItemState {}

class MenuItemDecrease extends MenuItemState {}

class MenuItemAddToFavOrRemove extends MenuItemState {}

class MenuItemAddToFavError extends MenuItemState {
  final String errMessage;

  MenuItemAddToFavError({required this.errMessage});
}
