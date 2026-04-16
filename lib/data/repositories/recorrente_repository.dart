import '../../core/services/supabase_service.dart';
import '../models/recorrente_model.dart';

class RecorrenteRepository {
  final _db = SupabaseService.client;

  Future<List<RecorrenteModel>> listarRecorrentes() async {
    final data = await _db
        .from('recorrentes')
        .select()
        .eq('ativo', true)
        .order('dia_vencimento');
    return (data as List).map((e) => RecorrenteModel.fromJson(e)).toList();
  }
}
