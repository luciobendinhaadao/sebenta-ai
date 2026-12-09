import * as pdfjsLib from 'pdfjs-dist';

pdfjsLib.GlobalWorkerOptions.workerSrc = new URL(
  'pdfjs-dist/build/pdf.worker.min.mjs',
  import.meta.url
).toString();

export async function extractPdfPages(file) {
  const buffer = await file.arrayBuffer();
  const document = await pdfjsLib.getDocument({ data: new Uint8Array(buffer) }).promise;
  if (document.numPages > 100) {
    throw new Error('Para esta primeira versão, o PDF pode ter no máximo 100 páginas.');
  }

  const pages = [];
  for (let pageNumber = 1; pageNumber <= document.numPages; pageNumber += 1) {
    const page = await document.getPage(pageNumber);
    const content = await page.getTextContent();
    const text = content.items
      .map((item) => ('str' in item ? item.str : ''))
      .filter(Boolean)
      .join(' ')
      .replace(/\\s+/g, ' ')
      .trim();

    if (text) pages.push({ page: pageNumber, text });
  }

  if (!pages.length) {
    throw new Error('Este PDF parece estar digitalizado como imagem ou não contém texto selecionável. Nesta versão, utiliza um PDF com texto selecionável.');
  }

  return pages;
}
