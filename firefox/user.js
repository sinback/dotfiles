// Firefox user preferences
// Deploy to: ~/.mozilla/firefox/<profile>/user.js
// Find your profile directory with: cat ~/.mozilla/firefox/profiles.ini

// Webcam: force 16:9 resolution (Firefox defaults to 640x480 which reads as 4:3)
user_pref("media.navigator.video.default_width", 1920);
user_pref("media.navigator.video.default_height", 1080);
user_pref("media.navigator.video.default_fps", 30);

// Scroll speed (TrackPoint middle-button scroll)
// TODO: settle on a value
// user_pref("mousewheel.default.delta_multiplier_y", 30);
