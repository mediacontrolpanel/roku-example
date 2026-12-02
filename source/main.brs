sub Main(args = {} as Object)
    print "==== Application Start ===="

    screen = CreateObject("roSGScreen")
    m.port = CreateObject("roMessagePort")
    screen.SetMessagePort(m.port)

    ' roInput: deep links while the app is already running
    m.input = CreateObject("roInput")
    m.input.SetMessagePort(m.port)

    scene = screen.CreateScene("MainScene")
    m.scene = scene
    screen.Show()

    ' Launch deep link (mediaType / contentId), or plain launch
    HandleDeepLink(args)

    ' Launch beacon: screen shown and playback requested
    scene.signalBeacon("AppLaunchComplete")

    while true
        msg = wait(0, m.port)
        msgType = type(msg)

        if msgType = "roSGScreenEvent"
            if msg.isScreenClosed() then exit while

        else if msgType = "roInputEvent"
            if msg.IsInput()
                info = msg.GetInfo()
                print "Input event: "; FormatJSON(info)
                HandleDeepLink(info)
            end if
        end if
    end while
end sub

' Handles launch args and roInput events. Single live stream app:
' every valid request plays the one stream (without restarting it if already playing).
sub HandleDeepLink(params as Object)
    mediaType = ""
    contentId = ""

    if params <> invalid
        if params.DoesExist("mediaType") then mediaType = params.mediaType
        if params.DoesExist("contentId") then contentId = params.contentId
    end if

    print "Deep link - mediaType: "; mediaType; ", contentId: "; contentId

    ' liveFeed / sportsEvent are the Roku live types; others are accepted too
    ' so any request lands on the stream instead of an error
    m.scene.callFunc("playLive")
end sub
