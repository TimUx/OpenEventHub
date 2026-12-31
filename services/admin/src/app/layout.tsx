import type { Metadata } from 'next';
import type { ReactNode } from 'react';

import { AdminShell } from '../components/admin-shell';
import { Providers } from '../components/providers';
import { getDictionary } from '../i18n/get-dictionary';
import { getRequestLocale } from '../i18n/request-locale';
import { getAdminTitle } from '../lib/branding';
import '@fontsource-variable/roboto/wght.css';
import './globals.css';

export async function generateMetadata(): Promise<Metadata> {
  const locale = await getRequestLocale();
  const dictionary = getDictionary(locale);
  const title = getAdminTitle(dictionary.auth.title);
  return {
    title: {
      default: title,
      template: `%s · ${title}`,
    },
    description: dictionary.meta.description,
    icons: {
      icon: [{ url: '/brand/mark.svg', type: 'image/svg+xml' }, { url: '/brand/mark.png' }],
      apple: [{ url: '/brand/mark.png' }],
    },
  };
}

export default async function RootLayout({ children }: { children: ReactNode }) {
  const locale = await getRequestLocale();
  const dictionary = getDictionary(locale);

  return (
    <html lang={locale}>
      <body>
        <Providers locale={locale} dictionary={dictionary}>
          <AdminShell>{children}</AdminShell>
        </Providers>
      </body>
    </html>
  );
}
