import 'package:flutter/material.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar:AppBar(title:const Text('TURF KEY SYSTEM')),
    body:ListView(padding:const EdgeInsets.all(16),children:[
      Card(child:Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Text('EQUIPAMENTO',style:TextStyle(fontWeight:FontWeight.bold)),
        const SizedBox(height:12),
        const Row(children:[Icon(Icons.memory,size:38,color:Color(0xFF38BDF8)),SizedBox(width:12),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('TKS-S3',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold)),Text('ESP32-S3 · Bluetooth LE')])]),
        const SizedBox(height:14),
        const Chip(label:Text('DEMONSTRAÇÃO · DESCONECTADO')),
        OutlinedButton.icon(onPressed:()=>showDialog<void>(context:context,builder:(_)=>AlertDialog(title:const Text('BLE'),content:const Text('A conexão será validada com o ESP32-S3 físico.'),actions:[TextButton(onPressed:()=>Navigator.pop(context),child:const Text('Fechar'))])),icon:const Icon(Icons.bluetooth_searching),label:const Text('Preparar conexão')),
      ]))),
      GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,childAspectRatio:1.25,children:const [
        _Tile(Icons.storage,'Banco de dados','Local · v1.0.0'),
        _Tile(Icons.system_update,'Atualizações','GitHub'),
        _Tile(Icons.monitor_heart,'Diagnóstico','Estado do sistema'),
        _Tile(Icons.settings,'Configurações','Preferências'),
      ]),
    ]),
  );
}
class _Tile extends StatelessWidget {
  const _Tile(this.icon,this.title,this.subtitle);
  final IconData icon; final String title; final String subtitle;
  @override
  Widget build(BuildContext context)=>Card(child:Padding(padding:const EdgeInsets.all(14),child:Column(mainAxisAlignment:MainAxisAlignment.center,crossAxisAlignment:CrossAxisAlignment.start,children:[Icon(icon,color:const Color(0xFF38BDF8)),const SizedBox(height:8),Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),Text(subtitle,style:const TextStyle(color:Colors.white54,fontSize:12))])));
}
