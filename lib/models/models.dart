class City {
  final String id;
  final String name;
  final String flag;
  final int objectCount;

  const City({
    required this.id,
    required this.name,
    required this.flag,
    required this.objectCount,
  });
}

class GateObject {
  final String id;
  final String name;
  final String icon;
  final int gateCount;

  const GateObject({
    required this.id,
    required this.name,
    required this.icon,
    required this.gateCount,
  });
}

class Gate {
  final String id;
  final String name;
  final String type; // 'gate' | 'barrier' | 'garage'
  final String address;

  const Gate({
    required this.id,
    required this.name,
    required this.type,
    required this.address,
  });
}

// ── Mock data ──────────────────────────────────────────────────────────────

final List<City> mockCities = [
  City(id: 'astana', name: 'Астана', flag: '🏙', objectCount: 3),
  City(id: 'makinsk', name: 'Макинск', flag: '🏘', objectCount: 2),
  City(id: 'shchuchinsk', name: 'Щучинск', flag: '🌲', objectCount: 4),
];

final Map<String, List<GateObject>> mockObjects = {
  'astana': [
    GateObject(id: 'office', name: 'Офис', icon: '🏢', gateCount: 3),
    GateObject(id: 'cottage', name: 'Коттедж', icon: '🏡', gateCount: 2),
    GateObject(id: 'warehouse', name: 'Склад', icon: '🏭', gateCount: 1),
  ],
  'makinsk': [
    GateObject(id: 'office2', name: 'Офис', icon: '🏢', gateCount: 1),
    GateObject(id: 'parking', name: 'Парковка', icon: '🅿️', gateCount: 2),
  ],
  'shchuchinsk': [
    GateObject(id: 'base', name: 'База', icon: '🏗', gateCount: 2),
    GateObject(id: 'resort', name: 'Санаторий', icon: '🏨', gateCount: 3),
    GateObject(id: 'garage3', name: 'Гаражи', icon: '🏎', gateCount: 4),
    GateObject(id: 'market', name: 'Рынок', icon: '🛒', gateCount: 1),
  ],
};

final Map<String, List<Gate>> mockGates = {
  'office': [
    Gate(id: 'g1', name: 'Ворота №1', type: 'gate', address: 'Главный въезд'),
    Gate(id: 'g2', name: 'Ворота №2', type: 'gate', address: 'Задний въезд'),
    Gate(id: 'g3', name: 'Шлагбаум', type: 'barrier', address: 'Парковка'),
  ],
  'cottage': [
    Gate(id: 'g4', name: 'Ворота', type: 'gate', address: 'Основной въезд'),
    Gate(id: 'g5', name: 'Гараж', type: 'garage', address: 'Левое крыло'),
  ],
  'warehouse': [
    Gate(id: 'g6', name: 'Ворота №1', type: 'gate', address: 'Въезд для грузовых'),
  ],
};
