import { PageHeader } from '../../components/PageHeader';
import { VideoSections } from '../../components/VideoSections';
import { useStore } from '../../lib/store';

export default function Videos() {
  const { t, country } = useStore();
  return (
    <>
      <PageHeader>{t('videosIntro')}</PageHeader>
      <VideoSections key={country} iso={country} world />
    </>
  );
}
