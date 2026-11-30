import '../models/ledger_model.dart';

List<LedgerModel> getDummyLedger() => [
  LedgerModel(
    reportId: 'LPJ-2026-0841',
    activityId: 'ACT-40172',
    type: 'Laporan dibuat',
    time: DateTime(2026, 11, 29, 8, 20),
    status: 'Tercatat (simulasi)',
    hash: 'b7f41c...9ea2',
  ),
  LedgerModel(
    reportId: 'LPJ-2026-0841',
    activityId: 'ACT-40173',
    type: 'Analisis bukti visual',
    time: DateTime(2026, 11, 29, 8, 21),
    status: 'Selesai (simulasi)',
    hash: '7c91ab...31fd',
  ),
  LedgerModel(
    reportId: 'LPJ-2026-0841',
    activityId: 'ACT-40179',
    type: 'Voting komunitas',
    time: DateTime(2026, 11, 29, 10, 05),
    status: 'Berlangsung',
    hash: '24db08...a6c1',
  ),
  LedgerModel(
    reportId: 'LPJ-2026-0818',
    activityId: 'ACT-39822',
    type: 'Klaim penyelesaian',
    time: DateTime(2026, 11, 27, 10, 12),
    status: 'Tercatat',
    hash: 'c0ae54...18be',
  ),
  LedgerModel(
    reportId: 'LPJ-2026-0818',
    activityId: 'ACT-39831',
    type: 'Konfirmasi penyelesaian',
    time: DateTime(2026, 11, 27, 12, 40),
    status: 'Selesai',
    hash: '91fd2b...cd04',
  ),
];
