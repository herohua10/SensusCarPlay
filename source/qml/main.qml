import QtQuick 2.0

Item {
    id: root
    width: 768; height: 1024
    property int placeX: 0
    property int placeY: 0
    property int placeWidth: 0
    property int placeHeight: 0
    property int banner: 0
    property int full: 0
    property string version: "1.0.16 beta"
    property int activePane: 0
    property int nativeHost: 0
    property int running: 0
    property int ms: 0
    property int step: 0
    property int problem: 0
    property int wall: 0
    property int shownToPhone: 0
    property int phone: 0
    property int asked: 0
    property int joined: 0
    property int paired: 0
    property int verified: 0
    property int chip: 0
    property int session: 0
    property int offers: 0
    property int live: 0
    property int mainPictures: 0
    property int mainWidth: 0
    property int mainHeight: 0
    property int mapPictures: 0
    property int mapWidth: 0
    property int mapHeight: 0
    property int exported: 0
    property int now: 0
    property int playing: 0
    property int mainError: 0
    property int mapDecoder: 0
    property int mapDrawn: 0
    property int mapDisplay: 0
    property int soundKind: 0
    property int sounded: 0
    property int saving: 0
    property int wiped: 0
    property int sure: 0
    // Copying the radio's libraries: 1 it goes on, 2 done, 3 no stick, 4 failed
    property int libraries: 0
    property int libraryDone: 0
    property int libraryCount: 0
    property int libraryKept: 0
    property int libraryCopying: 0
    property string libraryGuide: libraries===1 ? (libraryCopying ? "正在复制到 U 盘" : "正在读取屏幕程序")+(libraryCount ? "："+libraryDone+" / "+libraryCount : "")+"。请保持 U 盘插入并保持此界面打开。" :
        libraries===2 ? "已保存 "+libraryKept+" / "+libraryCount+" 个文件。可以拔出 U 盘。" :
        libraries===3 ? "未找到 U 盘。请插入后再次点按。" : "无法复制屏幕程序。U 盘上的报告说明了原因。"
    // CarPlay without a cable: 1 it works, 2 it is over, 3 it broke off. How far it came over Bluetooth;
    // the car's hotspot: 1 ready, 2 not told, 3 it does not go on; knocks: 1 our answer is lost, 2 the phone got through;
    // far: 1 a guest of the hotspot answers the radio, 2 the iPhone was found there, 4 it agreed to connect
    property int blue: 0
    property int blueStep: 0
    property int blueError: 0
    property int hotspot: 0
    property int knocks: 0
    property int far: 0
    property string blueGuide: "无线测试："+(blue===1 ?
        (now ? (mainPictures ? "成功，CarPlay 已无线运行。" : "iPhone 已连接，等待画面。") : live ? "iPhone 已断开，可能会重新连接。" : joined ? "iPhone 已通过 Wi-Fi 到达。请解锁并允许 CarPlay。" :
         blueStep<2 ? "正在启动。" : blueStep===2 ? "请在 iPhone 上关闭再打开蓝牙。若一分钟内无反应，在 iPhone 上移除该车辆并重新配对。" :
         blueStep<7 ? "iPhone 正在与车辆通信，请稍候。" :
         blueStep===7 ? (hotspot===2 || hotspot===3 ? "请打开车辆 Wi-Fi 热点设置并开启热点。" : "iPhone 需要 Wi-Fi，正在准备车辆热点。") :
         far>=4 ? "iPhone 已同意连接。请解锁并等待。" : far>=2 ? "已在热点上发现 iPhone，正在请求连接。" : "请确认 iPhone 已连接车辆热点，然后等待。") :
        (mainPictures ? "成功，CarPlay 曾无线运行。" : live ? "iPhone 已连接，但未收到画面。" : joined ? "iPhone 已通过 Wi-Fi 到达，但未完成。" :
         blue===3 ? "意外中断。" :
         blueStep<2 ? "车辆未允许接入，错误 "+blueError+"。" : blueStep===2 ? "iPhone 未响应。" :
         blueStep<5 ? "iPhone 已响应，但未接受连接。" : blueStep===5 ? "iPhone 已接受连接，但未认可签名。" :
         blueStep===6 ? "iPhone 已接受连接，但未请求 CarPlay。" : blueStep===7 ? "车辆未提供热点。" :
         knocks===1 ? "iPhone 通过 Wi-Fi 呼叫，但回应未送达。" : far>=4 ? "iPhone 已同意连接，但未到达车辆。" : far>=2 ? "已在热点上发现 iPhone，但未同意连接。" : far===1 ? "热点上有设备响应，但不是支持 CarPlay 的 iPhone。" : "热点上无设备响应车辆。")+(exported===1 ? " 报告已保存在 U 盘上。" : " 请将报告保存到 U 盘（设置 → 测试）。"))
    Timer { running: !!sure; interval: 5000; onTriggered: sure=0 }
    onRunningChanged: sure=0
    signal wantsFullScreen()
    signal probe(int what)
    property bool over: running>1
    property string guide: running===4 ? "接收器未能启动。" :
        running===3 ? "接收器意外停止。请将报告保存到 U 盘（设置 → 测试）。" :
        running===2 ? (problem ? "接收器无法启动。" : live ? "已断开。" : joined ? "iPhone 已接入但未完成连接。" : phone ? "已发现 iPhone 但未连接。" : "车辆未发现 iPhone。")+(exported===1 ? " 报告已保存在 U 盘上。" : " 请将报告保存到 U 盘（设置 → 测试）。") :
        running===1 ? (saving ? "正在保存报告和分析文件。请勿拔出 U 盘。" : step<2 ? "正在准备接收器。请勿插入 iPhone。" :
                       now ? (mainError ? "iPhone 已连接，但中央画面无法显示。请停止并保存报告（设置 → 测试）。" : "iPhone 已连接。") :
                       live ? "iPhone 已断开连接，请重新插入连接线。" :
                       joined ? "iPhone 正在连接。请解锁并允许 CarPlay。" :
                       phone ? "正在呼叫 iPhone。请解锁并允许 CarPlay。" :
                               "请解锁 iPhone 并用线缆连接。") :
        "请先拔出 iPhone，然后点按连接。"
    // 0 waiting, 1 good, 2 bad
    function none(text) { return over ? text : "waiting" }
    function row(name,good,bad,yes,no) { return [name, good ? yes : bad ? no : none("not reached"), good ? 1 : bad ? 2 : 0] }
    property var rows: [
        row("Car firewall", wall===1, wall, "open", "error "+(wall&65535)),
        row("Our receiver", shownToPhone===1, shownToPhone || problem, "announced", "error "+(problem || (shownToPhone&65535))),
        row("iPhone", asked>=200 && asked<300, asked, "accepted the call", asked===1 ? "no answer" : "refused: "+asked),
        row("Connection to us", joined, false, "yes", ""),
        row("Pairing", verified===1, verified===2 || paired===2, "done", "rejected"),
        row("Apple authorisation", chip>0 && chip<65536, chip>=65536, "signed", "chip did not sign"),
        row("Sound", sounded, false, soundKind===1 ? "music" : soundKind===2 ? "speech" : "received", ""),
        row("Centre picture", mainPictures && !mainError, mainError, mainWidth+" × "+mainHeight+"   •   "+mainPictures, "error "+mainError),
        row("Driver display map", mapDrawn && !mapDecoder && !mapDisplay, mapDecoder || mapDisplay, "drawn   •   "+mapDrawn, mapDisplay ? "display error "+mapDisplay : "decoder error "+(mapDecoder&65535))
    ]
    property int autoStart: 0
    property int oldMusic: 0                             // music goes the way it did before 1.0.7
    property int autoFailed: 0                           // 1 it could not be changed, 2 it went off by itself
    property bool big: !!full || !nativeHost
    property int page: 0                                 // 0 the first screen, 1 settings, 2 test
    property bool settings: big && page>0
    onNowChanged: if(now) page=0                         // when the phone has gone, the first screen is there again
    property string words: libraries && running!==1 && blue!==1 ? libraryGuide : blue ? blueGuide : guide
    // Keep graphics static and use the system font on the head unit.
    property color surface: "#1c1c1e"
    property color secondary: "#b1b1ba"
    property color accent: "#64b2ff"
    property color warning: "#ffb340"
    property color positive: "#42df80"
    property bool failed: running===3 || running===4 || (running===2 && !live) ||
                          !!mainError || blue===3 || libraries>=3
    property string headline: libraries && running!==1 && blue!==1 ?
                                  ["", "正在保存文件", "文件已保存", "需要 U 盘", "复制失败"][libraries] :
                              blue ? (blue===1 ? "无线测试" : "测试完成") :
                              running===1 ? (saving ? "正在保存报告" : step<2 ? "准备中" :
                                  now ? (mainError ? "显示不可用" : "已连接") :
                                  live ? "已断开" : joined || phone ? "连接中" : "请插入 iPhone") :
                              failed ? "连接失败" : running ? "已断开" : "连接 iPhone"
    property string actionText: running===1 ? "停止" : running ? "重新连接" : "连接"
    property bool canConnect: libraries!==1 && blue!==1 && (running!==1 || step>1)

    // The radio owns this part of the tile. All controls stay below it.
    Rectangle {
        objectName: "header"
        visible: !!activePane && banner>0
        x: placeX; y: placeY-banner; width: placeWidth; height: banner
        color: "#09090b"; clip: true
        Image { objectName: "logo"; x: 16; anchors.verticalCenter: parent.verticalCenter; source: "logo.png" }
        Text {
            objectName: "headerText"
            x: 126; anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: 36; font.bold: true; color: "white"; text: "SensusCarPlay"
        }
        Rectangle { x: 36; width: parent.width-72; height: 1; anchors.bottom: parent.bottom; color: "#36363b" }
    }
    Rectangle {
        id: pane
        visible: activePane || !nativeHost
        x: placeX; y: placeY
        width: placeWidth || root.width; height: placeHeight || root.height
        color: "#09090b"; clip: true
        Item {
            visible: big
            width: parent.width; height: 100
            Image { visible: !settings; x: 22; y: 10; width: 80; height: 80; source: "logo.png" }
            Text {
                x: settings ? 36 : 104; anchors.verticalCenter: parent.verticalCenter
                font.pixelSize: settings ? 40 : 30; font.bold: true; color: "white"
                text: settings ? "设置" : "SensusCarPlay"
            }
            Item {
                objectName: "gear"
                visible: !now || !!mainError || page>0
                width: 178; height: parent.height; anchors.right: parent.right
                Text {
                    anchors.right: parent.right; anchors.rightMargin: 36; anchors.verticalCenter: parent.verticalCenter
                    font.pixelSize: 28; font.bold: settings; color: gearTap.pressed ? "white" : accent
                    text: settings ? "完成" : "设置"
                }
                MouseArea { id: gearTap; anchors.fill: parent; onClicked: page=page ? 0 : 1 }
            }
        }
        Column {
            visible: !big
            anchors.centerIn: parent; width: parent.width-72; spacing: 22
            Text {
                visible: pane.height>300
                width: parent.width; horizontalAlignment: Text.AlignHCenter; font.pixelSize: 36
                font.bold: true; color: "white"; text: banner ? headline : "SensusCarPlay"
            }
            Text {
                objectName: "tileWords"
                width: parent.width; horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap; maximumLineCount: 3; elide: Text.ElideRight
                font.pixelSize: 26; color: failed ? warning : secondary
                text: banner && now && !mainError && !blue ? "请在中央显示屏打开 CarPlay。" :
                      running || blue || libraries ? words : "打开全屏以开始使用。"
            }
            Rectangle {
                objectName: "wide"
                anchors.horizontalCenter: parent.horizontalCenter
                width: 352; height: 86; radius: 43; color: larger.pressed ? "#0055b7" : "#076bdf"
                Text { objectName: "wideText"; anchors.centerIn: parent; font.pixelSize: 29; font.bold: true; color: "white"; text: "全屏" }
            }
        }
        Item {
            visible: big && page===0
            anchors.fill: parent
            Image {
                id: illustration
                anchors.horizontalCenter: parent.horizontalCenter
                // Leave room for multiline diagnostics without moving the button.
                y: Math.min(Math.round(parent.height*0.19), connectButton.y-illustration.height-heading.height-instructions.height-84)
                source: "devices.png"
            }
            Text {
                id: heading
                anchors.horizontalCenter: parent.horizontalCenter; y: illustration.y+illustration.height+42
                color: "white"; font.pixelSize: 46; font.bold: true; text: headline
            }
            Text {
                id: instructions; objectName: "words"
                anchors.horizontalCenter: parent.horizontalCenter; y: heading.y+heading.height+14
                width: parent.width-88; horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap; font.pixelSize: 27
                color: failed ? warning : secondary; text: words
            }
            Rectangle {
                id: connectButton; objectName: "connect"
                anchors.horizontalCenter: parent.horizontalCenter; anchors.bottom: parent.bottom; anchors.bottomMargin: 102
                width: parent.width-128; height: 96; radius: 48
                color: !start.enabled ? surface : running===1 ? (start.pressed ? "#652527" : "#3e1a1e") :
                       start.pressed ? "#0055b7" : "#076bdf"
                Text {
                    anchors.centerIn: parent; font.pixelSize: 32; font.bold: true
                    color: !start.enabled ? secondary : running===1 ? "#ff7572" : "white"
                    text: actionText
                }
                MouseArea {
                    id: start
                    anchors.fill: parent; enabled: canConnect
                    onClicked: { libraries=0; root.probe(running===1 ? 3 : 1) }
                }
            }
            Row {
                anchors.horizontalCenter: parent.horizontalCenter; anchors.bottom: parent.bottom; anchors.bottomMargin: 34
                spacing: 12
                Rectangle {
                    anchors.verticalCenter: parent.verticalCenter; width: 14; height: 14; radius: 7
                    color: now ? positive : running===1 || blue===1 ? accent : "#85858f"
                }
                Text {
                    font.pixelSize: 22; color: secondary
                    text: (blue===1 ? "无线" : "USB") + (now ? " 已连接" : running===1 || blue===1 ? " 进行中" : " 空闲") +
                          (autoStart ? "   •   自动启动已开启" : "")
                }
            }
        }
        Rectangle {
            visible: settings
            x: 32; y: 102; width: parent.width-64; height: 72; radius: 20; color: surface
            Repeater {
                model: 2
                Rectangle {
                    objectName: "tab"+index
                    width: (parent.width-12)/2; height: 62; radius: 16; x: 5+index*(width+2); y: 5
                    color: page===index+1 ? "#444449" : tabTap.pressed ? "#303034" : "transparent"
                    Text {
                        anchors.centerIn: parent; font.pixelSize: 25; font.bold: page===index+1
                        color: "white"; text: index ? "测试" : "通用"
                    }
                    MouseArea { id: tabTap; anchors.fill: parent; onClicked: page=index+1 }
                }
            }
        }
        Item {
            visible: big && page===1
            x: 32; y: 212; width: parent.width-64; height: parent.height-212
            Rectangle {
                width: parent.width; height: 100; radius: 24; color: surface
                Text { x: 26; anchors.verticalCenter: parent.verticalCenter; font.pixelSize: 28; color: "white"; text: "随车辆启动" }
                Rectangle {
                    objectName: "switch"
                    anchors.right: parent.right; anchors.rightMargin: 24; y: 22; width: 98; height: 56; radius: 28
                    color: autoStart ? "#30c85a" : "#525257"; opacity: libraries===1 ? 0.5 : 1
                    Rectangle { x: autoStart ? 46 : 4; y: 4; width: 48; height: 48; radius: 24; color: "white" }
                    MouseArea { anchors.fill: parent; anchors.margins: -18; enabled: libraries!==1; onClicked: root.probe(autoStart ? 8 : 7) }
                }
            }
            Text {
                objectName: "explain"
                x: 22; y: 120; width: parent.width-44; wrapMode: Text.WordWrap; font.pixelSize: 24; color: autoFailed ? warning : secondary
                text: autoFailed===2 ? "已自动关闭：应用在最近两次随车辆启动时未能打开。您可以再次开启。" :
                          autoFailed ? "无法更改该设置。请关闭应用后重新打开并重试。" :
                          autoStart ? "已开启（实验功能）。车辆启动约一分钟后 SensusCarPlay 会开始准备。下次启动后请打开应用一次，之后才会保持运行。若应用未自动打开，请再重启车辆一次，或插入含有名为 SensusCarPlay-off 文件的 U 盘。" :
                                      "已关闭。实验功能：开启后，插入 iPhone 时会自动打开 CarPlay。"
            }
            Text {
                x: 22; anchors.bottom: parent.bottom; anchors.bottomMargin: 40; width: parent.width-44
                wrapMode: Text.WordWrap; font.pixelSize: 20; color: secondary
                text: "SensusCarPlay "+root.version+"\n基于 Lasse Heitgres 的 LIVI（https://github.com/f-io/LIVI）。GPL-3.0，不提供担保。"
            }
        }
        // ---- the test: how far it has come, and the reports
        Item {
            visible: big && page===2
            anchors.fill: parent
            Text {
                id: help; objectName: "testGuide"
                x: 36; y: 189; width: parent.width-(running===1 && !blue ? 160 : 72); height: 108; verticalAlignment: Text.AlignVCenter
                wrapMode: Text.WordWrap; font.pixelSize: 21; color: failed ? warning : secondary; text: words
            }
            Text {
                anchors.right: parent.right; anchors.rightMargin: 52; anchors.verticalCenter: help.verticalCenter
                font.pixelSize: 19; color: secondary; text: running===1 && !blue ? Math.floor(ms/1000)+" s" : ""
            }
            Rectangle {
                x: 32; y: 306; width: parent.width-64; height: 376; radius: 22; color: surface
            }
            Column {
                id: rowsList
                x: 54; y: 314; width: parent.width-108
                Repeater {
                    model: 9
                    Item {
                        width: parent.width; height: 40
                        Rectangle { width: parent.width; height: 1; visible: index>0; color: "#35353a" }
                        Text { anchors.verticalCenter: parent.verticalCenter; font.pixelSize: 23; color: "white"; text: rows[index][0] }
                        Text {
                            objectName: "row"+index
                            anchors.verticalCenter: parent.verticalCenter; anchors.right: parent.right; font.pixelSize: 24
                            color: [secondary,positive,warning][rows[index][2]]; text: rows[index][1]
                        }
                    }
                }
            }
            Rectangle {
                objectName: "button4"
                anchors.bottom: parent.bottom; anchors.bottomMargin: 92; x: 32; width: (parent.width-76)/2; height: 66; radius: 18
                color: copying.pressed ? "#39393d" : surface
                Text {
                    anchors.centerIn: parent; font.pixelSize: 21; color: copying.enabled ? accent : "#85858f"
                    text: libraries===1 ? "Copying…" : "Copy programs to USB"
                }
                MouseArea { id: copying; anchors.fill: parent; enabled: running!==1 && blue!==1 && libraries!==1; onClicked: root.probe(6) }
            }
            Rectangle {
                objectName: "button5"
                anchors.bottom: parent.bottom; anchors.bottomMargin: 92; x: 44+width; width: (parent.width-76)/2; height: 66; radius: 18
                color: musicTap.pressed ? "#39393d" : surface
                Text { anchors.centerIn: parent; font.pixelSize: 21; color: !musicTap.enabled ? "#85858f" : oldMusic ? warning : accent; text: oldMusic ? "Music output: old way" : "Music output: media" }
                MouseArea { id: musicTap; anchors.fill: parent; enabled: libraries!==1; onClicked: root.probe(oldMusic ? 9 : 10) }
            }
            Row {
                anchors.bottom: parent.bottom; anchors.bottomMargin: 16; x: 32; spacing: 12
                Repeater {
                    model: 4
                    Rectangle {
                        objectName: "button"+index
                        width: (pane.width-100)/4; height: 66; radius: 18
                        color: tap.pressed ? "#39393d" : index===2 && sure ? "#9d2226" : surface
                        Text {
                            anchors.centerIn: parent; font.pixelSize: 20
                            color: !tap.enabled ? "#85858f" : index===2 ? (sure ? "white" : "#ff716c") :
                                   (!index && running===1) || (index===3 && blue===1) ? "#ff716c" : accent
                            text: index===3 ? (blue===1 ? "Stop test" : "Wireless test") : index===2 ? (sure ? "Delete?" : ["Clear data","Data deleted","Incomplete"][wiped]) : index ? ["Save to USB","Saved","No drive","Save failed"][exported] : actionText
                        }
                        MouseArea { id: tap; anchors.fill: parent;
                            enabled: libraries!==1 && (index===3 ? running!==1 || blue===1 : blue!==1 && (index===2 ? running!==1 : index ? over || blue>1 : canConnect))
                            onClicked: {
                                if(index!==1) libraries=0;
                                if(index===3) root.probe(5);
                                else if(index!==2) root.probe(index ? 2 : running===1 ? 3 : 1);
                                else if(sure) { sure=0; root.probe(4) }
                                else sure=1;
                            }
                        }
                    }
                }
            }
        }
        // The host draws the phone's picture over this.
        Rectangle {
            objectName: "carplay"
            anchors.fill: parent; visible: !!playing && big; z: 1; color: "black"
            Text { anchors.centerIn: parent; font.pixelSize: 26; color: secondary; text: "正在等待 CarPlay…" }
            // As Qt 5.1 has it. It says nothing of a finger that leaves while there are more than maximumTouchPoints,
            // so all of them are let in and the third is left out here.
            MultiPointTouchArea {
                id: finger; objectName: "fingers"
                anchors.fill: parent; enabled: !!full
                minimumTouchPoints: 1; maximumTouchPoints: 10
                property var slots: ({})                 // which of the two a touch is
                // One number for one finger: x, y, 1 down and 3 moves, and which of the two it is.
                function tell(points,bits) {
                    for(var i=0;i<points.length;i++) {
                        var p=points[i], id=p.pointId;
                        if(slots[id]===undefined) {
                            var used=0;
                            for(var k in slots) used|=1<<slots[k];
                            if(!bits || used===3) continue;
                            slots[id]=used&1;
                        }
                        var x=Math.max(0,Math.min(747,Math.floor(p.x*748/width))), y=Math.max(0,Math.min(855,Math.floor(p.y*856/height)));
                        root.probe(0x1000000+x+y*1024+bits*0x100000+slots[id]*0x800000);
                        if(!bits) delete slots[id];
                    }
                }
                onPressed: tell(touchPoints,1)
                onUpdated: tell(touchPoints,3)
                onReleased: tell(touchPoints,0)
                onCanceled: tell(touchPoints,0)
            }
        }
        // A touch anywhere in the tile opens the whole screen, nothing else.
        MouseArea { id: larger; anchors.fill: parent; z: 3; enabled: !full && !!nativeHost; onClicked: root.wantsFullScreen() }
    }
}
