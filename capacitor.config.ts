import { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'mx.qromble.pdu',
  appName: 'Qromble PDU',
  webDir: 'www',
  server: {
    androidScheme: 'https'
  },
  ios: {
    contentInset: 'always',
    backgroundColor: '#0a0e14',
    scrollEnabled: true,
    limitsNavigationsToAppBoundDomains: true
  },
  plugins: {
    SplashScreen: {
      launchShowDuration: 1500,
      backgroundColor: '#0a0e14',
      showSpinner: false,
      launchAutoHide: true
    },
    StatusBar: {
      style: 'DARK',
      backgroundColor: '#0a0e14'
    }
  }
};

export default config;
