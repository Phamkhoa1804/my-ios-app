import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'com.mangcapcuting.lab',
  appName: 'Mang Cap Lab',
  webDir: 'www',
  ios: {
    minVersion: '16.0',
    contentInset: 'automatic',
    scrollEnabled: true
  }
};

export default config;
