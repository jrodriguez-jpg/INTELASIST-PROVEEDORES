import { useEffect, useState } from 'react';
import { Building2, Loader2, MapPin, Phone, Save, User, X } from 'lucide-react';
import { apiRequest } from '@/lib/api';

export interface BaseEditData {
  currentCompany: string;
  currentBasePhone: string;
  baseName: string;
  basePhone: string;
  manager: string;
  province: string;
  zone: string;
}

interface Props {
  base: BaseEditData | null;
  token: string;
  onClose: () => void;
  onSaved: () => Promise<void>;
}

function formatPhone(value: string) {
  const digits = value.replace(/\D/g, '');
  if (digits.length === 8) return `${digits.slice(0, 4)}-${digits.slice(4)}`;
  if (digits.length === 7) return `${digits.slice(0, 3)}-${digits.slice(3)}`;
  return null;
}

export function EditBaseModal({ base, token, onClose, onSaved }: Props) {
  const [baseName, setBaseName] = useState('');
  const [basePhone, setBasePhone] = useState('');
  const [manager, setManager] = useState('');
  const [zone, setZone] = useState('');
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (!base) return;
    setBaseName(base.baseName);
    setBasePhone(base.basePhone);
    setManager(base.manager);
    setZone(base.zone);
    setError(null);
  }, [base]);

  if (!base) return null;

  const submit = async (event: React.FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setError(null);
    const formattedPhone = formatPhone(basePhone);
    if (!baseName.trim() || !formattedPhone || !manager.trim()) {
      setError('Completa el nombre, el teléfono de la base (7 u 8 dígitos) y el encargado.');
      return;
    }

    setSaving(true);
    try {
      await apiRequest('/bases', {
        method: 'PATCH',
        token,
        body: {
          currentCompany: base.currentCompany,
          currentBasePhone: base.currentBasePhone,
          province: base.province,
          baseName: baseName.trim(),
          basePhone: formattedPhone,
          manager: manager.trim(),
          zone: zone.trim(),
        },
      });
      await onSaved();
      onClose();
    } catch (requestError) {
      setError(requestError instanceof Error ? requestError.message : 'No se pudo actualizar la base.');
    } finally {
      setSaving(false);
    }
  };

  const fieldCls = 'w-full rounded-lg border border-slate-200 bg-white px-3 py-2 text-sm text-slate-700 placeholder:text-slate-400 focus:border-sky-400 focus:outline-none focus:ring-2 focus:ring-sky-100';

  return (
    <div className="fixed inset-0 z-50 flex items-start justify-center overflow-y-auto bg-slate-900/50 p-4 backdrop-blur-sm">
      <div className="my-8 w-full max-w-xl rounded-2xl bg-white shadow-2xl">
        <div className="flex items-center justify-between border-b border-slate-100 px-6 py-4">
          <div className="flex items-center gap-2">
            <div className="grid h-9 w-9 place-items-center rounded-lg bg-sky-50 text-sky-600">
              <Building2 className="h-5 w-5" />
            </div>
            <div>
              <h2 className="text-base font-semibold text-slate-900">Editar base</h2>
              <p className="text-xs text-slate-500">Los cambios se aplicarán a todos sus contactos.</p>
            </div>
          </div>
          <button type="button" onClick={onClose} disabled={saving} className="rounded-lg p-2 text-slate-400 transition-colors hover:bg-slate-100 disabled:opacity-60" aria-label="Cerrar">
            <X className="h-5 w-5" />
          </button>
        </div>

        <form onSubmit={submit} className="space-y-4 px-6 py-5">
          <label className="block">
            <span className="mb-1 flex items-center gap-1.5 text-xs font-semibold text-slate-600">
              <Building2 className="h-3.5 w-3.5" /> Nombre de la base *
            </span>
            <input value={baseName} onChange={(event) => setBaseName(event.target.value)} className={fieldCls} maxLength={180} required />
          </label>

          <div className="grid gap-4 sm:grid-cols-2">
            <label className="block">
              <span className="mb-1 flex items-center gap-1.5 text-xs font-semibold text-slate-600">
                <Phone className="h-3.5 w-3.5" /> Teléfono de la base *
              </span>
              <input type="tel" value={basePhone} onChange={(event) => setBasePhone(event.target.value)} className={fieldCls} maxLength={30} required />
            </label>
            <label className="block">
              <span className="mb-1 flex items-center gap-1.5 text-xs font-semibold text-slate-600">
                <User className="h-3.5 w-3.5" /> Encargado *
              </span>
              <input value={manager} onChange={(event) => setManager(event.target.value)} className={fieldCls} maxLength={200} required />
            </label>
          </div>

          <label className="block">
            <span className="mb-1 flex items-center gap-1.5 text-xs font-semibold text-slate-600">
              <MapPin className="h-3.5 w-3.5" /> Zona
            </span>
            <input value={zone} onChange={(event) => setZone(event.target.value)} className={fieldCls} maxLength={200} />
          </label>

          <p className="rounded-lg bg-slate-50 px-3 py-2 text-xs text-slate-600">
            Provincia: <span className="font-semibold">{base.province}</span>
          </p>

          {error && <p className="rounded-lg bg-red-50 px-3 py-2 text-sm text-red-700" role="alert">{error}</p>}

          <div className="flex justify-end gap-2 border-t border-slate-100 pt-4">
            <button type="button" onClick={onClose} disabled={saving} className="rounded-lg px-4 py-2 text-sm font-medium text-slate-600 hover:bg-slate-100 disabled:opacity-60">Cancelar</button>
            <button type="submit" disabled={saving} className="inline-flex items-center gap-2 rounded-lg bg-sky-600 px-4 py-2 text-sm font-semibold text-white hover:bg-sky-700 disabled:cursor-not-allowed disabled:opacity-60">
              {saving ? <Loader2 className="h-4 w-4 animate-spin" /> : <Save className="h-4 w-4" />}
              {saving ? 'Guardando...' : 'Guardar base'}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
}
