export const PRICE_PER_PAGE_PAISE = 500;
export const RETAILER_SHARE_PAISE = 400;
export const PLATFORM_SHARE_PAISE = 100;

export function calculateQuote(pageCount: number) {
  if (!Number.isInteger(pageCount) || pageCount < 1 || pageCount > 500) throw new Error('pageCount must be an integer between 1 and 500');
  return { pageCount, currency: 'INR' as const, totalPaise: pageCount * PRICE_PER_PAGE_PAISE, retailerSharePaise: pageCount * RETAILER_SHARE_PAISE, platformSharePaise: pageCount * PLATFORM_SHARE_PAISE };
}
