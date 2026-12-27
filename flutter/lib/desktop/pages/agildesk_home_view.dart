import 'package:flutter/material.dart';

class AgilDeskHomeView extends StatefulWidget {
  final String localId;
  final String tempPassword;
  final String statusText;
  final ValueChanged<String> onConnectRemoteId;
  final VoidCallback onCopyPassword;
  final VoidCallback onRefreshPassword;

  const AgilDeskHomeView({
    super.key,
    required this.localId,
    required this.tempPassword,
    required this.statusText,
    required this.onConnectRemoteId,
    required this.onCopyPassword,
    required this.onRefreshPassword,
  });

  @override
  State<AgilDeskHomeView> createState() => _AgilDeskHomeViewState();
}

class _AgilDeskHomeViewState extends State<AgilDeskHomeView> {
  int _selectedNav = 0;
  final TextEditingController _remoteIdCtrl = TextEditingController();

  @override
  void dispose() {
    _remoteIdCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final navItems = [
      (Icons.home_rounded, 'Inicio'),
      (Icons.devices_rounded, 'Equipos'),
      (Icons.history_rounded, 'Sesiones'),
    ];

    return Container(
      color: const Color(0xFF070B14),
      child: Row(
        children: [
          Container(
            width: 76,
            color: const Color(0xFF0B1020),
            child: Column(
              children: [
                const SizedBox(height: 18),
                ...List.generate(navItems.length, (i) {
                  final active = _selectedNav == i;
                  return InkWell(
                    onTap: () => setState(() => _selectedNav = i),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        border: Border(
                          left: BorderSide(
                            color: active ? const Color(0xFF6366F1) : Colors.transparent,
                            width: 3,
                          ),
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            navItems[i].$1,
                            color: active ? Colors.white : const Color(0xFF94A3B8),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            navItems[i].$2,
                            style: TextStyle(
                              fontSize: 11,
                              color: active ? Colors.white : const Color(0xFF94A3B8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const Spacer(),
                const Icon(Icons.settings_outlined, color: Color(0xFF94A3B8)),
                const SizedBox(height: 6),
                const Text('Ajustes', style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8))),
                const SizedBox(height: 16),
              ],
            ),
          ),
          Container(
            width: 270,
            margin: const EdgeInsets.all(14),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1A2347), Color(0xFF0D1326)],
              ),
              border: Border.all(color: const Color(0xFF2B3863)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tu escritorio',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 22),
                const Text('ID', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13)),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF11182E),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFF29355C)),
                  ),
                  child: Text(
                    widget.localId,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Text('Contraseña', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF11182E),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFF29355C)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.tempPassword,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: widget.onCopyPassword,
                        icon: const Icon(Icons.copy_rounded, color: Color(0xFF94A3B8), size: 20),
                      ),
                      IconButton(
                        onPressed: widget.onRefreshPassword,
                        icon: const Icon(Icons.refresh_rounded, color: Color(0xFF94A3B8), size: 20),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF103B34),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFF10B981)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.circle, color: Color(0xFF34D399), size: 10),
                      const SizedBox(width: 8),
                      Text(
                        widget.statusText,
                        style: const TextStyle(color: Color(0xFF6EE7B7), fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 36, 28, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      'Conecta en segundos',
                      style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _remoteIdCtrl,
                          style: const TextStyle(color: Colors.white, fontSize: 18),
                          decoration: InputDecoration(
                            hintText: 'Ingresar ID remoto',
                            hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                            filled: true,
                            fillColor: const Color(0xFF13192B),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(22),
                              borderSide: const BorderSide(color: Color(0xFF2D3754)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(22),
                              borderSide: const BorderSide(color: Color(0xFF7C3AED), width: 1.5),
                            ),
                          ),
                          onSubmitted: widget.onConnectRemoteId,
                        ),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7C3AED),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 20),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        ),
                        onPressed: () => widget.onConnectRemoteId(_remoteIdCtrl.text.trim()),
                        child: const Text('Conectar ahora', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 36),
                  const Row(
                    children: [
                      Expanded(child: _DeviceCard(name: 'PC-Recepcion', ping: '14 ms', kind: 0)),
                      SizedBox(width: 18),
                      Expanded(child: _DeviceCard(name: 'Laptop-Ventas', ping: '14 ms', kind: 1)),
                      SizedBox(width: 18),
                      Expanded(child: _DeviceCard(name: 'Servidor-Local', ping: '14 ms', kind: 2)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DeviceCard extends StatelessWidget {
  final String name;
  final String ping;
  final int kind;

  const _DeviceCard({required this.name, required this.ping, required this.kind});

  @override
  Widget build(BuildContext context) {
    final gradients = [
      const [Color(0xFF6366F1), Color(0xFFFB7185)],
      const [Color(0xFFF59E0B), Color(0xFF38BDF8)],
      const [Color(0xFF3B82F6), Color(0xFFA855F7)],
    ];
    final icon = kind == 0
        ? Icons.desktop_windows_rounded
        : kind == 1
            ? Icons.laptop_mac_rounded
            : Icons.dns_rounded;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF101627),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF25304D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(colors: gradients[kind % gradients.length]),
            ),
            child: Center(child: Icon(icon, color: Colors.white, size: 54)),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.circle, color: Color(0xFF34D399), size: 9),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F2929),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(ping, style: const TextStyle(color: Color(0xFF2DD4BF), fontSize: 12)),
              ),
              const Spacer(),
              const Icon(Icons.desktop_windows_outlined, color: Color(0xFF94A3B8), size: 18),
              const SizedBox(width: 10),
              const Icon(Icons.refresh_rounded, color: Color(0xFF94A3B8), size: 18),
            ],
          ),
        ],
      ),
    );
  }
}
