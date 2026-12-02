sub Init()
    m.video = m.top.findNode("video")
    m.video.observeField("state", "onVideoState")
    m.video.setFocus(true)   ' keep focus on Video during full-screen playback
end sub

' Called from Main via callFunc. Safe to call repeatedly.
sub playLive()
    state = m.video.state
    if state = "playing" or state = "buffering"
        print "==== Already playing, not restarting ===="
        return
    end if

    content = CreateObject("roSGNode", "ContentNode")
    content.streamFormat = "hls"
    content.url = "https://cdn.mycloudstream.io/hls/live/broadcast/viducc7f/index.m3u8"
    content.title = "MediaCP Live Stream"
    content.live = true

    m.video.content = content
    m.video.control = "play"
end sub

sub onVideoState()
    print "==== Video state: "; m.video.state
    if m.video.state = "error"
        print "==== Video error: "; m.video.errorCode; " "; m.video.errorMsg
    end if
end sub
