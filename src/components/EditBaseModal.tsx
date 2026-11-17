import { useEffect, useRef, useState } from 'react';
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

type AutoSaveStatus = 'idle' | 'pending' | 'saving' | 'saved' | 'error';

export function EditBaseModal({ base, token, onClose, onSaved }: Props) {
  const [baseName, setBaseName] = useState('');
  const [basePhone, setBasePhone] = useState('');
  const [manager, setManager] = useState('');
  const [zone, setZone] = useState('');
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [autoSaveStatus, setAutoSaveStatus] = useState<AutoSaveStatus>('idle');
  const [autoSaveError, setAutoSaveError] = useState<string | null>(null);
  const [loadedBaseKey, setLoadedBaseKey] = useState<string | null>(null);
  const lastSavedNamePhone = useRef<{ key: string; baseName: string; basePhone: string } | null>(null);
  const draftBase = useRef({
    key: '',
    baseName: '',
    basePhone: '',
    manager: '',
    zone: '',
  });
  const autoSaveQueue = useRef(Promise.resolve());
  const baseRef = useRef(base);
  const onSavedRef = useRef(onSaved);
  onSavedRef.current = onSaved;

  useEffect(() => {
    if (!base) return;
    baseRef.current = base;
    setBaseName(base.baseName);
    setBasePhone(base.basePhone);
    setManager(base.manager);
    setZone(base.zone);
    setError(null);
    const key = `${base.currentCompany}|${base.province}`;
    lastSavedNamePhone.current = { key, baseName: base.baseName, basePhone: base.basePhone };
    draftBase.current = {
      key,
      baseName: base.baseName,
      basePhone: base.basePhone,
      manager: base.manager,
      zone: base.zone,
    };
    setLoadedBaseKey(key);
    setAutoSaveStatus('idle');
    setAutoSaveError(null);
  }, [base]);

  const baseKey = base ? `${base.currentCompany}|${base.province}` : '';
  draftBase.current = { key: baseKey, baseName, basePhone, manager, zone };

  useEffect(() => {
    if (!base || loadedBaseKey !== baseKey) return undefined;
    const saved = lastSavedNamePhone.current;
    if (!saved || saved.key !== baseKey) return undefined;

    const draft = { ...draftBase.current };
    if (draft.baseName.trim() === saved.baseName && draft.basePhone.trim() === saved.basePhone) {
      return undefined;
    }

    setAutoSaveStatus('pending');
    setAutoSaveError(null);
    const timeout = window.setTimeout(() => {
      const snapshot = { ...draftBase.current };
      const save = autoSaveQueue.current.then(async () => {
        const latestSaved = lastSavedNamePhone.current;
        const currentBase = baseRef.current;
        if (!latestSaved || latestSaved.key !== snapshot.key || !currentBase) return;

        const nextBaseName = snapshot.baseName.trim();
        const nextBasePhone = formatPhone(snapshot.basePhone);
        if (!nextBaseName || !nextBasePhone || !snapshot.manager.trim()) {
          setAutoSaveError(
            !nextBaseName
              ? 'El nombre de la base es obligatorio.'
              : !nextBasePhone
                ? 'El teléfono de la base debe tener 7 u 8 dígitos.'
                : 'El encargado es obligatorio.',
          );
          setAutoSaveStatus('error');
          return;
        }

        if (
          nextBaseName === latestSaved.baseName
          && nextBasePhone === latestSaved.basePhone
        ) {
          setAutoSaveStatus('saved');
          return;
        }

        setAutoSaveStatus('saving');
        try {
          await apiRequest('/bases', {
            method: 'PATCH',
            token,
            body: {
              currentCompany: currentBase.currentCompany,
              currentBasePhone: currentBase.currentBasePhone,
              province: currentBase.province,
              baseName: nextBaseName,
              basePhone: nextBasePhone,
              manager: snapshot.manager.trim(),
              zone: snapshot.zone.trim(),
            },
          });
          lastSavedNamePhone.current = {
            key: snapshot.key,
            baseName: nextBaseName,
            basePhone: nextBasePhone,
          };
          baseRef.current = {
            ...currentBase,
            currentCompany: `${nextBaseName} ${nextBasePhone}`,
            currentBasePhone: nextBasePhone,
            baseName: nextBaseName,
            basePhone: nextBasePhone,
          };
          onSavedRef.current();
          const currentDraft = draftBase.current;
          setAutoSaveStatus(
            currentDraft.key === snapshot.key
              && currentDraft.baseName.trim() === nextBaseName
              && formatPhone(currentDraft.basePhone) === nextBasePhone
              ? 'saved'
              : 'pending',
          );
        } catch (requestError) {
          setAutoSaveError(
            requestError instanceof Error
              ? requestError.message
              : 'No se pudo guardar el nombre o teléfono en Supabase.',
          );
          setAutoSaveStatus('error');
        }
      });
      autoSaveQueue.current = save.catch((requestError: unknown) => {
        setAutoSaveError(
          requestError instanceof Error
            ? requestError.message
            : 'No se pudo guardar el nombre o teléfono en Supabase.',
        );
        setAutoSaveStatus('error');
      });
    }, 600);

    return () => window.clearTimeout(timeout);
  }, [baseKey, base, loadedBaseKey, baseName, basePhone, token]);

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
      const currentBase = baseRef.current ?? base;
      await apiRequest('/bases', {
        method: 'PATCH',
        token,
        body: {
          currentCompany: currentBase.currentCompany,
          currentBasePhone: currentBase.currentBasePhone,
          province: currentBase.province,
          baseName: baseName.trim(),
          basePhone: formattedPhone,
          manager: manager.trim(),
          zone: zone.trim(),
        },
      });
      lastSavedNamePhone.current = {
        key: baseKey,
        baseName: baseName.trim(),
        basePhone: formattedPhone,
      };
      baseRef.current = {
        ...currentBase,
        currentCompany: `${baseName.trim()} ${formattedPhone}`,
        currentBasePhone: formattedPhone,
        baseName: baseName.trim(),
        basePhone: formattedPhone,
      };
      await onSaved();
      onClose();
    } catch (requestError) {
      setError(requestError instanceof Error ? requestError.message : 'No se pudo actualizar la base.');
    } finally {
      setSaving(false);
    }
  };

  const fieldCls = 'w-full rounded-lg border border-slate-200 bg-white px-3 py-2 text-sm text-slate-700 placeholder:text-slate-400 focus:border-sky-400 focus:outline-none focus:ring-2 focus:ring-sky-100';
  const autoSaveBusy = autoSaveStatus === 'pending' || autoSaveStatus === 'saving';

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
          <button type="button" onClick={onClose} disabled={saving || autoSaveBusy} className="rounded-lg p-2 text-slate-400 transition-colors hover:bg-slate-100 disabled:opacity-60" aria-label="Cerrar">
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
          <p
            className={`text-xs ${
              autoSaveStatus === 'error' ? 'text-red-700' : 'text-slate-500'
            }`}
            role={autoSaveStatus === 'error' ? 'alert' : 'status'}
          >
            {autoSaveStatus === 'pending' && 'Guardado automático pendiente...'}
            {autoSaveStatus === 'saving' && 'Guardando nombre o teléfono en Supabase...'}
            {autoSaveStatus === 'saved' && 'Nombre y teléfono guardados en Supabase.'}
            {autoSaveStatus === 'error' && (autoSaveError ?? 'No se pudo guardar en Supabase.')}
            {autoSaveStatus === 'idle' && 'El nombre y el teléfono se guardan automáticamente al terminar de editarlos.'}
          </p>

          <div className="flex justify-end gap-2 border-t border-slate-100 pt-4">
            <button type="button" onClick={onClose} disabled={saving || autoSaveBusy} className="rounded-lg px-4 py-2 text-sm font-medium text-slate-600 hover:bg-slate-100 disabled:opacity-60">Cancelar</button>
            <button type="submit" disabled={saving || autoSaveBusy} className="inline-flex items-center gap-2 rounded-lg bg-sky-600 px-4 py-2 text-sm font-semibold text-white hover:bg-sky-700 disabled:cursor-not-allowed disabled:opacity-60">
              {saving ? <Loader2 className="h-4 w-4 animate-spin" /> : <Save className="h-4 w-4" />}
              {saving ? 'Guardando...' : 'Guardar base'}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
}
