// import 'dart:convert';

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';

// class webRtcScreen extends StatefulWidget
// {
//   @override
//   State<StatefulWidget> createState() {
//     // TODO: implement createState
//     return _webRtcScreen();
//   }
  
// }
// class _webRtcScreen extends State<webRtcScreen>{
//   final localRender=new RTCVideoRenderer();
//   final remoteRenderer=new RTCVideoRenderer();
//   RTCPeerConnection peerConnection;
//   MediaStream localStream;

// getUserMedia()
// async {
//   final Map<String,dynamic> mediaConstraints={
// "audio":"false",
// "video":{
//   "facingMode":"user",
// }
//   };
//   MediaStream mediaStream=await navigator.getUserMedia(mediaConstraints);
//   localRender.srcObject=mediaStream;
// }
// @override
//   void dispose() {
//     // TODO: implement dispose
//     localRender.dispose();
//     remoteRenderer.dispose();
//     super.dispose();

//   }

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     initRenenders();
//     // getUserMedia();
//     _createPeerConnection().then((value){
//       peerConnection=value;
//     });
//   }
//   _createPeerConnection()
//   async {
//   Map<String,dynamic> configuration={
// "iceServer":[
//   {
//     "url":"stun:stun.l.google.com:19302"
//   }
// ]
//   };
//   final Map<String,dynamic> offerSdpconstraints={
//     "mandatory":{
//   "offertoReceiveAudio":"true",
//     "offertoReceiveVideo":"true",
// }
//   };
//   localStream=await getUserMedia();
//   RTCPeerConnection pc=await createPeerConnection(offerSdpconstraints);
//   pc.addStream(localStream);
//   pc.onIceCandidate=(e)
//   {
// if(e.candidate!=null)
// {
//   print(json.encode(
//     {
//       "candidate":e.candidate.toString(),
//       "sdpMid":e.sdpMid.toString(),
//       "sdpMlineIndex":e.sdpMlineIndex.toString()
//     }
//   ));
// }

//   };
//   pc.onConnectionState=(e){
//     print(e.toString());
//   };
//   pc.onAddStream=(stream)
//   {
//     print("add stream: ${stream.id}");
//     remoteRenderer.srcObject=stream;
//   };
//   }
//   initRenenders()async
//   {
//   await  localRender.initialize();
//   }
//   var width,height;
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(
//       body: Container(
//         width: width,
//         height: height,
//               child: Stack(
//           children: [
//             Positioned(
           
//               child:Container(
//               child: RTCVideoView(localRender),
//             ), ),
//               Positioned(
//            right: width*.04,
//            top: height*.06,
//               child:Container(
//                 width: width*.4,
//                 height: height*.3,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(width*.03)
//                 ),
//               child: RTCVideoView(localRender),
//             ), ),
          
//           ],
//         ),
//       ),
//     );
//   }

// }