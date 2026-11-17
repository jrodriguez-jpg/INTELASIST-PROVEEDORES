import test from 'node:test';
import assert from 'node:assert/strict';
import { validateBaseUpdate } from './base.js';

const provinces = new Set(['Panamá Centro', 'Chiriquí']);
const validBase = {
  currentCompany: 'Base de prueba 6000-0000',
  currentBasePhone: '6000-0000',
  province: 'Panamá Centro',
  baseName: 'Base actualizada',
  basePhone: '3999191',
  manager: 'Encargado nuevo',
  zone: 'Zona urbana',
};

test('validates base updates and normalizes seven-digit phone numbers', () => {
  assert.deepEqual(validateBaseUpdate(validBase, provinces), {
    ...validBase,
    basePhone: '399-9191',
  });
});

test('rejects invalid province and incomplete base identity', () => {
  assert.throws(
    () => validateBaseUpdate({ ...validBase, province: 'Provincia desconocida' }, provinces),
    /provincia/,
  );
  assert.throws(
    () => validateBaseUpdate({ ...validBase, currentCompany: '' }, provinces),
    /identificar la base/,
  );
});

test('rejects invalid base phone, name, or manager', () => {
  assert.throws(() => validateBaseUpdate({ ...validBase, basePhone: '12345' }, provinces), /7 u 8 dígitos/);
  assert.throws(() => validateBaseUpdate({ ...validBase, baseName: ' ' }, provinces), /nombre de la base/);
  assert.throws(() => validateBaseUpdate({ ...validBase, manager: '' }, provinces), /encargado/);
});
