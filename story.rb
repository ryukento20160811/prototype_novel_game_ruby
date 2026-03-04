# story data translated to Ruby
CHARACTERS = {
  player: { name: "ろいちむ", color: "#a8d8ea" },
  ryu: { name: "真島　龍", color: "#f9c9b6", role: "同僚（ライバル）" },
  ajikan: { name: "鯵缶", color: "#b8d8b8", role: "同僚" },
  nanao: { name: "ななお", color: "#d4a5c9", role: "真島の友達" },
  narrator: { name: "", color: "#cccccc" },
}

BACKGROUNDS = {
  office_day:   { label: "オフィス（昼）",   gradient: "linear-gradient(160deg, #1a1a2e 0%, #16213e 40%, #0f3460 100%)" },
  office_night: { label: "オフィス（深夜）", gradient: "linear-gradient(160deg, #0d0d1a 0%, #1a0a2e 50%, #0a1628 100%)", image: "backimage/office.jpeg" },
  rooftop:      { label: "屋上",             gradient: "linear-gradient(180deg, #1a2a4a 0%, #2d4a6e 50%, #1a3a5a 100%)" },
  cafe:         { label: "カフェ",           gradient: "linear-gradient(160deg, #2a1a0e 0%, #3d2a14 50%, #2a1f0a 100%)" },
  meeting_room: { label: "会議室",           gradient: "linear-gradient(160deg, #0e1a1a 0%, #142a2a 50%, #0a1e1e 100%)" },
}

SCENES = [
  { id: "title", type: "title", title: "残業の夜に", subtitle: "〜ある悲しき社会人の物語〜", bg: "office_night" },
  # sample continuation of the story -- you can add as many scenes as you like
  { id: "intro", type: "text", bg: "office_night", character: :narrator,
    text: "深夜のオフィス。時計はもう23時をまわっている。机に残されたコーヒーのカップが、
      かすかな湯気を立てていた。" },
  { id: "meet_ryu", type: "dialog", bg: "office_night", character: :ryu,
    text: "おい、君もまだいるのか？ こんな時間に残業なんて珍しいな。" },
  { id: "choice_1", type: "choice", choices: [
      { text: "はい、終わらせないと…", target: "response_ok" },
      { text: "いや、ちょっと一休み中…", target: "response_rest" }
    ] },
  { id: "response_ok", type: "dialog", bg: "office_night", character: :player,
    text: "はい、もうすぐ終わります。" },
  { id: "response_rest", type: "dialog", bg: "office_night", character: :player,
    text: "ただ、だらだらしてただけです。" },
  { id: "end", type: "text", bg: "office_night", character: :narrator,
    text: "こうして夜は更けていく……" }
]

# For full translation, copy the rest accordingly
 