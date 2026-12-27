"""Shared texts and small building blocks of the PeakMP3 pages."""
from html import escape as e
import json
from pathlib import Path

R = Path(__file__).resolve().parents[1]
RELEASE = json.loads((R / 'public-release.json').read_text(encoding='utf-8'))
VERSION = RELEASE['version']

D = {
 'ru': dict(
  nav=['Программа', 'Послушать', 'Инструкция'],
  download='Скачать для Windows',
  install='Как установить',
  weak='Слабые ПК',
  support='Сообщить об ошибке',
  rights='Права и компоненты',
  menu='Открыть меню',
  skip='К содержимому',
  peakFeatures=[['Работай с исходником', 'Загружай AAC, MP3, WAV или FLAC. Исходный файл остаётся без изменений.'], ['Слушай и сравнивай', 'Регулятор плотности и переключатель A/B помогают выбрать подходящий вариант.'], ['Сохраняй по-своему', 'Папка по умолчанию — рабочий стол. При сохранении можно выбрать другую.']],
  density='Плотность',
  original='Оригинал',
  processed='Обработка',
  play='Воспроизвести',
  pause='Пауза',
  stop='Стоп',
  guideToc='В инструкции',
  fullZip='Portable-ZIP без установки',
  checksums='Контрольные суммы',
  setupTitle='Установка',
  setupSteps=['Скачай установщик или распакуй portable-ZIP в удобную папку. Перед обновлением закрой PeakMP3.', 'Запусти Setup.exe обычным способом. Программа устанавливается в профиль пользователя без запроса прав администратора.'],
  osTitle='Windows 7 и слабые компьютеры',
  osText='Обязательная цель — Windows 7 SP1, 32 бита и процессор с SSE2. Программа использует .NET Framework 3.5 / CLR2; на новых Windows предусмотрен запуск через CLR4. .NET 4.8 не требуется. Windows и системная среда .NET устанавливаются отдельно.',
  verified='Пользователь подтвердил работу версии 0.16.0 на Windows 11 и Windows 7. Сборка 0.16.1 проверяется автоматически в GitHub Actions на Windows Server: установка, запуск, сохранение MP3 и удаление. Windows 10 отдельно не проверена.',
  removeTitle='Удаление и возврат версии',
  removeText='Удаление через приложения Windows убирает программу, сохраняя пользовательские файлы и настройки. Portable-версию достаточно удалить вместе с папкой.',
  helpTitle='Если что-то не получилось',
 ),
 'de': dict(
  nav=['Programm', 'Anhören', 'Anleitung'],
  download='Für Windows herunterladen',
  install='Installation',
  weak='Schwache PCs',
  support='Problem melden',
  rights='Rechte & Komponenten',
  menu='Menü öffnen',
  skip='Zum Inhalt',
  peakFeatures=[['Mit dem Original arbeiten', 'AAC, MP3, WAV oder FLAC öffnen. Die Quelldatei bleibt unverändert.'], ['Anhören und vergleichen', 'Dichteregler und A/B-Schalter helfen bei der Wahl der passenden Einstellung.'], ['Ziel selbst wählen', 'Der Speicherdialog beginnt auf dem Desktop. Sie können einen anderen Ordner wählen.']],
  density='Dichte',
  original='Original',
  processed='Bearbeitet',
  play='Abspielen',
  pause='Pause',
  stop='Stopp',
  guideToc='In der Anleitung',
  fullZip='Portable-ZIP ohne Installation',
  checksums='Prüfsummen',
  setupTitle='Installation',
  setupSteps=['Setup laden oder das Portable-ZIP in einen Ordner entpacken. PeakMP3 vor dem Update schließen.', 'Setup.exe normal starten. Installation im Benutzerprofil ohne Anforderung von Administratorrechten.'],
  osTitle='Windows 7 und schwache Rechner',
  osText='Verbindliches Ziel: Windows 7 SP1, 32 Bit und SSE2. Das Programm verwendet .NET Framework 3.5 / CLR2 mit CLR4-Fallback auf neueren Windows-Versionen. .NET 4.8 ist nicht erforderlich. Windows und System-.NET sind separate Voraussetzungen.',
  verified='Der Nutzer bestätigt Version 0.16.0 unter Windows 11 und Windows 7. Build 0.16.1 wird automatisch in GitHub Actions unter Windows Server geprüft: Installation, Start, MP3-Export und Deinstallation. Windows 10 wurde nicht separat geprüft.',
  removeTitle='Entfernen und zurückkehren',
  removeText='Die Windows-Deinstallation entfernt das Programm. Eigene Dateien und Einstellungen bleiben erhalten. Die Portable-Version wird mit ihrem Ordner gelöscht.',
  helpTitle='Wenn etwas nicht klappt',
 ),
 'en': dict(
  nav=['Application', 'Listen', 'Guide'],
  download='Download for Windows',
  install='How to install',
  weak='Low-powered PCs',
  support='Report a problem',
  rights='Rights & components',
  menu='Open menu',
  skip='Skip to content',
  peakFeatures=[['Start with your source', 'Open AAC, MP3, WAV or FLAC. Your source file stays unchanged.'], ['Listen and compare', 'The density knob and A/B switch help you find the setting you like.'], ['Choose where to save', 'The save dialog starts on Desktop. You can choose another folder.']],
  density='Density',
  original='Original',
  processed='Processed',
  play='Play',
  pause='Pause',
  stop='Stop',
  guideToc='In this guide',
  fullZip='Portable ZIP, no installation',
  checksums='Checksums',
  setupTitle='Installation',
  setupSteps=['Download Setup or extract the portable ZIP to a folder of your choice. Close PeakMP3 before updating.', 'Run Setup.exe normally. It installs into your user profile without requesting administrator privileges.'],
  osTitle='Windows 7 and low-powered PCs',
  osText='Windows 7 SP1, 32 bit and SSE2 remain the required target. The application uses .NET Framework 3.5 / CLR2 with configured CLR4 fallback on newer Windows. .NET 4.8 is not required. Windows and system .NET remain prerequisites.',
  verified='The user reports version 0.16.0 working on Windows 11 and Windows 7. Build 0.16.1 is checked automatically in GitHub Actions on Windows Server: setup, start, MP3 export and uninstall. Windows 10 has not been separately tested.',
  removeTitle='Uninstalling and restoring',
  removeText='Windows uninstall removes the application while retaining user files and settings. Delete the portable version together with its folder.',
  helpTitle='If something goes wrong',
 ),
}
ICONS={
'download':'<path d="M12 3v11m-4-4 4 4 4-4M4 17v4h16v-4"/>',
'windows':'<path d="m3 5 8-1v8H3zm10-1 8-1v9h-8zM3 14h8v7l-8-1zm10 0h8v9l-8-1z" fill="currentColor" stroke="none"/>',
'pc':'<rect x="3" y="3" width="18" height="13" rx="1"/><path d="M8 21h8m-4-5v5"/>',
'globe':'<circle cx="12" cy="12" r="9"/><ellipse cx="12" cy="12" rx="4" ry="9"/><path d="M3 12h18M5 7h14M5 17h14"/>',
}
SETUP='PeakMP3-'+VERSION+'-Setup.exe';ZIP='PeakMP3-'+VERSION+'-Portable.zip'
DOWNLOADS=RELEASE['source_url']+'/releases/download/v'+VERSION+'/'
def icon(name):return '<svg viewBox="0 0 24 24" aria-hidden="true">'+ICONS[name]+'</svg>'
def download(l,small=False):return '<a class="button primary'+(' small' if small else '')+'" data-download="setup" href="'+DOWNLOADS+SETUP+'" download>'+icon('download')+e(D[l]['download'])+'</a>'
def badges(l):return '<div class="compat"><span>'+icon('windows')+'Windows 7</span><span>'+icon('pc')+e(D[l]['weak'])+'</span><span>'+icon('globe')+'RU / DE / EN</span></div>'
def shot(l):return '<figure class="product-shot"><img src="assets/site/peakmp3-'+l+'.webp" width="973" height="1616" alt="PeakMP3 — '+e(D[l]['density'])+'" fetchpriority="high"></figure>'
def feature_row(items):return '<div class="features">'+''.join('<article><span class="feature-number">0'+str(i+1)+'</span><h3>'+e(title)+'</h3><p>'+e(text)+'</p></article>' for i,(title,text) in enumerate(items))+'</div>'
