import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/navigation_actions.dart';
import '../cubit/cart_cubit.dart';
import 'payment_actions.dart';

void completeOrder(BuildContext context) {
  showPaymentSheet(context, context.read<CartCubit>().state.totalPrice);
}

void decrementCartItem(BuildContext context, String productId) {
  final cart = context.read<CartCubit>()..decrement(productId);
  if (cart.state.isEmpty) goBack(context);
}
