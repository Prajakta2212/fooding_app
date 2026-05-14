
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itemlist/model/modelfood.dart';



abstract class cartevent extends Equatable{
  @override
  List<Object?> get props => [];
}
class cartAdded extends cartevent{
final food addeditem;
cartAdded(this.addeditem);
  @override
  List<Object?> get props => [addeditem];
}
class cartremove extends cartevent{
final food removeitem;
cartremove(this.removeitem);
  @override
  List<Object?> get props => [removeitem];
}
 class cartstate extends Equatable{
  final List<food> Cartitem;
cartstate(this.Cartitem);
  @override
  List<Object?> get props => [Cartitem];


}

class cartbloc extends  Bloc<cartevent, cartstate>{

cartbloc() : super(cartstate([])){

on<cartAdded>((event, emit) {
final updated = List<food>.from(state.Cartitem)
..add(event.addeditem);
emit(cartstate(updated));
});
on<cartremove>((event, emit) {
final updated = List<food>.from(state.Cartitem)
..remove(event.removeitem);
emit(cartstate(updated));
});

}

}