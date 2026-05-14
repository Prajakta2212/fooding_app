
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itemlist/services/Apiservice.dart';

import '../model/modelfood.dart';


abstract class foodevent extends Equatable{
  @override
  List<Object?> get props => [];
}
class foodfetch extends foodevent{

}
abstract class foodstate extends Equatable{
  @override
  List<Object?> get props => [];
}

class foodinitial extends foodstate{

}

class foodloading extends foodstate{

}

class foodloaded extends foodstate{
  final List<food> fooding;
  foodloaded(this.fooding);
 @override
  List<Object?> get props => [fooding];
}

class fooderror extends foodstate{
  final String msg;
  fooderror(this.msg);
 @override
  List<Object?> get props => [msg];
}

class foodbloc extends  Bloc<foodevent, foodstate>{
  final repo = Apirepo();
foodbloc() : super(foodinitial()){

on<foodfetch>((event, emit) async {
emit(foodloading());

try{
  final List<food> data = await repo.fetchapi(); // ✅ FIXED

        emit(foodloaded(data));
} catch (e){
emit(fooderror(e.toString()));
}
});
}

}