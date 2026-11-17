const PHONE_PATTERN = /^\d{3,4}-\d{4}$/;

export class BaseValidationError extends Error {
  constructor(message) {
    super(message);
    this.status = 400;
  }
}

function invalid(message) {
  throw new BaseValidationError(message);
}

function normalizePhone(value) {
  const digits = value.replace(/\D/g, '');
  if (digits.length === 8) return `${digits.slice(0, 4)}-${digits.slice(4)}`;
  if (digits.length === 7) return `${digits.slice(0, 3)}-${digits.slice(3)}`;
  return null;
}

export function validateBaseUpdate(data, provinces) {
  if (!data || typeof data !== 'object' || Array.isArray(data)) {
    invalid('Los datos de la base no son válidos.');
  }

  const currentCompany = data.currentCompany;
  const currentBasePhone = data.currentBasePhone ?? '';
  const province = data.province;
  const baseName = data.baseName;
  const basePhone = data.basePhone;
  const manager = data.manager;
  const zone = data.zone ?? '';

  if (
    typeof currentCompany !== 'string'
    || !currentCompany.trim()
    || currentCompany.length > 200
  ) {
    invalid('No se pudo identificar la base que se desea actualizar.');
  }
  if (
    typeof currentBasePhone !== 'string'
    || (currentBasePhone && !PHONE_PATTERN.test(currentBasePhone))
  ) {
    invalid('El teléfono actual de la base no es válido.');
  }
  if (typeof province !== 'string' || !provinces.has(province)) {
    invalid('La provincia de la base no es válida.');
  }
  if (typeof baseName !== 'string' || !baseName.trim() || baseName.length > 180) {
    invalid('El nombre de la base es obligatorio y no debe exceder 180 caracteres.');
  }
  if (typeof basePhone !== 'string') {
    invalid('El teléfono de la base es obligatorio.');
  }
  const normalizedPhone = normalizePhone(basePhone);
  if (!normalizedPhone) {
    invalid('El teléfono de la base debe tener 7 u 8 dígitos.');
  }
  if (typeof manager !== 'string' || !manager.trim() || manager.length > 200) {
    invalid('El encargado es obligatorio y no debe exceder 200 caracteres.');
  }
  if (typeof zone !== 'string' || zone.length > 200) {
    invalid('La zona no debe exceder 200 caracteres.');
  }

  return {
    currentCompany,
    currentBasePhone,
    province,
    baseName: baseName.trim(),
    basePhone: normalizedPhone,
    manager: manager.trim(),
    zone: zone.trim(),
  };
}
