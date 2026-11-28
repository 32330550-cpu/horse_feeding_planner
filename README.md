# Horse Feeding Planner

CSCI410 Mobile Applications - Project 1

A one-page Flutter application that helps horse owners plan how much a horse should eat and drink every day.

## Features

- Choose the horse breed from a dropdown menu (Arabian, Thoroughbred, Quarter Horse, Pony, Draft Horse)
- Enter the horse age in years
- Choose the daily activity (Rest, Light work, Heavy work)
- Option for a pregnant mare
- Shows the total daily food, hay, grain and water
- Shows the meal times and the amount of food in each meal
- Reset button in the app bar

## How the plan is calculated

- Daily food = weight x age rate x activity factor (+10% for a pregnant mare)
- Age rate: under 1 year 3%, 1 to 3 years 2.5%, 4 years and older 2% of body weight
- Activity: Rest x1.0 (hay only), Light x1.10 (20% grain), Heavy x1.25 (35% grain)
- Water: 5 L per 100 kg (+50% for heavy work, +10% for a pregnant mare)
- Meals: 5 per day under 1 year, 4 per day for 1 to 3 years and 20 years and older, 3 per day otherwise

## Project structure

```
lib/
  main.dart        app and theme
  home.dart        main page (StatefulWidget)
  horse.dart       Horse class and list of breeds
  feeding.dart     FeedingPlan class with the calculations
  my_widgets.dart  dropdown, text field, radio buttons and result card
assets/images/     one picture for each breed
```

## Run

```
flutter pub get
flutter run -d chrome
```

## Team

- Fahed Al Mohamad
- Maher Sayah

Horse drawings are based on the Font Awesome Free horse icon (CC BY 4.0).
