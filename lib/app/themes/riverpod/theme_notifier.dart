import 'package:assignment/app/themes/riverpod/theme_state.dart';
import 'package:assignment/core/storage/local_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ThemeNotifier extends Notifier<ThemeState>{
  @override
  ThemeState build()=>ThemeState();

  ThemeNotifier():super();

  void setThemeMode({ThemeMode? mode})async{
    bool isDarkTheme = LocalStorageService.getTheme();

    if(mode != null){
      state = state.copyWith(
          mode: mode
      );
      if(mode.isDark){
        setDarkMode();
      }else{
        setLightMode();
      }
    }else if(isDarkTheme == true){
      setDarkMode();
    }else{
      setLightMode();
    }
  }

  void setDarkMode(){
    state = state.copyWith(
      mode: ThemeMode.dark
    );
    LocalStorageService.setTheme(darkMode: true);
  }

  void setLightMode(){
    state = state.copyWith(
      mode: ThemeMode.light
    );
    LocalStorageService.setTheme(darkMode: false);
  }

  void setSystemMode(){
    state = state.copyWith(
      mode: ThemeMode.system
    );
  }


}