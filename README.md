# counter app

I chose Riverpod over setState because it supports a cleaner architecture by separating business logic from the UI. It also provides centralized state management, which helps avoid prop drilling when sharing data across widgets.

Another advantage is performance optimization. With setState, the entire widget subtree can rebuild even for a small state change, whereas Riverpod rebuilds only the widgets that are listening to the specific provider.
