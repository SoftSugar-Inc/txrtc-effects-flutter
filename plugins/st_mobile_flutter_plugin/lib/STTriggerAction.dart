import 'dart:ffi';

class STTriggerAction{
  //人脸动作
  static var ST_MOBILE_EYE_BLINK = 0x00000002;            ///< 眨眼
  static var ST_MOBILE_MOUTH_AH = 0x00000004;             ///< 嘴巴大张
  static var ST_MOBILE_HEAD_YAW = 0x00000008;             ///< 摇头
  static var ST_MOBILE_HEAD_PITCH = 0x00000010;           ///< 点头
  static var ST_MOBILE_BROW_JUMP = 0x00000020;            ///< 眉毛挑动（该检测耗时较长，请在需要时开启）
  static var ST_MOBILE_FACE_LIPS_UPWARD = 0x00000040;     ///< 嘴角上扬
  static var ST_MOBILE_FACE_LIPS_POUTED = 0x00000080;     ///< 嘟嘴

  //手势动作
  static var ST_MOBILE_HAND_DETECT = 0x00000100;          ///< 检测手
  static var ST_MOBILE_HAND_OK = 0x00000200;              ///< OK手势
  static var ST_MOBILE_HAND_SCISSOR = 0x00000400;         ///< 剪刀手
  static var ST_MOBILE_HAND_GOOD = 0x00000800;            ///< 大拇哥 2048
  static var ST_MOBILE_HAND_PALM = 0x00001000;            ///< 手掌 4096
  static var ST_MOBILE_HAND_PISTOL = 0x00002000;          ///< 手枪手势
  static var ST_MOBILE_HAND_LOVE = 0x00004000;            ///< 爱心手势 16384
  static var ST_MOBILE_HAND_HOLDUP = 0x00008000;          ///< 托手手势 32768
  static var ST_MOBILE_HAND_CONGRATULATE = 0x00020000;    ///< 恭贺（抱拳） 131072
  static var ST_MOBILE_HAND_FINGER_HEART = 0x00040000;    ///< 单手比爱心 262144
  static var ST_MOBILE_HAND_FINGER_INDEX = 0x00100000;    ///< 食指指尖
  static var ST_MOBILE_HAND_FIST = 0x00200000;            ///< 拳头手势
  static var ST_MOBILE_HAND_666 = 0x00400000;             ///< 666
  static var ST_MOBILE_HAND_BLESS = 0x00800000;           ///< 双手合十
  static var ST_MOBILE_HAND_ILOVEYOU = 0x010000000000;   ///< 手势ILoveYou
  static var ST_MOBILE_HAND_SSH = 0x400000000000;        ///< 手势嘘（依赖于手势检测和106点检测）
  static var ST_MOBILE_HAND_THREE = 0x10000000000000;    ///< 三根手指
  static var ST_MOBILE_HAND_FOUR = 0x20000000000000;     ///< 四根手指
}