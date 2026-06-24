/// \~chinese @brief 美颜类型
/// \~english @brief Beauty type
class STEffectBeautyType {
    // \~chinese 基础美颜 base
    // \~english Basic beauty
    static int EFFECT_BEAUTY_BASE_WHITTEN                      = 101;  ///< \~chinese 美白，[0,1.0], 默认值0.30, 0.0不做美白 \~english Whitening, [0,1.0], default value 0.30, 0.0 means no whitening
    static int EFFECT_BEAUTY_BASE_REDDEN                       = 102;  ///< \~chinese 红润, [0,1.0], 默认值0.36, 0.0不做红润 \~english Redden, [0,1.0], default value 0.36, 0.0 means no reddening
    static int EFFECT_BEAUTY_BASE_FACE_SMOOTH                  = 103;  ///< \~chinese 磨皮, [0,1.0], 默认值0.74, 0.0不做磨皮 \~english Face smoothing, [0,1.0], default value 0.74, 0.0 means no face smoothing

    // \~chinese 美形 reshape
    // \~english Beauty reshaping
    static int EFFECT_BEAUTY_RESHAPE_SHRINK_FACE               = 201;  ///< \~chinese 瘦脸, [0,1.0], 默认值0.11, 0.0不做瘦脸效果 \~english Face slimming, [0,1.0], default value 0.11, 0.0 means no face slimming effect
    static int EFFECT_BEAUTY_RESHAPE_ENLARGE_EYE               = 202;  ///< \~chinese 大眼, [0,1.0], 默认值0.13, 0.0不做大眼效果 \~english Eye enlargement, [0,1.0], default value 0.13, 0.0 means no eye enlargement effect
    static int EFFECT_BEAUTY_RESHAPE_SHRINK_JAW                = 203;  ///< \~chinese 小脸, [0,1.0], 默认值0.10, 0.0不做小脸效果 \~english Jaw slimming, [0,1.0], default value 0.10, 0.0 means no jaw slimming effect
    static int EFFECT_BEAUTY_RESHAPE_NARROW_FACE               = 204;  ///< \~chinese 窄脸, [0,1.0], 默认值0.0, 0.0不做窄脸 \~english Narrow face, [0,1.0], default value 0.0, 0.0 means no narrow face effect
    static int EFFECT_BEAUTY_RESHAPE_ROUND_EYE                 = 205;  ///< \~chinese 圆眼, [0,1.0], 默认值0.0, 0.0不做圆眼 \~english Round eyes, [0,1.0], default value 0.0, 0.0 means no round eyes effect

    // \~chinese 微整形 plastic
    // \~english Micro Plastic
    static int EFFECT_BEAUTY_PLASTIC_THINNER_HEAD              = 301;  ///< \~chinese 小头, [0, 1.0], 默认值0.0, 0.0不做小头效果 \~english Smaller head, [0, 1.0], default value 0.0, 0.0 means no smaller head effect
    static int EFFECT_BEAUTY_PLASTIC_THIN_FACE                 = 302;  ///< \~chinese 瘦脸型，[0,1.0], 默认值0.0, 0.0不做瘦脸型效果 \~english Thinner face shape, [0,1.0], default value 0.0, 0.0 means no thinner face shape effect
    static int EFFECT_BEAUTY_PLASTIC_CHIN_LENGTH               = 303;  ///< \~chinese 下巴，[-1, 1], 默认值为0.0，[-1, 0]为短下巴，[0, 1]为长下巴 \~english Chin length, [-1, 1], default value is 0.0, [-1, 0] means shorter chin, [0, 1] means longer chin
    static int EFFECT_BEAUTY_PLASTIC_HAIRLINE_HEIGHT           = 304;  ///< \~chinese 额头，[-1, 1], 默认值为0.0，[-1, 0]为低发际线，[0, 1]为高发际线 \~english Hairline height, [-1, 1], default value is 0.0, [-1, 0] means lower hairline, [0, 1] means higher hairline
    static int EFFECT_BEAUTY_PLASTIC_APPLE_MUSLE               = 305;  ///< \~chinese 苹果肌，[0, 1.0]，默认值为0.0，0.0不做苹果肌 \~english Apple muscle, [0, 1.0], default value is 0.0, 0.0 means no apple muscle effect
    static int EFFECT_BEAUTY_PLASTIC_NARROW_NOSE               = 306;  ///< \~chinese 瘦鼻翼，[0, 1.0], 默认值为0.0，0.0不做瘦鼻 \~english Narrow nose wings, [0, 1.0], default value is 0.0, 0.0 means no narrow nose wings effect
    static int EFFECT_BEAUTY_PLASTIC_NOSE_LENGTH               = 307;  ///< \~chinese 长鼻，[-1, 1], 默认值为0.0, [-1, 0]为短鼻，[0, 1]为长鼻 \~english Longer nose, [-1, 1], default value is 0.0, [-1, 0] means shorter nose, [0, 1] means longer nose
    static int EFFECT_BEAUTY_PLASTIC_PROFILE_RHINOPLASTY       = 308;  ///< \~chinese 侧脸隆鼻，[0, 1.0]，默认值为0.0，0.0不做侧脸隆鼻效果 \~english Profile rhinoplasty, [0, 1.0], default value is 0.0, 0.0 means no profile rhinoplasty effect
    static int EFFECT_BEAUTY_PLASTIC_MOUTH_SIZE                = 309;  ///< \~chinese 嘴型，[-1, 1]，默认值为0.0，[-1, 0]为放大嘴巴，[0, 1]为缩小嘴巴 \~english Mouth shape, [-1, 1], default value is 0.0, [-1, 0] means larger mouth, [0, 1] means smaller mouth
    static int EFFECT_BEAUTY_PLASTIC_PHILTRUM_LENGTH           = 310;  ///< \~chinese 缩人中，[-1, 1], 默认值为0.0，[-1, 0]为长人中，[0, 1]为短人中 \~english Philtrum length, [-1, 1], default value is 0.0, [-1, 0] means longer philtrum, [0, 1] means shorter philtrum
    static int EFFECT_BEAUTY_PLASTIC_EYE_DISTANCE              = 311;  ///< \~chinese 眼距，[-1, 1]，默认值为0.0，[-1, 0]为减小眼距，[0, 1]为增加眼距 \~english Eye distance, [-1, 1], default value is 0.0, [-1, 0] means reducing eye distance, [0, 1] means increasing eye distance
    static int EFFECT_BEAUTY_PLASTIC_EYE_ANGLE                 = 312;  ///< \~chinese 眼睛角度，[-1, 1]，默认值为0.0，[-1, 0]为左眼逆时针旋转，[0, 1]为左眼顺时针旋转，右眼与左眼相对 \~english Eye angle, [-1, 1], default value is 0.0, [-1, 0] means rotating left eye counterclockwise, [0, 1] means rotating left eye clockwise, relative to right eye
    static int EFFECT_BEAUTY_PLASTIC_OPEN_CANTHUS              = 313;  ///< \~chinese 开眼角，[0, 1.0]，默认值为0.0， 0.0不做开眼角 \~english Eye opening, [0, 1.0], default value is 0.0, 0.0 means no eye opening effect
    static int EFFECT_BEAUTY_PLASTIC_BRIGHT_EYE                = 314;  ///< \~chinese 亮眼，[0, 1.0]，默认值为0.0，0.0不做亮眼 \~english Brighten eyes, [0, 1.0], default value is 0.0, 0.0 means no eye brightening effect
    static int EFFECT_BEAUTY_PLASTIC_REMOVE_DARK_CIRCLES       = 315;  ///< \~chinese 祛黑眼圈，[0, 1.0]，默认值为0.0，0.0不做去黑眼圈 \~english Remove dark circles, [0, 1.0], default value is 0.0, 0.0 means no dark circles removal effect
    static int EFFECT_BEAUTY_PLASTIC_REMOVE_NASOLABIAL_FOLDS   = 316;  ///< \~chinese 祛法令纹，[0, 1.0]，默认值为0.0，0.0不做去法令纹 \~english Remove nasolabial folds, [0, 1.0], default value is 0.0, 0.0 means no nasolabial folds removal effect
    static int EFFECT_BEAUTY_PLASTIC_WHITE_TEETH               = 317;  ///< \~chinese 白牙，[0, 1.0]，默认值为0.0，0.0不做白牙 \~english White teeth, [0, 1.0], default value is 0.0, 0.0 means no teeth whitening effect
    static int EFFECT_BEAUTY_PLASTIC_SHRINK_CHEEKBONE          = 318;  ///< \~chinese 瘦颧骨， [0, 1.0], 默认值0.0， 0.0不做瘦颧骨 \~english Shrink cheekbones, [0, 1.0], default value is 0.0, 0.0 means no cheekbone shrinking effect
    static int EFFECT_BEAUTY_PLASTIC_OPEN_EXTERNAL_CANTHUS     = 319;  ///< \~chinese 开外眼角比例，[0, 1.0]，默认值为0.0， 0.0不做开外眼角 \~english Open external canthus, [0, 1.0], default value is 0.0, 0.0 means no opening of the outer canthus effect
    static int EFFECT_BEAUTY_PLASTIC_SHRINK_JAWBONE            = 320;  ///< \~chinese 瘦下颔，[0, 1.0], 默认值0.0， 0.0不做瘦下颔 \~english Shrink jawbone, [0, 1.0], default value is 0.0, 0.0 means no jawbone shrinking effect
    static int EFFECT_BEAUTY_PLASTIC_SHRINK_ROUND_FACE         = 321;  ///< \~chinese 圆脸瘦脸，[0, 1.0], 默认值0.0， 0.0不做瘦脸 \~english Shrink round face, [0, 1.0], default value is 0.0, 0.0 means no face slimming effect for round face
    static int EFFECT_BEAUTY_PLASTIC_SHRINK_LONG_FACE          = 322;  ///< \~chinese 长脸瘦脸，[0, 1.0], 默认值0.0， 0.0不做瘦脸 \~english Shrink long face, [0, 1.0], default value is 0.0, 0.0 means no face slimming effect for long face
    static int EFFECT_BEAUTY_PLASTIC_SHRINK_GODDESS_FACE       = 323;  ///< \~chinese 女神瘦脸，[0, 1.0], 默认值0.0， 0.0不做瘦脸 \~english Shrink goddess face, [0, 1.0], default value is 0.0, 0.0 means no face slimming effect for goddess face
    static int EFFECT_BEAUTY_PLASTIC_SHRINK_NATURAL_FACE       = 324;  ///< \~chinese 自然瘦脸，[0, 1.0], 默认值0.0， 0.0不做瘦脸 \~english Shrink natural face, [0, 1.0], default value is 0.0, 0.0 means no face slimming effect for natural face
    static int EFFECT_BEAUTY_PLASTIC_SHRINK_WHOLE_HEAD         = 325;  ///< \~chinese 整体缩放小头，[0, 1.0], 默认值0.0, 0.0不做整体缩放小头效果 \~english Shrink the whole head, [0, 1.0], default value is 0.0, 0.0 means no shrinking of the whole head effect
    static int EFFECT_BEAUTY_PLASTIC_EYE_HEIGHT                = 326;  ///< \~chinese 眼睛位置比例，[-1, 1]，默认值0.0, [-1, 0]向下移动眼睛，[0, 1]向上移动眼睛 \~english Eye position ratio, [-1, 1], default value is 0.0, [-1, 0] means moving eyes downward, [0, 1] means moving eyes upward
    static int EFFECT_BEAUTY_PLASTIC_MOUTH_CORNER              = 327;  ///< \~chinese 嘴角上移比例，[0, 1.0]，默认值0.0, 0.0不做嘴角调整 \~english Mouth corner lifting ratio, [0, 1.0], default value is 0.0, 0.0 means no mouth corner adjustment
    static int EFFECT_BEAUTY_PLASTIC_HAIRLINE                  = 328;  ///< \~chinese 新发际线高低比例，[-1, 1]，默认值0.0, [-1, 0]为低发际线，[0, 1]为高发际线 \~english Hairline height ratio, [-1, 1], default value is 0.0, [-1, 0] means lower hairline, [0, 1] means higher hairline

    // \~chinese 调整 tone
    // \~english Tone adjustment
    static int EFFECT_BEAUTY_TONE_CONTRAST                     = 601;  ///< \~chinese 对比度, [0,1.0], 默认值0.05, 0.0不做对比度处理 \~english Contrast, [0,1.0], default value 0.05, 0.0 means no contrast adjustment
    static int EFFECT_BEAUTY_TONE_SATURATION                   = 602;  ///< \~chinese 饱和度, [0,1.0], 默认值0.10, 0.0不做饱和度处理 \~english Saturation, [0,1.0], default value 0.10, 0.0 means no saturation adjustment
    static int EFFECT_BEAUTY_TONE_SHARPEN                      = 603;  ///< \~chinese 锐化, [0, 1.0], 默认值0.0, 0.0不做锐化 \~english Sharpening, [0, 1.0], default value 0.0, 0.0 means no sharpening
    static int EFFECT_BEAUTY_TONE_CLEAR                        = 604;  ///< \~chinese 清晰度, 清晰强度, [0,1.0], 默认值0.0, 0.0不做清晰 \~english Clarity, clarity strength, [0,1.0], default value 0.0, 0.0 means no clarity adjustment
    static int EFFECT_BEAUTY_TONE_BOKEH                        = 605;  ///< \~chinese 背景虚化强度, [0,1.0], 默认值0.0, 0.0不做背景虚化 \~english Bokeh intensity, [0,1.0], default value 0.0, 0.0 means no bokeh effect
    static int EFFECT_BEAUTY_TONE_DENOISING                    = 606;  ///< \~chinese 去噪，[0, 1.0], 默认值0.0, 0.0不做去噪处理 \~english denoising intensity, [0, 1.0], default value 0.0 means off

    // \~chinese 美妆 makeup
    // \~english Makeup
    static int EFFECT_BEAUTY_MAKEUP_HAIR_DYE                   = 401;  ///< \~chinese 染发 \~english Hair dye
    static int EFFECT_BEAUTY_MAKEUP_LIP                        = 402;  ///< \~chinese 口红 \~english Lipstick
    static int EFFECT_BEAUTY_MAKEUP_CHEEK                      = 403;  ///< \~chinese 腮红 \~english Blush
    static int EFFECT_BEAUTY_MAKEUP_NOSE                       = 404;  ///< \~chinese 修容 \~english Nose contouring
    static int EFFECT_BEAUTY_MAKEUP_EYE_BROW                   = 405;  ///< \~chinese 眉毛 \~english Eyebrow
    static int EFFECT_BEAUTY_MAKEUP_EYE_SHADOW                 = 406;  ///< \~chinese 眼影 \~english Eyeshadow
    static int EFFECT_BEAUTY_MAKEUP_EYE_LINE                   = 407;  ///< \~chinese 眼线 \~english Eyeliner
    static int EFFECT_BEAUTY_MAKEUP_EYE_LASH                   = 408;  ///< \~chinese 眼睫毛 \~english Eyelash
    static int EFFECT_BEAUTY_MAKEUP_EYE_BALL                   = 409;  ///< \~chinese 美瞳 \~english Eye color
    static int EFFECT_BEAUTY_MAKEUP_PACKED                     = 410;  ///< \~chinese 打包的美妆素材，可能包含一到多个单独的美妆模块，与其他单独美妆可以同时存在 \~english Packed makeup material, may contain one or more individual makeup modules, can coexist with other individual makeups
    static int EFFECT_BEAUTY_MAKEUP_EYE_PAINTING               = 411;  ///< \~chinese 眼妆 \~english Eye painting

    static int EFFECT_BEAUTY_FILTER                            = 501;  ///< \~chinese 滤镜 \~english Filter

    // \~chinese 试妆 tryon
    // \~english Makeup tryon
    static int EFFECT_BEAUTY_TRYON_HAIR_COLOR                  = 701;  ///< \~chinese 染发，可设置的参数包括：颜色，强度，明暗度，高光 \~english Hair dye, configurable parameters include: color, intensity, brightness, highlight
    static int EFFECT_BEAUTY_TRYON_LIPSTICK                    = 702;  ///< \~chinese 口红，可设置的参数包括：颜色，强度，高光(特定材质：水润、闪烁、金属)，质地类型 \~english Lipstick, configurable parameters include: color, intensity, highlight (specific textures: moisturizing, shimmering, metallic), texture type
    static int EFFECT_BEAUTY_TRYON_LIPLINE                     = 703;  ///< \~chinese 唇线，可设置的参数包括：颜色，强度，唇线线宽 \~english Lip line, configurable parameters include: color, intensity, lip line width
    static int EFFECT_BEAUTY_TRYON_BLUSH                       = 704;  ///< \~chinese 腮红，可设置的参数包括：颜色，强度 \~english Blush, configurable parameters include: color, intensity
    static int EFFECT_BEAUTY_TRYON_BROW                        = 705;  ///< \~chinese 眉毛，可设置的参数包括：颜色，强度 \~english Eyebrow, configurable parameters include: color, intensity
    static int EFFECT_BEAUTY_TRYON_FOUNDATION                  = 706;  ///< \~chinese 粉底，可设置的参数包括：颜色，强度 \~english Foundation, configurable parameters include: color, intensity
    static int EFFECT_BEAUTY_TRYON_CONTOUR                     = 707;  ///< \~chinese 修容，可设置的参数包括：强度（整体），区域信息（区域id，颜色，强度） \~english Contouring, configurable parameters include: intensity (overall), area information (area id, color, intensity)
    static int EFFECT_BEAUTY_TRYON_EYESHADOW                   = 708;  ///< \~chinese 眼影，可设置的参数包括：强度（整体），区域信息（区域id，颜色，强度） \~english Eyeshadow, configurable parameters include: intensity (overall), area information (area id, color, intensity)
    static int EFFECT_BEAUTY_TRYON_EYELINER                    = 709;  ///< \~chinese 眼线，可设置的参数包括：强度（整体），区域信息（区域id，颜色，强度） \~english Eyeliner, configurable parameters include: intensity (overall), area information (area id, color, intensity)
    static int EFFECT_BEAUTY_TRYON_EYELASH                     = 710;  ///< \~chinese 眼睫毛，可设置的参数包括：颜色，强度 \~english Eyelash, configurable parameters include: color, intensity
    static int EFFECT_BEAUTY_TRYON_STAMPLINER                  = 711;  ///< \~chinese 眼印，可设置的参数包括：颜色，强度 \~english Eye stamp, configurable parameters include: color, intensity

    // \~chinese 3D 微整形
    // \~english 3D micro plastic
    static int EFFECT_BEAUTY_3D_MICRO_PLASTIC                  = 801;
}