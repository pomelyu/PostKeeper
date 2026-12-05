// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get navHome => '首頁';

  @override
  String get navKeeper => '收藏';

  @override
  String get navMap => '地圖';

  @override
  String get navUser => '使用者';

  @override
  String get textCommingSoon => '尚未推出';

  @override
  String get settingsLanguage => '語言';

  @override
  String get mainTitle => '我的明信片';

  @override
  String get mainAddPostcard => '掃描明信片';

  @override
  String get mainRecentlyReceived => '最近收到';

  @override
  String get mainRecentlySent => '最近寄出';

  @override
  String get mainNoPostcards => '尚無資料';

  @override
  String get postcardTitle => '明信片';

  @override
  String get locationPickerTitle => '選取地點';

  @override
  String get locationPickerSearch => '搜尋地名或地址';

  @override
  String get locationPickerConfirm => '確認地點';

  @override
  String get locationPickerError => '無法取得地點，請重新搜尋或選取。';

  @override
  String get locationPickerNoResults => '沒有符合的地點';

  @override
  String get postcardEditLandscape => '橫式';

  @override
  String get postcardEditPortrait => '直式';

  @override
  String get postcardEditSwitchPortrait => '切換為直式';

  @override
  String get postcardEditSwitchLandscape => '切換為橫式';

  @override
  String get postcardEditRemoveImage => '移除圖片';

  @override
  String get postcardEditImagesTitle => '明信片圖片';

  @override
  String get postcardEditDetailsTitle => '明信片資料';

  @override
  String get postcardEditImagesStep => '圖片';

  @override
  String get postcardEditDetailsStep => '資料';

  @override
  String get postcardEditAddSenderAddressTitle => '加入寄件人地址';

  @override
  String get postcardEditAddRecipientAddressTitle => '加入收件人地址';

  @override
  String postcardEditAddAddressMessage(String name, String location) {
    return '要將「$location」加入「$name」的地址列表嗎？';
  }

  @override
  String get postcardEditAddressNo => '不加入';

  @override
  String get postcardEditAddressYes => '加入';

  @override
  String get postcardEditAmbiguousPerson => '有多位聯絡人使用此姓名，請從列表選擇。';

  @override
  String get postcardEditSaveError => '無法儲存明信片，請再試一次。';

  @override
  String get postcardEditSave => '儲存';

  @override
  String get postcardEditReplaceImage => '取代圖片';

  @override
  String get postcardEditReplaceImageMessage => '已有圖片，是否以選取的新圖片取代？';

  @override
  String get postcardEditImageError => '無法開啟或載入圖片，請檢查相機或相簿權限後再試。';

  @override
  String get postcardEditCamera => '拍照';

  @override
  String get postcardEditGallery => '相簿';

  @override
  String get postcardEditTitleLabel => '標題';

  @override
  String get postcardEditSending => '寄件';

  @override
  String get postcardEditReceiving => '收件';

  @override
  String get postcardEditNotes => '備註';

  @override
  String get postcardEditNext => '下一步';

  @override
  String get geoUnknown => '未知';

  @override
  String get geoAfrica => '非洲';

  @override
  String get geoAmericas => '美洲';

  @override
  String get geoAsia => '亞洲';

  @override
  String get geoEurope => '歐洲';

  @override
  String get geoOceania => '大洋洲';

  @override
  String get geoEasternAfrica => '東部非洲';

  @override
  String get geoMiddleAfrica => '中部非洲';

  @override
  String get geoNorthernAfrica => '北部非洲';

  @override
  String get geoSouthernAfrica => '南部非洲';

  @override
  String get geoWesternAfrica => '西部非洲';

  @override
  String get geoCaribbean => '加勒比地區';

  @override
  String get geoCentralAmerica => '中美洲';

  @override
  String get geoSouthAmerica => '南美洲';

  @override
  String get geoNorthernAmerica => '北美地區';

  @override
  String get geoCentralAsia => '中亞';

  @override
  String get geoEasternAsia => '東亞';

  @override
  String get geoSouthernAsia => '南亞';

  @override
  String get geoSouthEasternAsia => '東南亞';

  @override
  String get geoWesternAsia => '西亞';

  @override
  String get geoEasternEurope => '東歐';

  @override
  String get geoNorthernEurope => '北歐';

  @override
  String get geoSouthernEurope => '南歐';

  @override
  String get geoWesternEurope => '西歐';

  @override
  String get geoAustraliaNewZealand => '澳洲和紐西蘭';

  @override
  String get geoMelanesia => '美拉尼西亞';

  @override
  String get geoMicronesia => '密克羅尼西亞';

  @override
  String get geoPolynesia => '玻里尼西亞';

  @override
  String get keeperTitle => '我的收藏';

  @override
  String get keeperSearch => '搜尋收藏';

  @override
  String get keeperRegion => '地區';

  @override
  String get keeperYear => '年份';

  @override
  String get keeperCollections => '收藏夾';

  @override
  String get favoriteSaveError => '無法儲存最愛狀態，請再試一次。';

  @override
  String get keeperFavorite => '我的最愛';

  @override
  String get keeperReceived => '我收到的';

  @override
  String get keeperSent => '我寄出的';

  @override
  String keeperCount(int count) {
    return '$count 張';
  }

  @override
  String get mapAllCountries => '全部國家';

  @override
  String get countryAD => '安道爾';

  @override
  String get countryAE => '阿拉伯聯合大公國';

  @override
  String get countryAF => '阿富汗';

  @override
  String get countryAG => '安地卡及巴布達';

  @override
  String get countryAI => '安奎拉';

  @override
  String get countryAL => '阿爾巴尼亞';

  @override
  String get countryAM => '亞美尼亞';

  @override
  String get countryAO => '安哥拉';

  @override
  String get countryAQ => '南極洲';

  @override
  String get countryAR => '阿根廷';

  @override
  String get countryAS => '美屬薩摩亞';

  @override
  String get countryAT => '奧地利';

  @override
  String get countryAU => '澳洲';

  @override
  String get countryAW => '荷屬阿魯巴';

  @override
  String get countryAX => '奧蘭群島';

  @override
  String get countryAZ => '亞塞拜然';

  @override
  String get countryBA => '波士尼亞與赫塞哥維納';

  @override
  String get countryBB => '巴貝多';

  @override
  String get countryBD => '孟加拉';

  @override
  String get countryBE => '比利時';

  @override
  String get countryBF => '布吉納法索';

  @override
  String get countryBG => '保加利亞';

  @override
  String get countryBH => '巴林';

  @override
  String get countryBI => '蒲隆地';

  @override
  String get countryBJ => '貝南';

  @override
  String get countryBL => '聖巴瑟米';

  @override
  String get countryBM => '百慕達';

  @override
  String get countryBN => '汶萊';

  @override
  String get countryBO => '玻利維亞';

  @override
  String get countryBQ => '荷蘭加勒比區';

  @override
  String get countryBR => '巴西';

  @override
  String get countryBS => '巴哈馬';

  @override
  String get countryBT => '不丹';

  @override
  String get countryBV => '布威島';

  @override
  String get countryBW => '波札那';

  @override
  String get countryBY => '白俄羅斯';

  @override
  String get countryBZ => '貝里斯';

  @override
  String get countryCA => '加拿大';

  @override
  String get countryCC => '科克斯（基靈）群島';

  @override
  String get countryCD => '剛果（金夏沙）';

  @override
  String get countryCF => '中非共和國';

  @override
  String get countryCG => '剛果（布拉薩）';

  @override
  String get countryCH => '瑞士';

  @override
  String get countryCI => '象牙海岸';

  @override
  String get countryCK => '庫克群島';

  @override
  String get countryCL => '智利';

  @override
  String get countryCM => '喀麥隆';

  @override
  String get countryCN => '中國大陸';

  @override
  String get countryCO => '哥倫比亞';

  @override
  String get countryCR => '哥斯大黎加';

  @override
  String get countryCU => '古巴';

  @override
  String get countryCV => '維德角';

  @override
  String get countryCW => '庫拉索';

  @override
  String get countryCX => '聖誕島';

  @override
  String get countryCY => '賽普勒斯';

  @override
  String get countryCZ => '捷克';

  @override
  String get countryDE => '德國';

  @override
  String get countryDJ => '吉布地';

  @override
  String get countryDK => '丹麥';

  @override
  String get countryDM => '多米尼克';

  @override
  String get countryDO => '多明尼加共和國';

  @override
  String get countryDZ => '阿爾及利亞';

  @override
  String get countryEC => '厄瓜多';

  @override
  String get countryEE => '愛沙尼亞';

  @override
  String get countryEG => '埃及';

  @override
  String get countryEH => '西撒哈拉';

  @override
  String get countryER => '厄利垂亞';

  @override
  String get countryES => '西班牙';

  @override
  String get countryET => '衣索比亞';

  @override
  String get countryFI => '芬蘭';

  @override
  String get countryFJ => '斐濟';

  @override
  String get countryFK => '福克蘭群島';

  @override
  String get countryFM => '密克羅尼西亞';

  @override
  String get countryFO => '法羅群島';

  @override
  String get countryFR => '法國';

  @override
  String get countryGA => '加彭';

  @override
  String get countryGB => '英國';

  @override
  String get countryGD => '格瑞那達';

  @override
  String get countryGE => '喬治亞';

  @override
  String get countryGF => '法屬圭亞那';

  @override
  String get countryGG => '根息';

  @override
  String get countryGH => '迦納';

  @override
  String get countryGI => '直布羅陀';

  @override
  String get countryGL => '格陵蘭';

  @override
  String get countryGM => '甘比亞';

  @override
  String get countryGN => '幾內亞';

  @override
  String get countryGP => '瓜地洛普';

  @override
  String get countryGQ => '赤道幾內亞';

  @override
  String get countryGR => '希臘';

  @override
  String get countryGS => '南喬治亞與南三明治群島';

  @override
  String get countryGT => '瓜地馬拉';

  @override
  String get countryGU => '關島';

  @override
  String get countryGW => '幾內亞比索';

  @override
  String get countryGY => '蓋亞那';

  @override
  String get countryHK => '香港';

  @override
  String get countryHM => '赫德島及麥唐納群島';

  @override
  String get countryHN => '宏都拉斯';

  @override
  String get countryHR => '克羅埃西亞';

  @override
  String get countryHT => '海地';

  @override
  String get countryHU => '匈牙利';

  @override
  String get countryID => '印尼';

  @override
  String get countryIE => '愛爾蘭';

  @override
  String get countryIL => '以色列';

  @override
  String get countryIM => '曼島';

  @override
  String get countryIN => '印度';

  @override
  String get countryIO => '查戈斯群島';

  @override
  String get countryIQ => '伊拉克';

  @override
  String get countryIR => '伊朗';

  @override
  String get countryIS => '冰島';

  @override
  String get countryIT => '義大利';

  @override
  String get countryJE => '澤西島';

  @override
  String get countryJM => '牙買加';

  @override
  String get countryJO => '約旦';

  @override
  String get countryJP => '日本';

  @override
  String get countryKE => '肯亞';

  @override
  String get countryKG => '吉爾吉斯';

  @override
  String get countryKH => '柬埔寨';

  @override
  String get countryKI => '吉里巴斯';

  @override
  String get countryKM => '葛摩';

  @override
  String get countryKN => '聖克里斯多福及尼維斯';

  @override
  String get countryKP => '北韓';

  @override
  String get countryKR => '南韓';

  @override
  String get countryKW => '科威特';

  @override
  String get countryKY => '開曼群島';

  @override
  String get countryKZ => '哈薩克';

  @override
  String get countryLA => '寮國';

  @override
  String get countryLB => '黎巴嫩';

  @override
  String get countryLC => '聖露西亞';

  @override
  String get countryLI => '列支敦斯登';

  @override
  String get countryLK => '斯里蘭卡';

  @override
  String get countryLR => '賴比瑞亞';

  @override
  String get countryLS => '賴索托';

  @override
  String get countryLT => '立陶宛';

  @override
  String get countryLU => '盧森堡';

  @override
  String get countryLV => '拉脫維亞';

  @override
  String get countryLY => '利比亞';

  @override
  String get countryMA => '摩洛哥';

  @override
  String get countryMC => '摩納哥';

  @override
  String get countryMD => '摩爾多瓦';

  @override
  String get countryME => '蒙特內哥羅';

  @override
  String get countryMF => '法屬聖馬丁';

  @override
  String get countryMG => '馬達加斯加';

  @override
  String get countryMH => '馬紹爾群島';

  @override
  String get countryMK => '北馬其頓';

  @override
  String get countryML => '馬利';

  @override
  String get countryMM => '緬甸';

  @override
  String get countryMN => '蒙古';

  @override
  String get countryMO => '澳門';

  @override
  String get countryMP => '北馬利安納群島';

  @override
  String get countryMQ => '馬丁尼克';

  @override
  String get countryMR => '茅利塔尼亞';

  @override
  String get countryMS => '蒙哲臘';

  @override
  String get countryMT => '馬爾他';

  @override
  String get countryMU => '模里西斯';

  @override
  String get countryMV => '馬爾地夫';

  @override
  String get countryMW => '馬拉威';

  @override
  String get countryMX => '墨西哥';

  @override
  String get countryMY => '馬來西亞';

  @override
  String get countryMZ => '莫三比克';

  @override
  String get countryNA => '納米比亞';

  @override
  String get countryNC => '新喀里多尼亞';

  @override
  String get countryNE => '尼日';

  @override
  String get countryNF => '諾福克島';

  @override
  String get countryNG => '奈及利亞';

  @override
  String get countryNI => '尼加拉瓜';

  @override
  String get countryNL => '荷蘭';

  @override
  String get countryNO => '挪威';

  @override
  String get countryNP => '尼泊爾';

  @override
  String get countryNR => '諾魯';

  @override
  String get countryNU => '紐埃島';

  @override
  String get countryNZ => '紐西蘭';

  @override
  String get countryOM => '阿曼';

  @override
  String get countryPA => '巴拿馬';

  @override
  String get countryPE => '秘魯';

  @override
  String get countryPF => '法屬玻里尼西亞';

  @override
  String get countryPG => '巴布亞紐幾內亞';

  @override
  String get countryPH => '菲律賓';

  @override
  String get countryPK => '巴基斯坦';

  @override
  String get countryPL => '波蘭';

  @override
  String get countryPM => '聖皮埃與密克隆群島';

  @override
  String get countryPN => '皮特肯群島';

  @override
  String get countryPR => '波多黎各';

  @override
  String get countryPS => '巴勒斯坦自治區';

  @override
  String get countryPT => '葡萄牙';

  @override
  String get countryPW => '帛琉';

  @override
  String get countryPY => '巴拉圭';

  @override
  String get countryQA => '卡達';

  @override
  String get countryRE => '留尼旺';

  @override
  String get countryRO => '羅馬尼亞';

  @override
  String get countryRS => '塞爾維亞';

  @override
  String get countryRU => '俄羅斯';

  @override
  String get countryRW => '盧安達';

  @override
  String get countrySA => '沙烏地阿拉伯';

  @override
  String get countrySB => '索羅門群島';

  @override
  String get countrySC => '塞席爾';

  @override
  String get countrySD => '蘇丹';

  @override
  String get countrySE => '瑞典';

  @override
  String get countrySG => '新加坡';

  @override
  String get countrySH => '聖赫勒拿島';

  @override
  String get countrySI => '斯洛維尼亞';

  @override
  String get countrySJ => '挪威屬斯瓦巴及尖棉';

  @override
  String get countrySK => '斯洛伐克';

  @override
  String get countrySL => '獅子山共和國';

  @override
  String get countrySM => '聖馬利諾';

  @override
  String get countrySN => '塞內加爾';

  @override
  String get countrySO => '索馬利亞';

  @override
  String get countrySR => '蘇利南';

  @override
  String get countrySS => '南蘇丹';

  @override
  String get countryST => '聖多美普林西比';

  @override
  String get countrySV => '薩爾瓦多';

  @override
  String get countrySX => '荷屬聖馬丁';

  @override
  String get countrySY => '敘利亞';

  @override
  String get countrySZ => '史瓦帝尼';

  @override
  String get countryTC => '土克斯及開科斯群島';

  @override
  String get countryTD => '查德';

  @override
  String get countryTF => '法屬南部屬地';

  @override
  String get countryTG => '多哥';

  @override
  String get countryTH => '泰國';

  @override
  String get countryTJ => '塔吉克';

  @override
  String get countryTK => '托克勞群島';

  @override
  String get countryTL => '東帝汶';

  @override
  String get countryTM => '土庫曼';

  @override
  String get countryTN => '突尼西亞';

  @override
  String get countryTO => '東加';

  @override
  String get countryTR => '土耳其';

  @override
  String get countryTT => '千里達及托巴哥';

  @override
  String get countryTV => '吐瓦魯';

  @override
  String get countryTW => '台灣';

  @override
  String get countryTZ => '坦尚尼亞';

  @override
  String get countryUA => '烏克蘭';

  @override
  String get countryUG => '烏干達';

  @override
  String get countryUM => '美國本土外小島嶼';

  @override
  String get countryUS => '美國';

  @override
  String get countryUY => '烏拉圭';

  @override
  String get countryUZ => '烏茲別克';

  @override
  String get countryVA => '梵蒂岡';

  @override
  String get countryVC => '聖文森及格瑞那丁';

  @override
  String get countryVE => '委內瑞拉';

  @override
  String get countryVG => '英屬維京群島';

  @override
  String get countryVI => '美屬維京群島';

  @override
  String get countryVN => '越南';

  @override
  String get countryVU => '萬那杜';

  @override
  String get countryWF => '瓦利斯群島和富圖那群島';

  @override
  String get countryWS => '薩摩亞';

  @override
  String get countryYE => '葉門';

  @override
  String get countryYT => '馬約特島';

  @override
  String get countryZA => '南非';

  @override
  String get countryZM => '尚比亞';

  @override
  String get countryZW => '辛巴威';

  @override
  String get userBackupRestore => '備份與還原';

  @override
  String get userContacts => '通訊錄';

  @override
  String get userHelp => '使用說明';

  @override
  String get userAbout => '關於 App';

  @override
  String get userPersonalInfo => '個人資訊';

  @override
  String get contactTitle => '聯絡人資訊';

  @override
  String get contactName => '名稱';

  @override
  String get contactAddresses => '地址清單';

  @override
  String get contactNoAddresses => '尚無地址';

  @override
  String get contactEmpty => '尚無聯絡人';

  @override
  String get contactLoadError => '無法載入聯絡人資訊';

  @override
  String get userPostcardCountLabel => '明信片';

  @override
  String get userLocationCountLabel => '寄件地';

  @override
  String userLocationAmount(int count) {
    return '$count 個';
  }

  @override
  String userPostcardAmount(int count) {
    return '$count 張';
  }

  @override
  String get postcardFront => '正面';

  @override
  String get postcardBack => '背面';

  @override
  String get contactCancel => '取消';

  @override
  String get contactSaveError => '無法儲存聯絡人資訊，請再試一次。';

  @override
  String get contactDeleteAddress => '刪除地址';

  @override
  String contactDeleteAddressConfirmation(String name) {
    return '確定要從此聯絡人的地址列表移除「$name」嗎？';
  }

  @override
  String get contactAdd => '新增聯絡人';

  @override
  String get contactCreate => '新增';

  @override
  String get contactDelete => '刪除聯絡人';

  @override
  String contactDeleteConfirmation(String name) {
    return '確定要刪除「$name」嗎？';
  }

  @override
  String get contactDeleteReferenced => '此聯絡人已被明信片使用，無法刪除。';

  @override
  String get contactDeleteError => '無法刪除聯絡人，請再試一次。';

  @override
  String get locationListTitle => '所有地點';

  @override
  String get locationListEmpty => '目前沒有地點';

  @override
  String get locationListLoadError => '無法載入地點';

  @override
  String get locationListDelete => '刪除地點';

  @override
  String locationListConfirm(String name) {
    return '確定要刪除「$name」嗎？';
  }

  @override
  String get locationListUsedPostcard => '此地點已被明信片使用。';

  @override
  String get locationListUsedContact => '此地點已被聯絡人使用。';

  @override
  String get locationListDeleteError => '無法刪除地點。';
}

/// The translations for Chinese, as used in Taiwan, using the Han script (`zh_Hant_TW`).
class AppLocalizationsZhHantTw extends AppLocalizationsZh {
  AppLocalizationsZhHantTw() : super('zh_Hant_TW');

  @override
  String get navHome => '首頁';

  @override
  String get navKeeper => '收藏';

  @override
  String get navMap => '地圖';

  @override
  String get navUser => '使用者';

  @override
  String get textCommingSoon => '尚未推出';

  @override
  String get settingsLanguage => '語言';

  @override
  String get mainTitle => '我的明信片';

  @override
  String get mainAddPostcard => '掃描明信片';

  @override
  String get mainRecentlyReceived => '最近收到';

  @override
  String get mainRecentlySent => '最近寄出';

  @override
  String get mainNoPostcards => '尚無資料';

  @override
  String get postcardTitle => '明信片';

  @override
  String get locationPickerTitle => '選取地點';

  @override
  String get locationPickerSearch => '搜尋地名或地址';

  @override
  String get locationPickerConfirm => '確認地點';

  @override
  String get locationPickerError => '無法取得地點，請重新搜尋或選取。';

  @override
  String get locationPickerNoResults => '沒有符合的地點';

  @override
  String get postcardEditImagesTitle => '明信片圖片';

  @override
  String get postcardEditDetailsTitle => '明信片資料';

  @override
  String get postcardEditImagesStep => '圖片';

  @override
  String get postcardEditDetailsStep => '資料';

  @override
  String get postcardEditSave => '儲存';

  @override
  String get postcardEditReplaceImage => '取代圖片';

  @override
  String get postcardEditReplaceImageMessage => '這一面已有圖片，是否以選取的新圖片取代？';

  @override
  String get postcardEditImageError => '無法開啟或載入圖片，請檢查相機或相簿權限後再試。';

  @override
  String get postcardEditCamera => '拍照';

  @override
  String get postcardEditGallery => '相簿';

  @override
  String get postcardEditTitleLabel => '標題';

  @override
  String get postcardEditSending => '寄件';

  @override
  String get postcardEditReceiving => '收件';

  @override
  String get postcardEditNotes => '備註';

  @override
  String get postcardEditNext => '下一步';

  @override
  String get geoUnknown => '未知';

  @override
  String get geoAfrica => '非洲';

  @override
  String get geoAmericas => '美洲';

  @override
  String get geoAsia => '亞洲';

  @override
  String get geoEurope => '歐洲';

  @override
  String get geoOceania => '大洋洲';

  @override
  String get geoEasternAfrica => '東部非洲';

  @override
  String get geoMiddleAfrica => '中部非洲';

  @override
  String get geoNorthernAfrica => '北部非洲';

  @override
  String get geoSouthernAfrica => '南部非洲';

  @override
  String get geoWesternAfrica => '西部非洲';

  @override
  String get geoCaribbean => '加勒比地區';

  @override
  String get geoCentralAmerica => '中美洲';

  @override
  String get geoSouthAmerica => '南美洲';

  @override
  String get geoNorthernAmerica => '北美地區';

  @override
  String get geoCentralAsia => '中亞';

  @override
  String get geoEasternAsia => '東亞';

  @override
  String get geoSouthernAsia => '南亞';

  @override
  String get geoSouthEasternAsia => '東南亞';

  @override
  String get geoWesternAsia => '西亞';

  @override
  String get geoEasternEurope => '東歐';

  @override
  String get geoNorthernEurope => '北歐';

  @override
  String get geoSouthernEurope => '南歐';

  @override
  String get geoWesternEurope => '西歐';

  @override
  String get geoAustraliaNewZealand => '澳洲和紐西蘭';

  @override
  String get geoMelanesia => '美拉尼西亞';

  @override
  String get geoMicronesia => '密克羅尼西亞';

  @override
  String get geoPolynesia => '玻里尼西亞';

  @override
  String get keeperTitle => '我的收藏';

  @override
  String get keeperSearch => '搜尋收藏';

  @override
  String get keeperRegion => '地區';

  @override
  String get keeperYear => '年份';

  @override
  String get keeperCollections => '收藏夾';

  @override
  String get favoriteSaveError => '無法儲存最愛狀態，請再試一次。';

  @override
  String get keeperFavorite => '我的最愛';

  @override
  String get keeperReceived => '我收到的';

  @override
  String get keeperSent => '我寄出的';

  @override
  String keeperCount(int count) {
    return '$count 張';
  }

  @override
  String get mapAllCountries => '全部國家';

  @override
  String get countryAD => '安道爾';

  @override
  String get countryAE => '阿拉伯聯合大公國';

  @override
  String get countryAF => '阿富汗';

  @override
  String get countryAG => '安地卡及巴布達';

  @override
  String get countryAI => '安奎拉';

  @override
  String get countryAL => '阿爾巴尼亞';

  @override
  String get countryAM => '亞美尼亞';

  @override
  String get countryAO => '安哥拉';

  @override
  String get countryAQ => '南極洲';

  @override
  String get countryAR => '阿根廷';

  @override
  String get countryAS => '美屬薩摩亞';

  @override
  String get countryAT => '奧地利';

  @override
  String get countryAU => '澳洲';

  @override
  String get countryAW => '荷屬阿魯巴';

  @override
  String get countryAX => '奧蘭群島';

  @override
  String get countryAZ => '亞塞拜然';

  @override
  String get countryBA => '波士尼亞與赫塞哥維納';

  @override
  String get countryBB => '巴貝多';

  @override
  String get countryBD => '孟加拉';

  @override
  String get countryBE => '比利時';

  @override
  String get countryBF => '布吉納法索';

  @override
  String get countryBG => '保加利亞';

  @override
  String get countryBH => '巴林';

  @override
  String get countryBI => '蒲隆地';

  @override
  String get countryBJ => '貝南';

  @override
  String get countryBL => '聖巴瑟米';

  @override
  String get countryBM => '百慕達';

  @override
  String get countryBN => '汶萊';

  @override
  String get countryBO => '玻利維亞';

  @override
  String get countryBQ => '荷蘭加勒比區';

  @override
  String get countryBR => '巴西';

  @override
  String get countryBS => '巴哈馬';

  @override
  String get countryBT => '不丹';

  @override
  String get countryBV => '布威島';

  @override
  String get countryBW => '波札那';

  @override
  String get countryBY => '白俄羅斯';

  @override
  String get countryBZ => '貝里斯';

  @override
  String get countryCA => '加拿大';

  @override
  String get countryCC => '科克斯（基靈）群島';

  @override
  String get countryCD => '剛果（金夏沙）';

  @override
  String get countryCF => '中非共和國';

  @override
  String get countryCG => '剛果（布拉薩）';

  @override
  String get countryCH => '瑞士';

  @override
  String get countryCI => '象牙海岸';

  @override
  String get countryCK => '庫克群島';

  @override
  String get countryCL => '智利';

  @override
  String get countryCM => '喀麥隆';

  @override
  String get countryCN => '中國大陸';

  @override
  String get countryCO => '哥倫比亞';

  @override
  String get countryCR => '哥斯大黎加';

  @override
  String get countryCU => '古巴';

  @override
  String get countryCV => '維德角';

  @override
  String get countryCW => '庫拉索';

  @override
  String get countryCX => '聖誕島';

  @override
  String get countryCY => '賽普勒斯';

  @override
  String get countryCZ => '捷克';

  @override
  String get countryDE => '德國';

  @override
  String get countryDJ => '吉布地';

  @override
  String get countryDK => '丹麥';

  @override
  String get countryDM => '多米尼克';

  @override
  String get countryDO => '多明尼加共和國';

  @override
  String get countryDZ => '阿爾及利亞';

  @override
  String get countryEC => '厄瓜多';

  @override
  String get countryEE => '愛沙尼亞';

  @override
  String get countryEG => '埃及';

  @override
  String get countryEH => '西撒哈拉';

  @override
  String get countryER => '厄利垂亞';

  @override
  String get countryES => '西班牙';

  @override
  String get countryET => '衣索比亞';

  @override
  String get countryFI => '芬蘭';

  @override
  String get countryFJ => '斐濟';

  @override
  String get countryFK => '福克蘭群島';

  @override
  String get countryFM => '密克羅尼西亞';

  @override
  String get countryFO => '法羅群島';

  @override
  String get countryFR => '法國';

  @override
  String get countryGA => '加彭';

  @override
  String get countryGB => '英國';

  @override
  String get countryGD => '格瑞那達';

  @override
  String get countryGE => '喬治亞';

  @override
  String get countryGF => '法屬圭亞那';

  @override
  String get countryGG => '根息';

  @override
  String get countryGH => '迦納';

  @override
  String get countryGI => '直布羅陀';

  @override
  String get countryGL => '格陵蘭';

  @override
  String get countryGM => '甘比亞';

  @override
  String get countryGN => '幾內亞';

  @override
  String get countryGP => '瓜地洛普';

  @override
  String get countryGQ => '赤道幾內亞';

  @override
  String get countryGR => '希臘';

  @override
  String get countryGS => '南喬治亞與南三明治群島';

  @override
  String get countryGT => '瓜地馬拉';

  @override
  String get countryGU => '關島';

  @override
  String get countryGW => '幾內亞比索';

  @override
  String get countryGY => '蓋亞那';

  @override
  String get countryHK => '香港';

  @override
  String get countryHM => '赫德島及麥唐納群島';

  @override
  String get countryHN => '宏都拉斯';

  @override
  String get countryHR => '克羅埃西亞';

  @override
  String get countryHT => '海地';

  @override
  String get countryHU => '匈牙利';

  @override
  String get countryID => '印尼';

  @override
  String get countryIE => '愛爾蘭';

  @override
  String get countryIL => '以色列';

  @override
  String get countryIM => '曼島';

  @override
  String get countryIN => '印度';

  @override
  String get countryIO => '查戈斯群島';

  @override
  String get countryIQ => '伊拉克';

  @override
  String get countryIR => '伊朗';

  @override
  String get countryIS => '冰島';

  @override
  String get countryIT => '義大利';

  @override
  String get countryJE => '澤西島';

  @override
  String get countryJM => '牙買加';

  @override
  String get countryJO => '約旦';

  @override
  String get countryJP => '日本';

  @override
  String get countryKE => '肯亞';

  @override
  String get countryKG => '吉爾吉斯';

  @override
  String get countryKH => '柬埔寨';

  @override
  String get countryKI => '吉里巴斯';

  @override
  String get countryKM => '葛摩';

  @override
  String get countryKN => '聖克里斯多福及尼維斯';

  @override
  String get countryKP => '北韓';

  @override
  String get countryKR => '南韓';

  @override
  String get countryKW => '科威特';

  @override
  String get countryKY => '開曼群島';

  @override
  String get countryKZ => '哈薩克';

  @override
  String get countryLA => '寮國';

  @override
  String get countryLB => '黎巴嫩';

  @override
  String get countryLC => '聖露西亞';

  @override
  String get countryLI => '列支敦斯登';

  @override
  String get countryLK => '斯里蘭卡';

  @override
  String get countryLR => '賴比瑞亞';

  @override
  String get countryLS => '賴索托';

  @override
  String get countryLT => '立陶宛';

  @override
  String get countryLU => '盧森堡';

  @override
  String get countryLV => '拉脫維亞';

  @override
  String get countryLY => '利比亞';

  @override
  String get countryMA => '摩洛哥';

  @override
  String get countryMC => '摩納哥';

  @override
  String get countryMD => '摩爾多瓦';

  @override
  String get countryME => '蒙特內哥羅';

  @override
  String get countryMF => '法屬聖馬丁';

  @override
  String get countryMG => '馬達加斯加';

  @override
  String get countryMH => '馬紹爾群島';

  @override
  String get countryMK => '北馬其頓';

  @override
  String get countryML => '馬利';

  @override
  String get countryMM => '緬甸';

  @override
  String get countryMN => '蒙古';

  @override
  String get countryMO => '澳門';

  @override
  String get countryMP => '北馬利安納群島';

  @override
  String get countryMQ => '馬丁尼克';

  @override
  String get countryMR => '茅利塔尼亞';

  @override
  String get countryMS => '蒙哲臘';

  @override
  String get countryMT => '馬爾他';

  @override
  String get countryMU => '模里西斯';

  @override
  String get countryMV => '馬爾地夫';

  @override
  String get countryMW => '馬拉威';

  @override
  String get countryMX => '墨西哥';

  @override
  String get countryMY => '馬來西亞';

  @override
  String get countryMZ => '莫三比克';

  @override
  String get countryNA => '納米比亞';

  @override
  String get countryNC => '新喀里多尼亞';

  @override
  String get countryNE => '尼日';

  @override
  String get countryNF => '諾福克島';

  @override
  String get countryNG => '奈及利亞';

  @override
  String get countryNI => '尼加拉瓜';

  @override
  String get countryNL => '荷蘭';

  @override
  String get countryNO => '挪威';

  @override
  String get countryNP => '尼泊爾';

  @override
  String get countryNR => '諾魯';

  @override
  String get countryNU => '紐埃島';

  @override
  String get countryNZ => '紐西蘭';

  @override
  String get countryOM => '阿曼';

  @override
  String get countryPA => '巴拿馬';

  @override
  String get countryPE => '秘魯';

  @override
  String get countryPF => '法屬玻里尼西亞';

  @override
  String get countryPG => '巴布亞紐幾內亞';

  @override
  String get countryPH => '菲律賓';

  @override
  String get countryPK => '巴基斯坦';

  @override
  String get countryPL => '波蘭';

  @override
  String get countryPM => '聖皮埃與密克隆群島';

  @override
  String get countryPN => '皮特肯群島';

  @override
  String get countryPR => '波多黎各';

  @override
  String get countryPS => '巴勒斯坦自治區';

  @override
  String get countryPT => '葡萄牙';

  @override
  String get countryPW => '帛琉';

  @override
  String get countryPY => '巴拉圭';

  @override
  String get countryQA => '卡達';

  @override
  String get countryRE => '留尼旺';

  @override
  String get countryRO => '羅馬尼亞';

  @override
  String get countryRS => '塞爾維亞';

  @override
  String get countryRU => '俄羅斯';

  @override
  String get countryRW => '盧安達';

  @override
  String get countrySA => '沙烏地阿拉伯';

  @override
  String get countrySB => '索羅門群島';

  @override
  String get countrySC => '塞席爾';

  @override
  String get countrySD => '蘇丹';

  @override
  String get countrySE => '瑞典';

  @override
  String get countrySG => '新加坡';

  @override
  String get countrySH => '聖赫勒拿島';

  @override
  String get countrySI => '斯洛維尼亞';

  @override
  String get countrySJ => '挪威屬斯瓦巴及尖棉';

  @override
  String get countrySK => '斯洛伐克';

  @override
  String get countrySL => '獅子山共和國';

  @override
  String get countrySM => '聖馬利諾';

  @override
  String get countrySN => '塞內加爾';

  @override
  String get countrySO => '索馬利亞';

  @override
  String get countrySR => '蘇利南';

  @override
  String get countrySS => '南蘇丹';

  @override
  String get countryST => '聖多美普林西比';

  @override
  String get countrySV => '薩爾瓦多';

  @override
  String get countrySX => '荷屬聖馬丁';

  @override
  String get countrySY => '敘利亞';

  @override
  String get countrySZ => '史瓦帝尼';

  @override
  String get countryTC => '土克斯及開科斯群島';

  @override
  String get countryTD => '查德';

  @override
  String get countryTF => '法屬南部屬地';

  @override
  String get countryTG => '多哥';

  @override
  String get countryTH => '泰國';

  @override
  String get countryTJ => '塔吉克';

  @override
  String get countryTK => '托克勞群島';

  @override
  String get countryTL => '東帝汶';

  @override
  String get countryTM => '土庫曼';

  @override
  String get countryTN => '突尼西亞';

  @override
  String get countryTO => '東加';

  @override
  String get countryTR => '土耳其';

  @override
  String get countryTT => '千里達及托巴哥';

  @override
  String get countryTV => '吐瓦魯';

  @override
  String get countryTW => '台灣';

  @override
  String get countryTZ => '坦尚尼亞';

  @override
  String get countryUA => '烏克蘭';

  @override
  String get countryUG => '烏干達';

  @override
  String get countryUM => '美國本土外小島嶼';

  @override
  String get countryUS => '美國';

  @override
  String get countryUY => '烏拉圭';

  @override
  String get countryUZ => '烏茲別克';

  @override
  String get countryVA => '梵蒂岡';

  @override
  String get countryVC => '聖文森及格瑞那丁';

  @override
  String get countryVE => '委內瑞拉';

  @override
  String get countryVG => '英屬維京群島';

  @override
  String get countryVI => '美屬維京群島';

  @override
  String get countryVN => '越南';

  @override
  String get countryVU => '萬那杜';

  @override
  String get countryWF => '瓦利斯群島和富圖那群島';

  @override
  String get countryWS => '薩摩亞';

  @override
  String get countryYE => '葉門';

  @override
  String get countryYT => '馬約特島';

  @override
  String get countryZA => '南非';

  @override
  String get countryZM => '尚比亞';

  @override
  String get countryZW => '辛巴威';

  @override
  String get userBackupRestore => '備份與還原';

  @override
  String get userContacts => '通訊錄';

  @override
  String get userHelp => '使用說明';

  @override
  String get userAbout => '關於 App';

  @override
  String get userPersonalInfo => '個人資訊';

  @override
  String get contactTitle => '聯絡人資訊';

  @override
  String get contactName => '名稱';

  @override
  String get contactAddresses => '地址清單';

  @override
  String get contactNoAddresses => '尚無地址';

  @override
  String get contactEmpty => '尚無聯絡人';

  @override
  String get contactLoadError => '無法載入聯絡人資訊';

  @override
  String get userPostcardCountLabel => '明信片';

  @override
  String get userLocationCountLabel => '寄件地';

  @override
  String userLocationAmount(int count) {
    return '$count 個';
  }

  @override
  String userPostcardAmount(int count) {
    return '$count 張';
  }

  @override
  String get postcardFront => '正面';

  @override
  String get postcardBack => '背面';

  @override
  String get contactCancel => '取消';

  @override
  String get contactSaveError => '無法儲存聯絡人資訊，請再試一次。';

  @override
  String get contactDeleteAddress => '刪除地址';

  @override
  String contactDeleteAddressConfirmation(String name) {
    return '確定要從此聯絡人的地址列表移除「$name」嗎？';
  }

  @override
  String get contactAdd => '新增聯絡人';

  @override
  String get contactCreate => '新增';

  @override
  String get contactDelete => '刪除聯絡人';

  @override
  String contactDeleteConfirmation(String name) {
    return '確定要刪除「$name」嗎？';
  }

  @override
  String get contactDeleteReferenced => '此聯絡人已被明信片使用，無法刪除。';

  @override
  String get contactDeleteError => '無法刪除聯絡人，請再試一次。';

  @override
  String get locationListTitle => '所有地點';

  @override
  String get locationListEmpty => '目前沒有地點';

  @override
  String get locationListLoadError => '無法載入地點';

  @override
  String get locationListDelete => '刪除地點';

  @override
  String locationListConfirm(String name) {
    return '確定要刪除「$name」嗎？';
  }

  @override
  String get locationListUsedPostcard => '此地點已被明信片使用。';

  @override
  String get locationListUsedContact => '此地點已被聯絡人使用。';

  @override
  String get locationListDeleteError => '無法刪除地點。';
}
