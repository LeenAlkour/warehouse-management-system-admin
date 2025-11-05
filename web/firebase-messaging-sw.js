importScripts('https://www.gstatic.com/firebasejs/10.8.0/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.8.0/firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: 'AIzaSyB08h0UIS1kKwsQQfOUOfoQ07z9cpVvE0s',
  authDomain: 'admin-fe9d7.firebaseapp.com',
  projectId: 'admin-fe9d7',
  storageBucket: 'admin-fe9d7.firebasestorage.app',
  messagingSenderId:'917066903574',
  appId: '1:917066903574:web:55d586b98a5529cfbb8537',
});

// تهيئة خدمة الرسائل
const messaging = firebase.messaging();
messaging.onBackgroundMessage(function(payload) {
  console.log('[firebase-messaging-sw.js] Received background message ', payload);

  const notificationTitle = payload.notification.title;
  const notificationOptions = {
    body: payload.notification.body,
    icon: '/icons/icon.png',
    image: payload.notification.image, // صورة كبيرة
    badge: '/icons/badge.png',         // رمز صغير يظهر بجانب الإشعار
    vibrate: [200, 100, 200],
    data: {
      url: 'http://localhost:55545/'
    }
  };

  self.registration.showNotification(notificationTitle, notificationOptions);
});

// فتح رابط عند الضغط على الإشعار
self.addEventListener('notificationclick', function(event) {
  event.notification.close();
  event.waitUntil(
    clients.openWindow(event.notification.data.url)
  );
});
