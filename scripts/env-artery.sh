# === プロジェクトルート ===
export PROJECT_ROOT="$HOME/work/cctc-cam"

# === 依存パス（Artery の同梱 extern を使う）
export INET_ROOT="$PROJECT_ROOT/third_party/artery/extern/inet"
export VEINS_ROOT="$PROJECT_ROOT/third_party/artery/extern/veins"
export SUMO_HOME="$HOME/sumo-1_11_0"

# VANETZA_PREFIX は Artery が内蔵ビルドするので原則不要
# export VANETZA_PREFIX="$PROJECT_ROOT/third_party/artery/extern/vanetza"

# === OMNeT++ の場所 ===
export OMNETPP_ROOT="$HOME/omnetpp-5.6.2"

# 5.6.2 の setenv は OMNeT++ ルートで読む必要がある
if [ -f "$OMNETPP_ROOT/setenv" ]; then
  pushd "$OMNETPP_ROOT" >/dev/null
  . "./setenv"
  popd >/dev/null
fi

# 念のため 5.6.2 の bin を PATH の先頭に
case ":$PATH:" in
  *":$OMNETPP_ROOT/bin:"*) ;;
  *) export PATH="$OMNETPP_ROOT/bin:$PATH" ;;
esac

# ライブラリパス
export LD_LIBRARY_PATH="$OMNETPP_ROOT/lib:${LD_LIBRARY_PATH:-}"
