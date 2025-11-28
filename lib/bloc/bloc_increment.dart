import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insyaallahflutter/event/event_increment.dart';
import 'package:insyaallahflutter/state/state_increment.dart';

class Bloc_increment extends Bloc<Event_increment, State_increment>{
  int number = 0;
  
  Bloc_increment():super(State_increment_initial()){
    on<Event_increment_tambahNumber>(onTambahNumber);
    on<Event_increment_kurangNumber>(onKurangNumber);
    on<Event_increment_kaliNumber>(onKaliNumber);
  }
  
  void onTambahNumber(Event_increment_tambahNumber event, Emitter<State_increment> emit){
    number++;
    emit(State_increment_update(number));
  }
  
  void onKurangNumber(Event_increment_kurangNumber event, Emitter<State_increment> emit){
    number--;
    emit(State_increment_update(number));
  }
  
  void onKaliNumber(Event_increment_kaliNumber event, Emitter<State_increment> emit){
    number = number * 2;
    emit(State_increment_update(number));
  }
}

