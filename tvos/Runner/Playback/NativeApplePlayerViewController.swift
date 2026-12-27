import CoreText
import QuartzCore
import SwiftUI
import UIKit

#if os(iOS)
import AVKit
import MediaPlayer
#endif

private func ticked(_ title: String, _ on: Bool) -> String { on ? "\u{2713} " + title : title }

/// The scrim behind the paused description, darkest on the side its text sits.
private final class PauseScrimView: UIView {
    override class var layerClass: AnyClass { CAGradientLayer.self }
}

final class NativeApplePlayerViewController: UIViewController {
    private let player: AetherPlayerWrapper
    /// Everything the viewer does that Dart has to act on.
    var onEvent: (([String: Any]) -> Void)?
    var baseSubtitlePos = 92
    private var didAttachSurface = false
    /// Set while the channel takes the player off screen for Flutter UI, so
    /// leaving the window doesn't stop playback or count as the user exiting.
    var keepsPlayingWhileHidden = false
    private var isOnScreen = false
    /// A message that arrived while the player was on its way onto the screen,
    /// which UIKit won't present over yet.
    private var pendingMessage: (() -> Void)?
    private var updateTimer: Timer?
    private var lastShowAt: TimeInterval = 0
    private var osdDismissed = false
    private var osdShown = false
    private weak var delayPanel: SubtitleDelayPanelViewController?
    private var audioDelayTimer: Timer?
    private var subtitlesRaised = false

    private var skipForwardMs = 30000
    private var skipBackMs = 10000
    private enum ClickpadSeekMode: String {
        case always, controlsVisible, pausedOnly
    }
    private var clickpadSeekMode: ClickpadSeekMode = .always
    private var panScrubBlockedUntilEnd = false
    private var audioTracks: [PlayerTrackOption] = []
    private var subtitleTracks: [PlayerTrackOption] = []
    private var subtitleMenu = SubtitleMenuModel()
    private var streamInfoSections: [[String: Any]] = []
    private var streamInfoTitle = "Playback Information"
    private var streamInfoDroppedFramesLabel = "Dropped Frames"
    private var hasCast = false
    private var canCast = false
    /// How much the controls are dimmed over an HDR picture, from 0 to 1.
    private var controlsDimming: CGFloat = 0
    private var hideDelay: TimeInterval = 5
    /// The zoom setting last applied, so a later push doesn't undo a change
    /// made on the player.
    private var appliedZoom: ZoomMode?
    /// Set while the host steps back a little on play, so it has to do the
    /// resuming.
    private var rewindsOnPlay = false
    private var quickSubtitleToggle = false
    private var subtitleHoldTimer: Timer?
    private var stats: PlaybackStatsInfo?
    private var statsHost: UIHostingController<PlaybackStatsOverlay>?
    private var castPeople: [PlayerPerson] = []
    private var canFavorite = false
    private var isFavorite = false
    private var canDownloadSubtitles = false
    private var canBrowseEpisodes = false
    private var canBrowseQueue = false
    private weak var episodeBrowser: EpisodeBrowserViewController?
    /// The searching / downloading alert. Dart raises and clears it, so both
    /// halves of the flow report their own ending instead of the search one
    /// falling through to "No Subtitles Found" whatever went wrong.
    private weak var subtitleProgressAlert: UIAlertController?
    // Alert action handlers, kept so the session remote can run them.
    private var remoteMenuActions: [ObjectIdentifier: (UIAlertAction) -> Void] = [:]
    private var remoteMenuTransition = false
    private var pendingRemoteMenuCommands: [String] = []
    /// The buttons the player button settings left switched on, in the order
    /// the user put them in. Nil until the Dart side sends one, and the row
    /// offers everything until then.
    private var osdButtonOrder: [String]?
    private var syncPlay: SyncPlayGroup?
    private var sleepTimer: SleepTimerMenu?
    private var party: WatchPartyState?
    private let partyOverlay = WatchPartyOverlayView()
    private weak var partyPanel: WatchPartyPanelViewController?
    #if os(iOS)
    /// Set by a key press and cleared by a touch, so the focus ring only shows
    /// to someone using a keyboard.
    private var keyboardDriven = false
    #endif
    private var stillWatchingShown = false
    private var selectedBitrateMbps = -1
    private var logoUrlString = ""
    private var headerPrimary = ""
    private var headerSecondary = ""
    private var hasLogo = false

    private let trickplay = TrickplayStore()

    // The Next Up card, skip button, and Still Watching prompt are pure
    // renderers. The Dart side owns every decision (when to show, the
    // authoritative countdown, what a press does) so tvOS behaves exactly
    // like the Flutter player. The card only draws the countdown.
    private var nextUp: NextUp?
    private var nextUpHost: UIHostingController<NextUpCard>?
    private var nextUpVisible: Bool { nextUp != nil }

    private var pauseOverview: String?

    private var skipSegmentActive = false
    private var cinemaSkipActive = false
    private var cinemaSkipGeneration = 0
    private var skipBottomConstraint: NSLayoutConstraint?
    private let skipSegmentButton = UIView()
    private let skipSegmentGlass = UIVisualEffectView(effect: UIBlurEffect(style: .dark))
    private let skipSegmentRow = UIStackView()
    private let skipSegmentIcon = UIImageView()
    private let skipSegmentLabel = UILabel()
    private let skipSegmentTimerLabel = UILabel()
    private let skipSegmentRingContainer = UIView()
    private let skipSegmentRingTrack = CAShapeLayer()
    private let skipSegmentRing = CAShapeLayer()
    private let skipSegmentRingNumber = UILabel()
    private let skipSegmentRingIcon = UIImageView()
    private var skipSegmentStartMs = 0
    private var skipSegmentEndMs = 0
    private var skipSegmentCountdownStyle = "none"
    private let skipRingSize: CGFloat = 72

    private let loadingOverlay = UIView()
    private let loadingSpinner = UIActivityIndicatorView(style: .large)
    private var loadingDismissed = false
    private let subtitleLoadingPill = UIView()
    private let subtitleLoadingSpinner = UIActivityIndicatorView(style: .medium)
    private let subtitleLoadingLabel = UILabel()
    private var subtitleLoadingSince: CFTimeInterval?
    private var subtitleLoadingAboveOsd: NSLayoutConstraint?
    private var subtitleLoadingInCorner: NSLayoutConstraint?

    private(set) var isLive = false
    private var liveProgram: LiveProgram?
    /// Set while the airing on now can be recorded. It says whether a series
    /// rule covers it and whether it has a timer of its own, which means it's
    /// recording.
    private var liveRecord: (series: Bool, timer: Bool)?
    /// The rotation lock a live player on a phone or tablet carries, true
    /// while it holds landscape. Nil leaves its button out.
    private var orientationLock: Bool?
    private var liveChannelNumber = ""
    private var channelList: [ChannelCarouselEntry] = []
    private var selectedChannelIndex = 0
    private weak var channelCarousel: ChannelCarouselOverlayViewController?
    private var streamStats: [(label: String, value: String)] = []

    private lazy var scrub = ScrubSession(player: player, trickplay: trickplay)
    private var scrubHoldTimer: Timer?
    private var scrubHoldForward = false
    private var scrubHoldStart: TimeInterval = 0
    private var panScrubEngaged = false
    private var panScrubLastTranslationX: CGFloat = 0
    private var panScrubFollowsFinger = false
    // A touch pan borrows the scrubber zone while it runs. The zone the user
    // was in is restored when the pan ends so the control bar stays reachable.
    private var zoneBeforePanScrub: Zone?

    /// The transport sits in a glass capsule beside the timeline, and the rest
    /// of the buttons in a glass dock above its right end.
    private enum Zone { case scrubber, buttons, dock }
    private typealias ControlId = PlayerControlId
    private var focusedZone: Zone = .buttons
    private var focusedControlIndex = 0
    private var focusedDockIndex = 0
    /// The transport capsule's buttons.
    private var controls: [ControlId] = []
    private var dockControls: [ControlId] = []
    /// The buttons the dock had no room for, listed by its More button.
    private var moreControls: [ControlId] = []
    private var controlViews: [ControlId: UIView] = [:]
    private var controlIcons: [ControlId: UIImageView] = [:]

    private let osdContainer = UIView()
    private let gradientLayer = CAGradientLayer()
    private let scrubber = UIProgressView(progressViewStyle: .default)
    private let scrubKnob = UIView()
    private let belowLeftLabel = UILabel()
    private let belowRightLabel = UILabel()
    /// The time slots that don't sit at the ends of the timeline, joined into
    /// one line under the title.
    private let metaLabel = UILabel()
    private let titleBlock = UIStackView()
    private let chapterOverlay = UIView()
    private let transportGlass = NativeApplePlayerViewController.makeGlass(
        radius: (NativeApplePlayerViewController.controlSize + 16) / 2)
    private let transportStack = UIStackView()
    private let dockGlass = NativeApplePlayerViewController.makeGlass(
        radius: (NativeApplePlayerViewController.controlSize + 16) / 2)
    private let dockStack = UIStackView()
    private let timelineGlass = NativeApplePlayerViewController.makeGlass(
        radius: NativeApplePlayerViewController.timelineHeight / 2)
    private var timelineAfterTransport: NSLayoutConstraint?
    private var timelineAtMargin: NSLayoutConstraint?

    #if os(iOS)
    /// The whole player is shrunk to fit a phone or tablet, so everything is
    /// drawn larger to stay a comfortable size to read and tap once scaled.
    private static let controlSize: CGFloat = 104
    private static let timelineHeight: CGFloat = 112
    private static let barHeight: CGFloat = 16
    private static let timeFontSize: CGFloat = 30
    private static let metaFontSize: CGFloat = 30
    private static let bottomInset: CGFloat = 48
    #else
    private static let controlSize: CGFloat = 80
    private static let timelineHeight: CGFloat = 96
    private static let barHeight: CGFloat = 14
    private static let timeFontSize: CGFloat = 28
    private static let metaFontSize: CGFloat = 26
    private static let bottomInset: CGFloat = 64
    #endif
    private static let margin: CGFloat = 96
    private static let dockCapacity = 5
    private static var controlScale: CGFloat { controlSize / 64 }
    /// How far up the skip button sits while the controls are on screen, clear
    /// of the dock.
    private static var skipRaisedInset: CGFloat {
        bottomInset + timelineHeight + 20 + controlSize + 16 + 20
    }
    private static let skipRestingInset: CGFloat = 120
    /// The highest the subtitles sit while the controls are up, as a percent
    /// of the height, so they clear the title and the dock.
    #if os(iOS)
    private static let subtitleRaisedPosition = 58
    #else
    private static let subtitleRaisedPosition = 62
    #endif
    #if os(iOS)
    /// Set from Dart. Off, the transport sits in the middle of the picture the
    /// way the Flutter player draws it on a touch screen.
    private var transportDocked = true
    private let centerTransport = UIStackView()
    private var centerTransportY: NSLayoutConstraint?
    /// Holds the picture, so it can keep clear of the camera housing and of
    /// the fold while the rest of the player still fills the screen.
    private let pictureView = UIView()
    private var keepClearOfIsland = false
    /// A folding phone stands half open, with the picture on its upper half.
    private var splitAtFold = false
    private var controlsLockAllowed = false
    private let lockButtonGlass = NativeApplePlayerViewController.makeGlass(radius: 52)
    private let lockedOverlay = UIView()
    private let unlockLabel = UILabel()
    private var builtCenterControls: [ControlId] = []
    /// Set from Dart: the volume and brightness swipes setting, and whether
    /// their indicators sit on the side opposite the swipe.
    private var swipeGesturesEnabled = false
    private var gestureIndicatorsInverted = false
    private var swipeSeekEnabled = true
    private var touchPanSeeks = true
    private var panDirectionDecided = false
    private var panStartInWindow = CGPoint.zero
    private var verticalSwipe: (isVolume: Bool, startValue: Float)?
    /// The brightness before the first swipe changed it, put back when the
    /// player closes or the app goes to the background.
    private var brightnessBeforeSwipe: (screen: UIScreen, value: CGFloat)?
    private let brightnessIndicator = GestureIndicatorView()
    private let volumeIndicator = GestureIndicatorView()
    private let speedHold = UILongPressGestureRecognizer()
    private var pictureTaps: [UIGestureRecognizer] = []
    /// The speed to go back to when a hold for 2x ends.
    private var speedBeforeHold: Double?
    private let speedHoldIndicator = UILabel()
    /// Kept in the view because UIKit raises its own volume HUD over the
    /// player otherwise, and its slider is the only way to set the volume.
    private let volumeView = MPVolumeView(frame: CGRect(x: -400, y: -400, width: 200, height: 40))
    #endif
    private let reconnectView = UIStackView()
    private let reconnectSpinner = UIActivityIndicatorView(style: .large)
    private let reconnectLabel = UILabel()
    private var bufferingSince: CFTimeInterval?
    private let tooltipView = UIView()
    private let tooltipLabel = UILabel()

    private let trickplayContainer = UIView()
    private let trickplayImageView = UIImageView()
    private let trickplayStrip = UIView()
    private var trickplayStripTiles: [UIImageView] = []
    private let trickplayCover = UIImageView()

    private let osdScrim = UIView()
    private let topContainer = UIView()
    #if os(iOS)
    private let topGradientLayer = CAGradientLayer()
    private var bottomBarLeading: [NSLayoutConstraint] = []
    private var bottomBarTrailing: NSLayoutConstraint?
    private var skipTrailing: NSLayoutConstraint?
    private var closeTop: NSLayoutConstraint?
    #endif
    private let headerStack = UIStackView()
    private let logoImageView = UIImageView()
    private lazy var logoWidthConstraint = logoImageView.widthAnchor.constraint(
        equalToConstant: Self.logoMaxWidth)
    private static let logoHeight: CGFloat = 72
    private static let logoMaxWidth: CGFloat = 420
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()

    private let liveHeaderStack = UIStackView()
    private let liveChannelRow = UIStackView()
    private let channelBadge = PaddedLabel()
    private let channelNameLabel = UILabel()
    private let recordingDot = RecordingMarkView(diameter: 18)
    private let programLabel = UILabel()

    private let defaultAccent = UIColor(red: 0.9, green: 0.1, blue: 0.55, alpha: 1)
    private var glassActive = false
    private var hasThemeConfig = false
    private var glassAccent = UIColor(red: 0.04, green: 0.52, blue: 1.0, alpha: 1)
    private var glassRangeProgress = UIColor(red: 0.04, green: 0.52, blue: 1.0, alpha: 1)
    private var glassRangeTrack = UIColor(white: 1, alpha: 0.2)
    private var glassSurface = UIColor(white: 1, alpha: 0.12)
    private var glassSurfaceVariant = UIColor(red: 0.145, green: 0.145, blue: 0.145, alpha: 1)
    private var glassOnSurface = UIColor.white
    // Dart pushes the accent for every theme, not only glass ones, so this is
    // the accent every prompt surface renders with. The pink constant only
    // covers the window before the first theme config arrives.
    private var themeAccent: UIColor { hasThemeConfig ? glassAccent : defaultAccent }
    private var promptStrings = PromptStrings()
    private let statsStack = UIStackView()

    private let pauseOverlay = PauseScrimView()
    private let pauseHeaderLabel = UILabel()
    private let pauseTitleLabel = UILabel()
    private let pauseTextLabel = UILabel()
    private var pauseUnit: CGFloat = 0
    private var pausedWithDescription = false
    private var pauseScaledConstraints: [(constraint: NSLayoutConstraint, points: CGFloat)] = []

    private var chapters: [PlayerChapter] = []
    private var showChapterMarkers = false

    private var timeSlots = TimeSlotConfig()

    init(player: AetherPlayerWrapper) {
        self.player = player
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        #if os(iOS)
        // Clear until the video shows, so the app's own loading screen does.
        view.backgroundColor = .clear
        pictureView.frame = view.bounds
        pictureView.isUserInteractionEnabled = false
        pictureView.alpha = 0
        view.addSubview(pictureView)
        player.attachVideoView(pictureView)
        #else
        view.backgroundColor = .black
        player.attachVideoView(view)
        #endif
        didAttachSurface = true
        setupScrub()
        setupOsd()
        #if os(tvOS)
        setupSwipeGestures()
        #else
        setupTouchGestures()
        setupCenterTransport()
        #endif
        rebuildControls()
        layoutHeader()
        rebuildStats()
        restyleForTheme()
        setupPartyOverlay()
        #if os(iOS)
        setupLockedOverlay()
        #endif
    }

    private func setupPartyOverlay() {
        partyOverlay.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(partyOverlay)
        NSLayoutConstraint.activate([
            partyOverlay.topAnchor.constraint(equalTo: view.topAnchor),
            partyOverlay.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            partyOverlay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            partyOverlay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        ])
    }

    func applyThemeConfig(_ args: [String: Any]) {
        glassActive = (args["isGlass"] as? Bool) ?? false
        hasThemeConfig = true
        if let v = (args["accent"] as? NSNumber)?.intValue {
            glassAccent = Self.color(fromARGB: v)
        }
        if let v = (args["surface"] as? NSNumber)?.intValue {
            glassSurface = Self.color(fromARGB: v)
        }
        if let v = (args["surfaceVariant"] as? NSNumber)?.intValue {
            glassSurfaceVariant = Self.color(fromARGB: v)
        }
        if let v = (args["onSurface"] as? NSNumber)?.intValue {
            glassOnSurface = Self.color(fromARGB: v)
        }
        if let v = (args["rangeProgress"] as? NSNumber)?.intValue {
            glassRangeProgress = Self.color(fromARGB: v)
        }
        if let v = (args["rangeTrack"] as? NSNumber)?.intValue {
            glassRangeTrack = Self.color(fromARGB: v)
        }
        if isViewLoaded {
            restyleForTheme()
        }
    }

    nonisolated static func color(fromARGB value: Int) -> UIColor {
        let a = CGFloat((value >> 24) & 0xFF) / 255.0
        let r = CGFloat((value >> 16) & 0xFF) / 255.0
        let g = CGFloat((value >> 8) & 0xFF) / 255.0
        let b = CGFloat(value & 0xFF) / 255.0
        return UIColor(red: r, green: g, blue: b, alpha: a)
    }

    /// Liquid Glass where the system has it, and a dark blur before iOS and
    /// tvOS 26.
    static func makeGlass(radius: CGFloat, tint: UIColor? = nil) -> UIVisualEffectView {
        let glass: UIVisualEffectView
        if #available(iOS 26.0, tvOS 26.0, *) {
            #if os(iOS)
            // Clear glass shows the picture through it, with a light tint for the
            // white symbols. A menu brings its own tint and stays frosted, so its
            // text can be read.
            let effect = UIGlassEffect(style: tint == nil ? .clear : .regular)
            effect.tintColor = tint ?? UIColor(white: 0, alpha: 0.3)
            #else
            let effect = UIGlassEffect(style: .regular)
            effect.tintColor = tint
            #endif
            glass = UIVisualEffectView(effect: effect)
            glass.cornerConfiguration = .corners(radius: .fixed(Double(radius)))
        } else {
            glass = UIVisualEffectView(effect: UIBlurEffect(style: .dark))
            glass.layer.cornerRadius = radius
            glass.layer.cornerCurve = .continuous
        }
        // Glass turns milky while the device is in light mode.
        glass.overrideUserInterfaceStyle = .dark
        glass.clipsToBounds = true
        glass.translatesAutoresizingMaskIntoConstraints = false
        return glass
    }

    func applyTimeSlots(_ args: [String: Any]) {
        timeSlots.apply(args)
        if isViewLoaded {
            renderProgress()
        }
    }

    func applyPromptStrings(_ args: [String: Any]) {
        promptStrings.apply(args)
        if isViewLoaded {
            pauseHeaderLabel.text = promptStrings.paused.uppercased()
            #if os(iOS)
            unlockLabel.text = promptStrings.label("longPressToUnlock")
            #endif
            subtitleLoadingLabel.text = promptStrings.fetchingSubtitles
        }
    }

    private func restyleForTheme() {
        let accent = themeAccent
        scrubber.progressTintColor = glassActive ? glassRangeProgress : accent
        channelBadge.backgroundColor = accent
        skipSegmentButton.layer.borderColor = accent.cgColor
        skipSegmentIcon.tintColor = accent
        skipSegmentRingIcon.tintColor = accent
        skipSegmentRing.strokeColor = accent.cgColor
    }

    private func setupOsd() {
        osdScrim.translatesAutoresizingMaskIntoConstraints = false
        osdScrim.backgroundColor = UIColor(white: 0, alpha: 0.12)
        osdScrim.alpha = 0
        view.addSubview(osdScrim)
        NSLayoutConstraint.activate([
            osdScrim.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            osdScrim.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            osdScrim.topAnchor.constraint(equalTo: view.topAnchor),
            osdScrim.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])

        topContainer.translatesAutoresizingMaskIntoConstraints = false
        topContainer.alpha = 0
        view.addSubview(topContainer)
        NSLayoutConstraint.activate([
            topContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            topContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            topContainer.topAnchor.constraint(equalTo: view.topAnchor),
            topContainer.heightAnchor.constraint(equalToConstant: 220),
        ])
        #if os(iOS)
        // Only a touch screen puts buttons along the top, so only it needs the shade.
        topGradientLayer.colors = [
            UIColor(white: 0, alpha: 0.5).cgColor,
            UIColor.clear.cgColor,
        ]
        topContainer.layer.addSublayer(topGradientLayer)
        #endif

        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        logoImageView.contentMode = .scaleAspectFit
        logoImageView.heightAnchor.constraint(equalToConstant: Self.logoHeight).isActive = true
        // Sized to the logo's own shape, so aspect fit has no spare width to center it in.
        logoWidthConstraint.isActive = true

        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.font = .systemFont(ofSize: 42, weight: .bold)
        titleLabel.textColor = .white
        titleLabel.numberOfLines = 1

        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.font = .systemFont(ofSize: 28, weight: .semibold)
        subtitleLabel.textColor = UIColor(white: 1, alpha: 0.75)
        subtitleLabel.numberOfLines = 1

        headerStack.translatesAutoresizingMaskIntoConstraints = false
        headerStack.axis = .vertical
        headerStack.alignment = .leading
        headerStack.spacing = 10

        metaLabel.translatesAutoresizingMaskIntoConstraints = false
        metaLabel.font = .systemFont(ofSize: Self.metaFontSize, weight: .semibold)
        metaLabel.textColor = UIColor(white: 1, alpha: 0.82)
        metaLabel.numberOfLines = 1

        osdContainer.translatesAutoresizingMaskIntoConstraints = false
        osdContainer.alpha = 0
        view.addSubview(osdContainer)

        gradientLayer.colors = [
            UIColor.clear.cgColor,
            UIColor(white: 0, alpha: 0.78).cgColor,
        ]
        osdContainer.layer.addSublayer(gradientLayer)

        titleBlock.translatesAutoresizingMaskIntoConstraints = false
        titleBlock.axis = .vertical
        titleBlock.alignment = .leading
        titleBlock.spacing = 12
        titleBlock.addArrangedSubview(headerStack)
        titleBlock.addArrangedSubview(metaLabel)
        osdContainer.addSubview(titleBlock)

        for (glass, stack) in [(transportGlass, transportStack), (dockGlass, dockStack)] {
            osdContainer.addSubview(glass)
            stack.translatesAutoresizingMaskIntoConstraints = false
            stack.axis = .horizontal
            stack.alignment = .center
            stack.spacing = 6
            glass.contentView.addSubview(stack)
            NSLayoutConstraint.activate([
                stack.leadingAnchor.constraint(equalTo: glass.contentView.leadingAnchor, constant: 8),
                stack.trailingAnchor.constraint(equalTo: glass.contentView.trailingAnchor, constant: -8),
                stack.centerYAnchor.constraint(equalTo: glass.contentView.centerYAnchor),
                glass.heightAnchor.constraint(equalToConstant: Self.controlSize + 16),
            ])
        }
        osdContainer.addSubview(timelineGlass)

        tooltipView.backgroundColor = UIColor(white: 0, alpha: 0.78)
        tooltipView.layer.cornerRadius = 8
        tooltipView.isHidden = true
        osdContainer.addSubview(tooltipView)
        tooltipLabel.font = .systemFont(ofSize: 24, weight: .medium)
        tooltipLabel.textColor = .white
        tooltipView.addSubview(tooltipLabel)

        let timeline = timelineGlass.contentView
        scrubber.translatesAutoresizingMaskIntoConstraints = false
        scrubber.progressTintColor = UIColor(red: 0.9, green: 0.1, blue: 0.55, alpha: 1)
        scrubber.trackTintColor = UIColor(white: 1, alpha: 0.28)
        scrubber.layer.cornerRadius = Self.barHeight / 2
        scrubber.clipsToBounds = true
        timeline.addSubview(scrubber)

        chapterOverlay.translatesAutoresizingMaskIntoConstraints = false
        chapterOverlay.isUserInteractionEnabled = false
        chapterOverlay.layer.cornerRadius = Self.barHeight / 2
        chapterOverlay.clipsToBounds = true
        timeline.addSubview(chapterOverlay)

        let knob = Self.barHeight * 2
        scrubKnob.translatesAutoresizingMaskIntoConstraints = false
        scrubKnob.isUserInteractionEnabled = false
        scrubKnob.backgroundColor = .white
        scrubKnob.layer.cornerRadius = knob / 2
        scrubKnob.layer.shadowColor = UIColor.black.cgColor
        scrubKnob.layer.shadowOpacity = 0.4
        scrubKnob.layer.shadowRadius = 4
        scrubKnob.layer.shadowOffset = CGSize(width: 0, height: 2)
        timeline.addSubview(scrubKnob)

        let timeFont = UIFont.monospacedDigitSystemFont(ofSize: Self.timeFontSize, weight: .semibold)
        for label in [belowLeftLabel, belowRightLabel] {
            label.translatesAutoresizingMaskIntoConstraints = false
            label.font = timeFont
            label.setContentHuggingPriority(.required, for: .horizontal)
            label.setContentCompressionResistancePriority(.required, for: .horizontal)
            timeline.addSubview(label)
        }
        belowLeftLabel.textColor = .white
        belowRightLabel.textColor = UIColor(white: 1, alpha: 0.75)

        let afterTransport = timelineGlass.leadingAnchor.constraint(
            equalTo: transportGlass.trailingAnchor, constant: 20)
        timelineAfterTransport = afterTransport
        let atMargin = timelineGlass.leadingAnchor.constraint(
            equalTo: osdContainer.leadingAnchor, constant: Self.margin)
        timelineAtMargin = atMargin
        let timelineTrailing = timelineGlass.trailingAnchor.constraint(
            equalTo: osdContainer.trailingAnchor, constant: -Self.margin)
        let transportLeading = transportGlass.leadingAnchor.constraint(
            equalTo: osdContainer.leadingAnchor, constant: Self.margin)
        let titleLeading = titleBlock.leadingAnchor.constraint(
            equalTo: osdContainer.leadingAnchor, constant: Self.margin)
        #if os(iOS)
        bottomBarLeading = [atMargin, transportLeading, titleLeading]
        bottomBarTrailing = timelineTrailing
        #endif

        NSLayoutConstraint.activate([
            osdContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            osdContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            osdContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            osdContainer.heightAnchor.constraint(equalToConstant: 480),

            timelineTrailing,
            timelineGlass.bottomAnchor.constraint(
                equalTo: osdContainer.bottomAnchor, constant: -Self.bottomInset),
            timelineGlass.heightAnchor.constraint(equalToConstant: Self.timelineHeight),
            afterTransport,

            transportLeading,
            transportGlass.centerYAnchor.constraint(equalTo: timelineGlass.centerYAnchor),

            dockGlass.trailingAnchor.constraint(equalTo: timelineGlass.trailingAnchor),
            dockGlass.bottomAnchor.constraint(equalTo: timelineGlass.topAnchor, constant: -20),

            titleLeading,
            titleBlock.trailingAnchor.constraint(
                lessThanOrEqualTo: dockGlass.leadingAnchor, constant: -40),
            titleBlock.bottomAnchor.constraint(equalTo: timelineGlass.topAnchor, constant: -24),

            belowLeftLabel.leadingAnchor.constraint(equalTo: timeline.leadingAnchor, constant: 34),
            belowLeftLabel.centerYAnchor.constraint(equalTo: timeline.centerYAnchor),
            belowRightLabel.trailingAnchor.constraint(equalTo: timeline.trailingAnchor, constant: -34),
            belowRightLabel.centerYAnchor.constraint(equalTo: timeline.centerYAnchor),

            scrubber.leadingAnchor.constraint(equalTo: belowLeftLabel.trailingAnchor, constant: 28),
            scrubber.trailingAnchor.constraint(equalTo: belowRightLabel.leadingAnchor, constant: -28),
            scrubber.centerYAnchor.constraint(equalTo: timeline.centerYAnchor),
            scrubber.heightAnchor.constraint(equalToConstant: Self.barHeight),

            chapterOverlay.leadingAnchor.constraint(equalTo: scrubber.leadingAnchor),
            chapterOverlay.trailingAnchor.constraint(equalTo: scrubber.trailingAnchor),
            chapterOverlay.centerYAnchor.constraint(equalTo: scrubber.centerYAnchor),
            chapterOverlay.heightAnchor.constraint(equalToConstant: Self.barHeight),

            scrubKnob.widthAnchor.constraint(equalToConstant: knob),
            scrubKnob.heightAnchor.constraint(equalToConstant: knob),
            scrubKnob.centerYAnchor.constraint(equalTo: scrubber.centerYAnchor),
            scrubKnob.centerXAnchor.constraint(equalTo: scrubber.leadingAnchor),
        ])

        setupTrickplay()
        setupPauseOverlay()
        setupLiveOverlays()
        setupReconnectOverlay()
        setupSkipSegment()
        setupSubtitleLoadingPill()
        setupLoadingOverlay()
    }

    private func setupReconnectOverlay() {
        reconnectView.translatesAutoresizingMaskIntoConstraints = false
        reconnectView.axis = .vertical
        reconnectView.alignment = .center
        reconnectView.spacing = 32
        reconnectView.isHidden = true
        reconnectView.isUserInteractionEnabled = false
        reconnectSpinner.color = themeAccent
        reconnectSpinner.hidesWhenStopped = true
        reconnectLabel.font = .systemFont(ofSize: 32, weight: .semibold)
        reconnectLabel.textColor = .white
        reconnectView.addArrangedSubview(reconnectSpinner)
        reconnectView.addArrangedSubview(reconnectLabel)
        view.insertSubview(reconnectView, belowSubview: osdScrim)
        #if os(iOS)
        // Between the play button a touch screen draws in the middle and the
        // timeline.
        let below: CGFloat = 160
        #else
        let below: CGFloat = 0
        #endif
        NSLayoutConstraint.activate([
            reconnectView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            reconnectView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: below),
        ])
    }

    func setReconnecting(_ label: String?) {
        reconnectLabel.text = label ?? ""
        updateBuffering()
    }

    /// The spinner a stall brings up. A short one isn't worth flashing it for.
    private func updateBuffering() {
        let now = CACurrentMediaTime()
        switch player.state {
        case .buffering, .opening: bufferingSince = bufferingSince ?? now
        default: bufferingSince = nil
        }
        let stalled = loadingDismissed && bufferingSince.map { now - $0 >= 0.7 } ?? false
        let waiting = stalled || reconnectLabel.text?.isEmpty == false
        guard reconnectView.isHidden == waiting else { return }
        reconnectView.isHidden = !waiting
        if waiting {
            reconnectSpinner.startAnimating()
        } else {
            reconnectSpinner.stopAnimating()
        }
    }

    private func setupLoadingOverlay() {
        // The app's own loading screen shows through on a phone or tablet.
        #if os(tvOS)
        loadingOverlay.translatesAutoresizingMaskIntoConstraints = false
        loadingOverlay.backgroundColor = .black
        view.addSubview(loadingOverlay)
        loadingSpinner.translatesAutoresizingMaskIntoConstraints = false
        loadingSpinner.color = .white
        loadingSpinner.hidesWhenStopped = true
        loadingOverlay.addSubview(loadingSpinner)
        NSLayoutConstraint.activate([
            loadingOverlay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            loadingOverlay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            loadingOverlay.topAnchor.constraint(equalTo: view.topAnchor),
            loadingOverlay.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            loadingSpinner.centerXAnchor.constraint(equalTo: loadingOverlay.centerXAnchor),
            loadingSpinner.centerYAnchor.constraint(equalTo: loadingOverlay.centerYAnchor),
        ])
        loadingSpinner.startAnimating()
        #endif
    }

    // Shown while the chosen external subtitle downloads, which takes a while
    // when the server has to extract it first. It sits above the controls when
    // they're up and drops to the corner when they hide, so it stays in view
    // for the whole wait.
    private func setupSubtitleLoadingPill() {
        subtitleLoadingPill.translatesAutoresizingMaskIntoConstraints = false
        subtitleLoadingPill.backgroundColor = UIColor(white: 0, alpha: 0.55)
        subtitleLoadingPill.layer.cornerRadius = 16
        subtitleLoadingPill.isHidden = true
        view.addSubview(subtitleLoadingPill)

        subtitleLoadingSpinner.color = .white
        subtitleLoadingSpinner.hidesWhenStopped = true
        subtitleLoadingLabel.font = .systemFont(ofSize: 26, weight: .semibold)
        subtitleLoadingLabel.textColor = UIColor(white: 1, alpha: 0.85)
        subtitleLoadingLabel.text = promptStrings.fetchingSubtitles

        let row = UIStackView(arrangedSubviews: [subtitleLoadingSpinner, subtitleLoadingLabel])
        row.translatesAutoresizingMaskIntoConstraints = false
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = 12
        subtitleLoadingPill.addSubview(row)

        let aboveOsd = subtitleLoadingPill.bottomAnchor.constraint(
            equalTo: titleBlock.topAnchor, constant: -16)
        subtitleLoadingAboveOsd = aboveOsd
        subtitleLoadingInCorner = subtitleLoadingPill.bottomAnchor.constraint(
            equalTo: view.bottomAnchor, constant: -56)
        NSLayoutConstraint.activate([
            subtitleLoadingPill.leadingAnchor.constraint(
                equalTo: view.leadingAnchor, constant: 90),
            aboveOsd,
            row.leadingAnchor.constraint(equalTo: subtitleLoadingPill.leadingAnchor, constant: 18),
            row.trailingAnchor.constraint(
                equalTo: subtitleLoadingPill.trailingAnchor, constant: -22),
            row.topAnchor.constraint(equalTo: subtitleLoadingPill.topAnchor, constant: 10),
            row.bottomAnchor.constraint(equalTo: subtitleLoadingPill.bottomAnchor, constant: -10),
        ])
    }

    private func updateSubtitleLoadingPill(osdShown: Bool) {
        let now = CACurrentMediaTime()
        if loadingDismissed && player.isSubtitleLoading {
            if subtitleLoadingSince == nil { subtitleLoadingSince = now }
        } else {
            subtitleLoadingSince = nil
        }
        // A cached subtitle answers inside half a second and shouldn't flash it.
        let show = subtitleLoadingSince.map { now - $0 >= 0.5 } ?? false
        if subtitleLoadingPill.isHidden == show {
            subtitleLoadingPill.isHidden = !show
            if show {
                subtitleLoadingSpinner.startAnimating()
            } else {
                subtitleLoadingSpinner.stopAnimating()
            }
        }
        guard let aboveOsd = subtitleLoadingAboveOsd,
            let inCorner = subtitleLoadingInCorner,
            aboveOsd.isActive != osdShown
        else { return }
        if osdShown {
            inCorner.isActive = false
            aboveOsd.isActive = true
        } else {
            aboveOsd.isActive = false
            inCorner.isActive = true
        }
        if show {
            UIView.animate(withDuration: 0.25) { self.view.layoutIfNeeded() }
        }
    }

    private func updateLoadingOverlay() {
        guard !loadingDismissed else { return }
        // A resume seeds currentTime with its start position before the
        // stream opens, so time alone doesn't count while still opening.
        let advanced = player.currentTime > 0 && player.state != .opening
        if advanced || player.state == .playing || player.state == .error {
            loadingDismissed = true
            loadingSpinner.stopAnimating()
            #if os(iOS)
            view.backgroundColor = .black
            pictureView.alpha = 1
            onEvent?(["event": "pictureShown"])
            #endif
            UIView.animate(withDuration: 0.25) {
                if self.osdShown { self.setOsdShown(true) }
                self.loadingOverlay.alpha = 0
            } completion: { _ in
                self.loadingOverlay.isHidden = true
            }
        }
    }

    // Mirrors the Flutter SkipSegmentOverlay at the same 2x scale the Next Up
    // card uses: a glass capsule with an accent focus ring, skip icon, label,
    // optional inline timer, and an optional countdown ring that tracks the
    // segment off the player position.
    private func setupSkipSegment() {
        skipSegmentButton.translatesAutoresizingMaskIntoConstraints = false
        skipSegmentButton.layer.borderWidth = 4
        skipSegmentButton.layer.borderColor = themeAccent.cgColor
        skipSegmentButton.clipsToBounds = true
        skipSegmentButton.isHidden = true
        view.addSubview(skipSegmentButton)

        skipSegmentGlass.translatesAutoresizingMaskIntoConstraints = false
        skipSegmentButton.addSubview(skipSegmentGlass)

        skipSegmentRow.translatesAutoresizingMaskIntoConstraints = false
        skipSegmentRow.axis = .horizontal
        skipSegmentRow.alignment = .center
        skipSegmentButton.addSubview(skipSegmentRow)

        let iconConfig = UIImage.SymbolConfiguration(pointSize: 34, weight: .semibold)
        skipSegmentIcon.image = UIImage(systemName: "forward.end.fill", withConfiguration: iconConfig)
        skipSegmentIcon.tintColor = themeAccent

        skipSegmentLabel.font = .systemFont(ofSize: 30, weight: .semibold)
        skipSegmentLabel.textColor = .white

        skipSegmentTimerLabel.font = .monospacedDigitSystemFont(ofSize: 28, weight: .semibold)
        skipSegmentTimerLabel.textColor = UIColor(white: 1, alpha: 0.5)

        skipSegmentRingContainer.translatesAutoresizingMaskIntoConstraints = false
        let ringPath = UIBezierPath(
            arcCenter: CGPoint(x: skipRingSize / 2, y: skipRingSize / 2),
            radius: skipRingSize / 2 - 3,
            startAngle: -.pi / 2,
            endAngle: .pi * 1.5,
            clockwise: true)
        for layer in [skipSegmentRingTrack, skipSegmentRing] {
            layer.fillColor = UIColor.clear.cgColor
            layer.lineWidth = 6
            layer.frame = CGRect(x: 0, y: 0, width: skipRingSize, height: skipRingSize)
            layer.path = ringPath.cgPath
            skipSegmentRingContainer.layer.addSublayer(layer)
        }
        skipSegmentRingTrack.strokeColor = UIColor(white: 1, alpha: 0.16).cgColor
        skipSegmentRing.strokeColor = themeAccent.cgColor

        skipSegmentRingNumber.translatesAutoresizingMaskIntoConstraints = false
        skipSegmentRingNumber.font = .monospacedDigitSystemFont(ofSize: 28, weight: .semibold)
        skipSegmentRingNumber.textColor = .white
        skipSegmentRingContainer.addSubview(skipSegmentRingNumber)

        let ringIconConfig = UIImage.SymbolConfiguration(pointSize: 24, weight: .semibold)
        skipSegmentRingIcon.image = UIImage(systemName: "forward.end.fill", withConfiguration: ringIconConfig)
        skipSegmentRingIcon.tintColor = themeAccent
        skipSegmentRingIcon.translatesAutoresizingMaskIntoConstraints = false
        skipSegmentRingContainer.addSubview(skipSegmentRingIcon)

        for item in [skipSegmentIcon, skipSegmentLabel, skipSegmentTimerLabel, skipSegmentRingContainer] {
            skipSegmentRow.addArrangedSubview(item)
        }
        skipSegmentRow.setCustomSpacing(18, after: skipSegmentIcon)
        skipSegmentRow.setCustomSpacing(16, after: skipSegmentLabel)
        skipSegmentRow.setCustomSpacing(26, after: skipSegmentTimerLabel)

        let bottom = skipSegmentButton.bottomAnchor.constraint(
            equalTo: view.bottomAnchor, constant: -Self.skipRestingInset)
        skipBottomConstraint = bottom
        let skipTrailing = skipSegmentButton.trailingAnchor.constraint(
            equalTo: view.trailingAnchor, constant: -48)
        #if os(iOS)
        self.skipTrailing = skipTrailing
        #endif
        NSLayoutConstraint.activate([
            skipTrailing,
            bottom,
            skipSegmentGlass.topAnchor.constraint(equalTo: skipSegmentButton.topAnchor),
            skipSegmentGlass.bottomAnchor.constraint(equalTo: skipSegmentButton.bottomAnchor),
            skipSegmentGlass.leadingAnchor.constraint(equalTo: skipSegmentButton.leadingAnchor),
            skipSegmentGlass.trailingAnchor.constraint(equalTo: skipSegmentButton.trailingAnchor),
            skipSegmentRow.topAnchor.constraint(
                equalTo: skipSegmentButton.topAnchor, constant: 20),
            skipSegmentRow.bottomAnchor.constraint(
                equalTo: skipSegmentButton.bottomAnchor, constant: -20),
            skipSegmentRow.leadingAnchor.constraint(
                equalTo: skipSegmentButton.leadingAnchor, constant: 40),
            skipSegmentRow.trailingAnchor.constraint(
                equalTo: skipSegmentButton.trailingAnchor, constant: -32),
            skipSegmentRingContainer.widthAnchor.constraint(equalToConstant: skipRingSize),
            skipSegmentRingContainer.heightAnchor.constraint(equalToConstant: skipRingSize),
            skipSegmentRingNumber.centerXAnchor.constraint(
                equalTo: skipSegmentRingContainer.centerXAnchor),
            skipSegmentRingNumber.centerYAnchor.constraint(
                equalTo: skipSegmentRingContainer.centerYAnchor),
            skipSegmentRingIcon.centerXAnchor.constraint(
                equalTo: skipSegmentRingContainer.centerXAnchor),
            skipSegmentRingIcon.centerYAnchor.constraint(
                equalTo: skipSegmentRingContainer.centerYAnchor),
        ])
    }

    private func setupLiveOverlays() {
        channelBadge.translatesAutoresizingMaskIntoConstraints = false
        channelBadge.font = .systemFont(ofSize: 26, weight: .bold)
        channelBadge.textColor = .white
        channelBadge.backgroundColor = UIColor(red: 0.9, green: 0.1, blue: 0.55, alpha: 1)
        channelBadge.layer.cornerRadius = 6
        channelBadge.clipsToBounds = true
        channelBadge.setContentHuggingPriority(.required, for: .horizontal)

        channelNameLabel.translatesAutoresizingMaskIntoConstraints = false
        channelNameLabel.font = .systemFont(ofSize: 42, weight: .bold)
        channelNameLabel.textColor = .white
        channelNameLabel.numberOfLines = 1

        recordingDot.translatesAutoresizingMaskIntoConstraints = false
        recordingDot.isHidden = true
        recordingDot.setContentHuggingPriority(.required, for: .horizontal)
        recordingDot.setContentCompressionResistancePriority(.required, for: .horizontal)

        let spacer = UIView()
        spacer.translatesAutoresizingMaskIntoConstraints = false
        spacer.setContentHuggingPriority(.defaultLow, for: .horizontal)

        liveChannelRow.translatesAutoresizingMaskIntoConstraints = false
        liveChannelRow.axis = .horizontal
        liveChannelRow.alignment = .center
        liveChannelRow.spacing = 18
        liveChannelRow.addArrangedSubview(channelBadge)
        liveChannelRow.addArrangedSubview(channelNameLabel)
        liveChannelRow.addArrangedSubview(spacer)
        liveChannelRow.addArrangedSubview(recordingDot)

        programLabel.translatesAutoresizingMaskIntoConstraints = false
        programLabel.font = .systemFont(ofSize: 28, weight: .semibold)
        programLabel.textColor = UIColor(white: 1, alpha: 0.75)
        programLabel.numberOfLines = 1

        liveHeaderStack.translatesAutoresizingMaskIntoConstraints = false
        liveHeaderStack.axis = .vertical
        liveHeaderStack.alignment = .fill
        liveHeaderStack.spacing = 10
        liveHeaderStack.isHidden = true
        liveHeaderStack.addArrangedSubview(liveChannelRow)
        liveHeaderStack.addArrangedSubview(programLabel)
        titleBlock.insertArrangedSubview(liveHeaderStack, at: 1)

        statsStack.translatesAutoresizingMaskIntoConstraints = false
        statsStack.axis = .horizontal
        statsStack.alignment = .center
        statsStack.spacing = 12
        statsStack.isHidden = true
        osdContainer.addSubview(statsStack)

        NSLayoutConstraint.activate([
            statsStack.leadingAnchor.constraint(equalTo: timelineGlass.leadingAnchor),
            statsStack.bottomAnchor.constraint(
                equalTo: timelineGlass.topAnchor, constant: -10),
        ])
    }

    private func rebuildStats() {
        statsStack.arrangedSubviews.forEach {
            statsStack.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        for stat in streamStats {
            statsStack.addArrangedSubview(makeStatChip(stat.label, stat.value))
        }
        statsStack.isHidden = true
    }

    private func makeStatChip(_ label: String, _ value: String) -> UIView {
        let chip = UIView()
        chip.translatesAutoresizingMaskIntoConstraints = false
        chip.backgroundColor = UIColor(white: 1, alpha: 0.12)
        chip.layer.cornerRadius = 8
        let text = UILabel()
        text.translatesAutoresizingMaskIntoConstraints = false
        text.font = .systemFont(ofSize: 22, weight: .medium)
        text.textColor = .white
        text.text = "\(label): \(value)"
        chip.addSubview(text)
        NSLayoutConstraint.activate([
            text.leadingAnchor.constraint(equalTo: chip.leadingAnchor, constant: 14),
            text.trailingAnchor.constraint(equalTo: chip.trailingAnchor, constant: -14),
            text.topAnchor.constraint(equalTo: chip.topAnchor, constant: 8),
            text.bottomAnchor.constraint(equalTo: chip.bottomAnchor, constant: -8),
        ])
        return chip
    }

    private func setupTrickplay() {
        trickplayContainer.backgroundColor = .black
        trickplayContainer.layer.cornerRadius = 16
        trickplayContainer.layer.borderWidth = 2
        trickplayContainer.clipsToBounds = true
        trickplayContainer.isHidden = true
        osdContainer.addSubview(trickplayContainer)

        trickplayImageView.contentMode = .scaleAspectFill
        trickplayContainer.addSubview(trickplayImageView)

        trickplayStrip.isHidden = true
        osdContainer.addSubview(trickplayStrip)

        trickplayCover.backgroundColor = .black
        trickplayCover.isHidden = true
        view.insertSubview(trickplayCover, belowSubview: osdScrim)
    }

    private func setupPauseOverlay() {
        pauseOverlay.translatesAutoresizingMaskIntoConstraints = false
        pauseOverlay.alpha = 0
        pauseOverlay.isUserInteractionEnabled = false
        if let scrim = pauseOverlay.layer as? CAGradientLayer {
            scrim.colors = [
                UIColor(white: 0, alpha: 0.85).cgColor,
                UIColor(white: 0, alpha: 0.3).cgColor,
            ]
            scrim.startPoint = CGPoint(x: 0, y: 0.5)
            scrim.endPoint = CGPoint(x: 1, y: 0.5)
        }
        view.insertSubview(pauseOverlay, belowSubview: osdScrim)

        pauseHeaderLabel.text = promptStrings.paused.uppercased()
        pauseTitleLabel.lineBreakMode = .byTruncatingTail
        pauseTextLabel.numberOfLines = 8
        for label in [pauseHeaderLabel, pauseTitleLabel, pauseTextLabel] {
            label.translatesAutoresizingMaskIntoConstraints = false
            label.textColor = .white
            label.layer.shadowColor = UIColor.black.cgColor
            label.layer.shadowOpacity = 1
            label.layer.shadowOffset = .zero
            pauseOverlay.addSubview(label)
        }

        #if os(iOS)
        let edges = view.safeAreaLayoutGuide
        #else
        let edges: UIView = view
        #endif
        let leading = pauseHeaderLabel.leadingAnchor.constraint(equalTo: edges.leadingAnchor)
        let top = pauseHeaderLabel.topAnchor.constraint(equalTo: edges.topAnchor)
        let width = pauseHeaderLabel.widthAnchor.constraint(equalToConstant: 0)
        let titleGap = pauseTitleLabel.topAnchor.constraint(equalTo: pauseHeaderLabel.bottomAnchor)
        let textGap = pauseTextLabel.topAnchor.constraint(equalTo: pauseTitleLabel.bottomAnchor)
        pauseScaledConstraints = [
            (leading, 48), (top, 110), (width, 460), (titleGap, 8), (textGap, 8),
        ]
        NSLayoutConstraint.activate([
            pauseOverlay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            pauseOverlay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            pauseOverlay.topAnchor.constraint(equalTo: view.topAnchor),
            pauseOverlay.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            leading, top, width, titleGap, textGap,
            pauseTitleLabel.leadingAnchor.constraint(equalTo: pauseHeaderLabel.leadingAnchor),
            pauseTitleLabel.widthAnchor.constraint(equalTo: pauseHeaderLabel.widthAnchor),
            pauseTextLabel.leadingAnchor.constraint(equalTo: pauseHeaderLabel.leadingAnchor),
            pauseTextLabel.widthAnchor.constraint(equalTo: pauseHeaderLabel.widthAnchor),
        ])
    }

    /// Sizes the paused description to this screen the way the settings preview
    /// lays it out on its 960 by 540 one, scaled by height.
    private func layoutPauseOverlay() {
        let unit = min(view.bounds.width, view.bounds.height) / 540
        guard unit > 0, unit != pauseUnit else { return }
        pauseUnit = unit
        for scaled in pauseScaledConstraints {
            scaled.constraint.constant = scaled.points * unit
        }
        pauseHeaderLabel.font = .systemFont(ofSize: 13 * unit, weight: .bold)
        pauseTitleLabel.font = .systemFont(ofSize: 32 * unit, weight: .bold)
        pauseTextLabel.font = .systemFont(ofSize: 15 * unit, weight: .medium)
        for label in [pauseHeaderLabel, pauseTitleLabel, pauseTextLabel] {
            label.layer.shadowRadius = 3 * unit
        }
        setPauseText(pauseTextLabel.attributedText?.string ?? "")
    }

    private func setPauseText(_ text: String) {
        let style = NSMutableParagraphStyle()
        style.minimumLineHeight = 21 * pauseUnit
        style.maximumLineHeight = 21 * pauseUnit
        pauseTextLabel.attributedText = NSAttributedString(
            string: text,
            attributes: [
                .font: pauseTextLabel.font as Any,
                .foregroundColor: UIColor.white,
                .paragraphStyle: style,
            ])
        pauseTextLabel.lineBreakMode = .byTruncatingTail
    }

    private func layoutHeader() {
        if isLive {
            headerStack.isHidden = true
            liveHeaderStack.isHidden = false
            channelBadge.text = liveChannelNumber
            channelBadge.isHidden = liveChannelNumber.isEmpty
            channelNameLabel.text = headerPrimary
            let programName = liveProgram?.name ?? headerSecondary
            programLabel.text = programName
            programLabel.isHidden = programName.isEmpty
            recordingDot.update(
                hasTimer: liveProgram?.hasTimer ?? false,
                hasSeriesTimer: liveProgram?.hasSeriesTimer ?? false)
            recordingDot.isHidden = !recordingDot.shows
            return
        }

        liveHeaderStack.isHidden = true
        headerStack.isHidden = false
        headerStack.arrangedSubviews.forEach {
            headerStack.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        if hasLogo {
            headerStack.addArrangedSubview(logoImageView)
        } else if !headerPrimary.isEmpty {
            titleLabel.text = headerPrimary
            headerStack.addArrangedSubview(titleLabel)
        }
        if !headerSecondary.isEmpty {
            subtitleLabel.text = headerSecondary
            headerStack.addArrangedSubview(subtitleLabel)
        }
    }

    private func iconName(for id: ControlId) -> String {
        switch id {
        case .playPause: return isPaused() ? "play.fill" : "pause.fill"
        case .zoom: return player.zoomMode.iconName
        case .favorite: return isFavorite ? "heart.fill" : "heart"
        case .sleepTimer: return sleepTimer?.symbol ?? id.symbol
        case .record: return liveRecord?.series == true ? "smallcircle.filled.circle" : "circle.fill"
        case .orientation: return orientationLock == false ? "rotate.right" : "lock.rotation"
        default: return id.symbol
        }
    }

    /// The record button keeps the Flutter player's colors. It's red while the
    /// airing records and grey when a series rule skips it.
    private var recordTint: UIColor {
        guard let record = liveRecord else { return UIColor(white: 1, alpha: 0.85) }
        if record.timer { return .systemRed }
        return record.series ? RecordingMarkView.skippedColor : UIColor(white: 1, alpha: 0.85)
    }

    private func controlTint(for id: ControlId) -> UIColor {
        switch id {
        case .record: return recordTint
        case .sleepTimer where sleepTimer?.isActive == true: return themeAccent
        default: return UIColor(white: 1, alpha: 0.9)
        }
    }

    private func makeControl(_ id: ControlId, side: CGFloat? = nil, glass: Bool = false) -> UIView {
        let side = side ?? Self.controlSize
        // The icon keeps the proportions the 64 point TV button has.
        let iconScale = side / 64
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false
        container.layer.cornerRadius = side / 2
        if glass {
            let circle = Self.makeGlass(radius: side / 2)
            circle.isUserInteractionEnabled = false
            container.addSubview(circle)
            NSLayoutConstraint.activate([
                circle.leadingAnchor.constraint(equalTo: container.leadingAnchor),
                circle.trailingAnchor.constraint(equalTo: container.trailingAnchor),
                circle.topAnchor.constraint(equalTo: container.topAnchor),
                circle.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            ])
        }
        let iconView = UIImageView()
        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconView.contentMode = .scaleAspectFit
        iconView.tintColor = .white
        iconView.image = UIImage(
            systemName: iconName(for: id),
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 27 * iconScale, weight: .medium))
        container.addSubview(iconView)
        NSLayoutConstraint.activate([
            container.widthAnchor.constraint(equalToConstant: side),
            container.heightAnchor.constraint(equalToConstant: side),
            iconView.widthAnchor.constraint(equalToConstant: 38 * iconScale),
            iconView.heightAnchor.constraint(equalToConstant: 38 * iconScale),
            iconView.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            iconView.centerYAnchor.constraint(equalTo: container.centerYAnchor),
        ])
        controlViews[id] = container
        controlIcons[id] = iconView
        #if os(iOS)
        container.isAccessibilityElement = true
        container.accessibilityTraits = .button
        container.addGestureRecognizer(
            UITapGestureRecognizer(target: self, action: #selector(handleControlTap(_:))))
        if id == .subtitles {
            container.addGestureRecognizer(
                UILongPressGestureRecognizer(
                    target: self, action: #selector(handleControlHold(_:))))
        }
        #endif
        return container
    }

    private func offers(_ id: ControlId) -> Bool {
        switch id {
        case .favorite: return canFavorite
        case .sleepTimer: return sleepTimer != nil
        case .chapters: return chapters.count > 1
        case .episodes: return canBrowseEpisodes
        case .queue: return canBrowseQueue
        case .subtitles: return !subtitleTracks.isEmpty || (!isLive && canDownloadSubtitles)
        case .audio: return !isLive || audioTracks.count > 1
        case .cast: return hasCast
        case .castDevices: return canCast
        case .syncplay: return isGroupCoordinated
        case .orientation: return orientationLock != nil
        case .info: return !streamInfoSections.isEmpty
        case .channels: return !channelList.isEmpty
        case .record: return liveRecord != nil
        case .volume, .fullscreen, .floatOnTop: return false
        default: return true
        }
    }

    private func rebuildControls() {
        controlsBuiltWithRewind = rewindRange != nil
        let buttons = ControlId.transport(live: isLive, canRewind: controlsBuiltWithRewind)
        let secondary = ControlId.secondary(live: isLive, order: osdButtonOrder, has: offers)
        let (dock, more) = ControlId.splitDock(
            secondary, live: isLive, capacity: Self.dockCapacity)

        #if os(iOS)
        let centered = transportDocked ? [] : buttons
        let transport = transportDocked ? buttons : []
        let sameButtons =
            transport == controls && dock == dockControls && more == moreControls
            && centered == builtCenterControls
        #else
        let transport = buttons
        let sameButtons = transport == controls && dock == dockControls && more == moreControls
        #endif
        // Metadata arrives often, so the same buttons keep their views and only
        // redraw icons. That way a tap that's landing isn't lost to a new set.
        if sameButtons, !controlViews.isEmpty {
            for (id, icon) in controlIcons {
                icon.image = UIImage(
                    systemName: iconName(for: id), withConfiguration: icon.image?.symbolConfiguration)
            }
            updateFocusHighlight()
            return
        }
        for stack in [transportStack, dockStack] {
            stack.arrangedSubviews.forEach {
                stack.removeArrangedSubview($0)
                $0.removeFromSuperview()
            }
        }
        controlViews.removeAll()
        controlIcons.removeAll()

        #if os(iOS)
        builtCenterControls = centered
        centerTransport.arrangedSubviews.forEach { $0.removeFromSuperview() }
        for id in centered {
            let side: CGFloat = id == .playPause ? 160 : (id == .prev || id == .next ? 104 : 124)
            centerTransport.addArrangedSubview(makeControl(id, side: side, glass: true))
        }
        #endif
        controls = transport
        dockControls = dock
        moreControls = more
        for id in transport { transportStack.addArrangedSubview(makeControl(id)) }
        for id in dock { dockStack.addArrangedSubview(makeControl(id)) }
        transportGlass.isHidden = transport.isEmpty
        dockGlass.isHidden = dock.isEmpty
        if transport.isEmpty {
            timelineAfterTransport?.isActive = false
            timelineAtMargin?.isActive = true
        } else {
            timelineAtMargin?.isActive = false
            timelineAfterTransport?.isActive = true
        }

        if !controls.indices.contains(focusedControlIndex) {
            focusedControlIndex = controls.firstIndex(of: .playPause) ?? 0
        }
        if !dockControls.indices.contains(focusedDockIndex) { focusedDockIndex = 0 }
        if focusedZone == .dock && dockControls.isEmpty { focusedZone = .buttons }
        updateFocusHighlight()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if didAttachSurface {
            player.notifySurfaceReady()
        }
        gradientLayer.frame = osdContainer.bounds
        layoutPauseOverlay()
        layoutChapters()
        positionScrubKnob()
        updateTooltip()
        if let host = nextUpHost, host.rootView.unit != nextUpUnit { renderNextUpCard() }
        #if os(iOS)
        topGradientLayer.frame = topContainer.bounds
        layoutPicture()
        layoutGestureIndicators()
        layoutSafeAreaMargins()
        #endif
    }

    func applyUiMetadata(_ args: [String: Any]) {
        headerPrimary = (args["topTitle"] as? String) ?? ""
        headerSecondary = (args["topSubtitle"] as? String) ?? ""

        skipForwardMs = (args["skipForwardMs"] as? NSNumber)?.intValue ?? 30000
        skipBackMs = (args["skipBackMs"] as? NSNumber)?.intValue ?? 10000
        clickpadSeekMode = ClickpadSeekMode(
            rawValue: args["clickpadSeekMode"] as? String ?? "") ?? .always
        // A fast forward or rewind key on a remote reaches the transport
        // commands rather than the clickpad, so they move by the same setting.
        player.nowPlaying.setSkipIntervals(
            forward: Double(skipForwardMs) / 1000.0,
            backward: Double(skipBackMs) / 1000.0)
        audioTracks = PlayerTrackOption.parse(args["audioTracks"])
        subtitleTracks = PlayerTrackOption.parse(args["subtitleTracks"])
        subtitleMenu = SubtitleMenuModel((args["subtitleControls"] as? [String: Any]) ?? [:])
        let remoteSubtitles = NowPlayingSubtitleTrack.parse(args["subtitleTracks"])
        player.nowPlaying.setSubtitleTracks(
            remoteSubtitles.tracks, selected: remoteSubtitles.selected,
            languages: subtitleMenu.languages)
        streamInfoSections = (args["streamInfoSections"] as? [[String: Any]]) ?? []
        streamInfoTitle =
            (args["streamInfoTitle"] as? String).flatMap { $0.isEmpty ? nil : $0 }
            ?? "Playback Information"
        streamInfoDroppedFramesLabel =
            (args["streamInfoDroppedFramesLabel"] as? String).flatMap { $0.isEmpty ? nil : $0 }
            ?? "Dropped Frames"
        selectedBitrateMbps = (args["selectedBitrateMbps"] as? NSNumber)?.intValue ?? -1
        hasCast = (args["hasCast"] as? Bool) ?? false
        canCast = (args["canCast"] as? Bool) ?? false
        hideDelay = ((args["hideDelayMs"] as? NSNumber)?.doubleValue ?? 5000) / 1000
        rewindsOnPlay = (args["rewindsOnPlay"] as? Bool) ?? false
        quickSubtitleToggle = (args["quickSubtitleToggle"] as? Bool) ?? false
        stats = PlaybackStatsInfo(args["playbackStats"])
        let dimming = CGFloat((args["controlsDimming"] as? NSNumber)?.doubleValue ?? 0)
        if dimming != controlsDimming {
            controlsDimming = dimming
            if isViewLoaded, osdShown { setOsdShown(true) }
        }
        canFavorite = (args["canFavorite"] as? Bool) ?? false
        isFavorite = (args["isFavorite"] as? Bool) ?? false
        canDownloadSubtitles = (args["canDownloadSubtitles"] as? Bool) ?? false
        canBrowseEpisodes = (args["canBrowseEpisodes"] as? Bool) ?? false
        canBrowseQueue = (args["canBrowseQueue"] as? Bool) ?? false
        // A push that carries no arrangement leaves the one already in hand
        // alone rather than emptying the row.
        if let osdButtons = args["osdButtons"] as? [String] {
            osdButtonOrder = osdButtons
        }
        #if os(iOS)
        if let docked = args["transportDocked"] as? Bool {
            transportDocked = docked
        }
        swipeGesturesEnabled = (args["swipeGestures"] as? Bool) ?? false
        gestureIndicatorsInverted = (args["gestureIndicatorsInverted"] as? Bool) ?? false
        swipeSeekEnabled = (args["swipeSeek"] as? Bool) ?? true
        controlsLockAllowed = (args["controlsLock"] as? Bool) ?? false
        lockButtonGlass.isHidden = !controlsLockAllowed
        keepClearOfIsland = (args["keepClearOfIsland"] as? Bool) ?? false
        splitAtFold = (args["splitAtFold"] as? Bool) ?? false
        #endif
        syncPlay = SyncPlayGroup(args["syncPlay"])
        sleepTimer = SleepTimerMenu(args["sleepTimer"])
        castPeople = PlayerPerson.parse(args["castPeople"])
        chapters = PlayerChapter.parse(args["chapters"])

        // Gates the scrubber marks alone. The chapters array still arrives in
        // full, because the chapters button and its menu read it too.
        let showMarkers = (args["showChapterMarkers"] as? NSNumber)?.boolValue ?? false
        if showMarkers != showChapterMarkers {
            showChapterMarkers = showMarkers
            layoutChapters()
        }

        trickplay.apply(args["trickplay"])
        updateTrickplay()
        parsePauseMeta(args["pauseMeta"])
        parseLive(args)
        if !isLive, let zoom = (args["zoomMode"] as? String).flatMap(ZoomMode.init(wire:)),
            zoom != appliedZoom
        {
            appliedZoom = zoom
            player.setZoomMode(zoom)
        }

        loadLogo((args["logoUrl"] as? String) ?? "")

        if isViewLoaded {
            layoutHeader()
            rebuildControls()
            rebuildStats()
            view.setNeedsLayout()
        }
    }

    private func parseLive(_ args: [String: Any]) {
        isLive = (args["isLive"] as? Bool) ?? false
        liveChannelNumber = (args["liveChannelNumber"] as? String) ?? ""
        liveProgram = LiveProgram(args["liveProgram"])
        if let record = args["liveRecord"] as? [String: Any] {
            liveRecord = (
                series: (record["series"] as? Bool) ?? false,
                timer: (record["timer"] as? Bool) ?? false
            )
        } else {
            liveRecord = nil
        }
        orientationLock = args["orientationLocked"] as? Bool
        #if os(iOS)
        if IosNativePlayerHostController.orientationLock != orientationLock {
            IosNativePlayerHostController.orientationLock = orientationLock
            (parent as? IosNativePlayerHostController)?.refreshOrientation()
        }
        #endif

        let rawChannels = (args["channelList"] as? [[String: Any]]) ?? []
        channelList = rawChannels.compactMap { entry in
            guard let id = entry["id"] as? String, !id.isEmpty else { return nil }
            return ChannelCarouselEntry(dictionary: entry)
        }
        // Resolved by id rather than by position, because an entry with no id
        // is dropped and would otherwise shift the index.
        if let tuned = rawChannels.first(where: { ($0["selected"] as? Bool) == true }),
            let id = tuned["id"] as? String,
            let index = channelList.firstIndex(where: { $0.channelId == id })
        {
            selectedChannelIndex = index
        }
        channelCarousel?.update(entries: channelList, theme: carouselTheme)

        streamStats = ((args["streamStats"] as? [[String: Any]]) ?? []).compactMap {
            entry in
            guard let label = entry["label"] as? String else { return nil }
            return (label: label, value: (entry["value"] as? String) ?? "")
        }
    }

    private func parsePauseMeta(_ raw: Any?) {
        let overview = (raw as? [String: Any])?["overview"] as? String
        pauseOverview = overview?.isEmpty == false ? overview : nil
    }

    /// Apply the latest Cinema Skip state, even if the button is hidden or
    /// the player view hasn't appeared yet.
    func applyCinemaSkipState(_ args: [String: Any]) {
        loadViewIfNeeded()
        let wasActive = cinemaSkipActive
        cinemaSkipActive = (args["active"] as? Bool) ?? false
        cinemaSkipGeneration = (args["generation"] as? NSNumber)?.intValue ?? 0
        layoutSkipButton(osdShown: isOsdOnScreen)
        view.layoutIfNeeded()

        guard cinemaSkipActive else {
            if wasActive { hideSkipSegment() }
            return
        }
        if !wasActive {
            hideOsd()
            updatePauseOverlay()
        }
        if (args["visible"] as? Bool) == true {
            showSkipSegment(
                label: (args["skipLabel"] as? String) ?? "Skip",
                countdownStyle: (args["countdownStyle"] as? String) ?? "progressBar",
                segmentStartMs: 0,
                segmentEndMs: (args["durationMs"] as? NSNumber)?.intValue ?? 0)
        } else {
            hideSkipSegment()
        }
    }

    func showSkipSegment(
        label: String, countdownStyle: String, segmentStartMs: Int, segmentEndMs: Int
    ) {
        skipSegmentActive = true
        skipSegmentLabel.text = label
        skipSegmentCountdownStyle = countdownStyle
        skipSegmentStartMs = segmentStartMs
        skipSegmentEndMs = segmentEndMs
        updateSkipSegmentCountdown()
        guard skipSegmentButton.isHidden || skipSegmentButton.alpha < 1 else { return }
        skipSegmentButton.layer.removeAllAnimations()
        skipSegmentButton.alpha = 0
        skipSegmentButton.isHidden = false
        UIView.animate(withDuration: 0.2) { self.skipSegmentButton.alpha = 1 }
    }

    private func updateSkipSegmentCountdown() {
        guard skipSegmentActive else { return }
        skipSegmentButton.layoutIfNeeded()
        skipSegmentButton.layer.cornerRadius = min(56, skipSegmentButton.bounds.height / 2)

        let durationMs = skipSegmentEndMs - skipSegmentStartMs
        let (showTimer, showRing) = countdownParts(skipSegmentCountdownStyle)
        guard durationMs > 0, showTimer || showRing else {
            skipSegmentTimerLabel.isHidden = true
            skipSegmentRingContainer.isHidden = true
            return
        }

        let positionMs = Int(player.currentTime * 1000)
        let remainingSec = min(max(0, (skipSegmentEndMs - positionMs) / 1000), durationMs / 1000)
        let numberInRing = showTimer && showRing && remainingSec < 60
        let progress = 1 - Double(positionMs - skipSegmentStartMs) / Double(durationMs)

        skipSegmentTimerLabel.isHidden = !showTimer || numberInRing
        if !skipSegmentTimerLabel.isHidden {
            skipSegmentTimerLabel.text = promptStrings.endsIn(formatCountdown(remainingSec))
        }

        skipSegmentRingContainer.isHidden = !showRing
        skipSegmentRingNumber.isHidden = !numberInRing
        skipSegmentRingIcon.isHidden = numberInRing
        if showRing {
            skipSegmentRingNumber.text = "\(remainingSec)"
            skipSegmentRing.strokeEnd = CGFloat(min(1, max(0, progress)))
        }
    }

    func hideSkipSegment() {
        skipSegmentActive = false
        guard !skipSegmentButton.isHidden else { return }
        skipSegmentButton.layer.removeAllAnimations()
        UIView.animate(withDuration: 0.15) {
            self.skipSegmentButton.alpha = 0
        } completion: { _ in
            // Don't let an old fade-out hide the next trailer's Skip button.
            self.skipSegmentButton.isHidden = !self.skipSegmentActive
        }
    }

    private func loadImage(_ urlString: String, completion: @escaping @MainActor (UIImage?) -> Void) {
        loadPlayerImage(urlString) { completion($0.map { UIImage(cgImage: $0) }) }
    }

    private func loadLogo(_ urlString: String) {
        guard urlString != logoUrlString else { return }
        logoUrlString = urlString
        if urlString.isEmpty {
            hasLogo = false
            logoImageView.image = nil
            layoutHeader()
            return
        }
        let expected = urlString
        loadImage(urlString) { [weak self] image in
            guard let self, self.logoUrlString == expected else { return }
            if let image {
                self.logoImageView.image = image
                if image.size.height > 0 {
                    self.logoWidthConstraint.constant = min(
                        Self.logoMaxWidth,
                        Self.logoHeight * image.size.width / image.size.height)
                }
                self.hasLogo = true
            } else {
                self.hasLogo = false
            }
            self.layoutHeader()
        }
    }

    private func layoutChapters() {
        chapterOverlay.subviews.forEach { $0.removeFromSuperview() }
        guard showChapterMarkers else { return }
        let width = chapterOverlay.bounds.width
        let durationMs = player.duration * 1000
        guard width > 0, durationMs > 0, chapters.count > 1 else { return }
        for chapter in chapters {
            let fraction = min(1, max(0, Double(chapter.startMs) / durationMs))
            if fraction <= 0 { continue }
            let tick = UIView()
            tick.backgroundColor = UIColor(white: 0, alpha: 0.45)
            tick.frame = CGRect(
                x: CGFloat(fraction) * width - 1.5,
                y: 0,
                width: 3,
                height: chapterOverlay.bounds.height)
            chapterOverlay.addSubview(tick)
        }
    }

    #if os(iOS)
    // A keyboard's presses only reach the first responder.
    override var canBecomeFirstResponder: Bool { true }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        if keyboardDriven {
            keyboardDriven = false
            updateFocusHighlight()
        }
        super.touchesBegan(touches, with: event)
    }
    #endif

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        isOnScreen = true
        #if os(iOS)
        becomeFirstResponder()
        layoutSafeAreaMargins()
        #endif
        player.notifySurfaceReady()
        focusedZone = .buttons
        focusedControlIndex = controls.firstIndex(of: .playPause) ?? 0
        updateFocusHighlight()
        if !partyHolding { showOsd() }
        updateTimer = Timer.scheduledTimer(withTimeInterval: 0.25, repeats: true) {
            [weak self] _ in
            Task { @MainActor in self?.updateOsd() }
        }
        if let pending = pendingMessage {
            pendingMessage = nil
            pending()
        }
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        isOnScreen = false
        updateTimer?.invalidate()
        updateTimer = nil
        scrub.stopWaiting()
        scrubHoldTimer?.invalidate()
        scrubHoldTimer = nil
        guard !keepsPlayingWhileHidden else { return }
        #if os(iOS)
        restoreBrightness()
        #endif
        player.stop()
        send(["event": "userExited"])
    }

    private func setupSwipeGestures() {
        // The pan begins after a few points of travel and would otherwise
        // cancel the swipes, leaving flicks dead. Both recognize
        // simultaneously instead, which is safe because the pan only acts
        // once horizontal travel dominates and the button zone is not focused.
        for direction in [
            UISwipeGestureRecognizer.Direction.up, .down, .left, .right,
        ] {
            let swipe = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe(_:)))
            swipe.direction = direction
            swipe.delegate = self
            view.addGestureRecognizer(swipe)
        }
        // Drag on the remote touch surface to scrub continuously, mapping
        // horizontal travel to timeline time.
        let pan = UIPanGestureRecognizer(target: self, action: #selector(handleScrubPan(_:)))
        pan.allowedTouchTypes = [NSNumber(value: UITouch.TouchType.indirect.rawValue)]
        pan.delegate = self
        view.addGestureRecognizer(pan)
        // The system dismisses a presented controller on menu through its own
        // window level recognizer, and overriding pressesBegan can't stop it.
        // Owning a menu recognizer here wins the arbitration, so back can hide
        // the OSD instead of tearing down the player.
        let menuTap = UITapGestureRecognizer(target: self, action: #selector(handleMenuTap))
        menuTap.allowedPressTypes = [NSNumber(value: UIPress.PressType.menu.rawValue)]
        view.addGestureRecognizer(menuTap)
    }

    @objc private func handleMenuTap() {
        if cinemaSkipActive {
            if skipSegmentActive {
                hideSkipSegment()
                sendCinemaSkip("hide")
            } else {
                dismiss(animated: true)
            }
            return
        }
        if nextUpVisible {
            hideNextUpCard()
            send(["event": "nextUpDismiss"])
            return
        }
        // Back dismisses the skip button for the rest of the segment, the way
        // the Flutter player does. The segment state machine keeps it from
        // showing again until the segment is left and reentered.
        if skipSegmentActive {
            hideSkipSegment()
            return
        }
        if panScrubEngaged {
            finishPanScrub(commit: false)
            showOsd()
            return
        }
        if scrub.targetMs != nil {
            abandonScrub()
            showOsd()
            return
        }
        if !osdDismissed && isOsdOnScreen {
            osdDismissed = true
            hideOsd()
            return
        }
        dismiss(animated: true)
    }

    @objc private func handleSwipe(_ recognizer: UISwipeGestureRecognizer) {
        guard presentedViewController == nil, !nextUpVisible else { return }
        if cinemaSkipActive {
            if recognizer.direction == .right {
                sendCinemaSkip("reveal")
            }
            return
        }
        switch recognizer.direction {
        case .up:
            moveFocusVertically(up: true)
        case .down:
            moveFocusVertically(up: false)
        case .left, .right:
            // Horizontal flicks travel the action buttons. Scrubbing is the
            // pan's job, and an engaged pan owns the scrubber zone anyway.
            guard focusedZone != .scrubber, isOsdOnScreen else { return }
            handleHorizontal(forward: recognizer.direction == .right)
            showOsd()
        default:
            break
        }
    }

    @objc private func handleScrubPan(_ recognizer: UIPanGestureRecognizer) {
        // Teardown sits above the guard so a card or modal appearing mid-pan
        // can't strand the engaged state and misroute the next press.
        switch recognizer.state {
        case .ended, .cancelled, .failed:
            panScrubBlockedUntilEnd = false
            finishPanScrub(commit: clickpadSeekingAllowed)
            return
        default:
            break
        }
        guard presentedViewController == nil, !nextUpVisible, !isLive || canPanScrubLive,
            !cinemaSkipActive
        else { return }
        if panScrubBlockedUntilEnd { return }
        switch recognizer.state {
        case .began:
            if !clickpadSeekingAllowed {
                panScrubBlockedUntilEnd = true
                revealControlsForBlockedSeek()
                return
            }
            panScrubEngaged = false
            panScrubLastTranslationX = 0
        case .changed:
            // Resuming playback must also stop a drag that began while paused.
            // Keep it blocked until the finger lifts, even if playback pauses again.
            guard clickpadSeekingAllowed else {
                panScrubBlockedUntilEnd = true
                finishPanScrub(commit: false)
                revealControlsForBlockedSeek()
                return
            }
            let t = recognizer.translation(in: view)
            if !panScrubEngaged {
                // Engage only once horizontal travel clearly dominates and the
                // buttons aren't focused, so swipes keep switching zones and
                // travelling the buttons instead of scrubbing.
                guard abs(t.x) > 24, abs(t.x) > abs(t.y) else { return }
                #if os(tvOS)
                guard focusedZone == .scrubber || !isOsdOnScreen else { return }
                #endif
                panScrubEngaged = true
                zoneBeforePanScrub = focusedZone
                focusedZone = .scrubber
                updateFocusHighlight()
                showOsd()
                panScrubLastTranslationX = t.x
                return
            }
            if panScrubFollowsFinger {
                let x = recognizer.location(in: scrubber).x / max(1, scrubber.bounds.width)
                let fraction = Double(min(1, max(0, x)))
                let range = isLive ? (rewindRange ?? 0...0) : 0...player.duration
                let targetMs = Int(
                    (range.lowerBound + fraction * (range.upperBound - range.lowerBound)) * 1000)
                let fromMs = scrub.shownMs ?? scrub.positionMs
                if targetMs != fromMs { adjustScrub(byMs: targetMs - fromMs) }
                return
            }
            let dx = t.x - panScrubLastTranslationX
            panScrubLastTranslationX = t.x
            let width = max(1, view.bounds.width)
            let sweepMs: Int
            if isLive, let range = rewindRange {
                // A full-width sweep covers the window, like the Flutter slider.
                sweepMs = Int((range.upperBound - range.lowerBound) * 1000)
            } else {
                let durationMs = max(1, Int(player.duration * 1000))
                // A full-width sweep covers the larger of 90s or 1/12 of the runtime,
                // so short clips stay fine-grained and long movies still move quickly.
                sweepMs = max(90_000, durationMs / 12)
            }
            let boost = 1 + min(3, abs(recognizer.velocity(in: view).x) / 1500)
            let deltaMs = Int(dx / width * CGFloat(sweepMs) * boost)
            if deltaMs != 0 {
                adjustScrub(byMs: deltaMs)
            }
        default:
            break
        }
    }

    /// A touch screen drags through a live window the way the Flutter
    /// player's slider does. The remote keeps live seeking on its arrows.
    private var canPanScrubLive: Bool {
        #if os(iOS)
        return rewindRange != nil
        #else
        return false
        #endif
    }

    private func finishPanScrub(commit: Bool = true) {
        if panScrubEngaged {
            if commit {
                scrub.commit()
            } else {
                abandonScrub()
            }
            focusedZone = zoneBeforePanScrub ?? .buttons
            updateFocusHighlight()
        }
        panScrubEngaged = false
        zoneBeforePanScrub = nil
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        if presentedViewController != nil {
            super.pressesBegan(presses, with: event)
            return
        }
        #if os(iOS)
        if presses.contains(where: { $0.key != nil }), !keyboardDriven {
            keyboardDriven = true
            updateFocusHighlight()
        }
        // Escape has no menu recognizer behind it on iPhone and iPad.
        if presses.contains(where: { $0.remoteType == .menu }) {
            handleMenuTap()
            return
        }
        #endif
        if nextUpVisible {
            for press in presses {
                _ = handleNavigationPress(press.remoteType)
            }
            return
        }
        for press in presses {
            if handleNavigationPress(press.remoteType) { return }
        }
        super.pressesBegan(presses, with: event)
    }

    private func handleNavigationPress(_ type: UIPress.PressType) -> Bool {
        if cinemaSkipActive {
            switch type {
            case .select:
                sendCinemaSkip("activate")
            case .rightArrow:
                sendCinemaSkip("reveal")
            case .playPause:
                togglePlayPause()
            default:
                break
            }
            return true
        }
        // While the Next Up card is up it owns the remote. Every press is
        // consumed here so nothing falls through to scrubbing, OSD handling,
        // or the default menu behavior underneath the card.
        if nextUpVisible {
            switch type {
            case .select:
                if nextUp?.isCloseFocused == true { closeNextUpCard() } else { pressNextUpAction() }
            case .leftArrow:
                nextUp?.moveFocus(toClose: false)
                renderNextUpCard()
            case .rightArrow:
                nextUp?.moveFocus(toClose: true)
                renderNextUpCard()
            default:
                // Menu is handled by the tap recognizer.
                break
            }
            return true
        }
        // A press while a touch pan is scrubbing resolves the pan first so
        // the press acts on the restored zone. Select means commit the
        // seek, anything else commits and proceeds. Menu belongs to the
        // tap recognizer, which cancels the pan itself.
        if panScrubEngaged && type != .menu {
            finishPanScrub(commit: clickpadSeekingAllowed)
            if type == .select {
                showOsd()
                return true
            }
        }
        switch type {
        case .menu:
            // Consumed so the down press can't reach the system while the
            // recognizer decides on release.
            return true
        case .upArrow:
            moveFocusVertically(up: true)
            return true
        case .downArrow:
            moveFocusVertically(up: false)
            return true
        case .playPause:
            togglePlayPause()
            if !isOsdOnScreen {
                focusedZone = .scrubber
            } else {
                focusedZone = .buttons
                focusedControlIndex = controls.firstIndex(of: .playPause) ?? 0
            }
            updateFocusHighlight()
            showOsd()
            return true
        case .select:
            if skipSegmentActive {
                let osdWasOnScreen = isOsdOnScreen
                hideSkipSegment()
                send(["event": "skipSegment"])
                if !osdWasOnScreen {
                    focusedZone = .scrubber
                    updateFocusHighlight()
                }
                showOsd()
                return true
            }
            if !isOsdOnScreen {
                togglePlayPause()
                focusedZone = .scrubber
                updateFocusHighlight()
                showOsd()
                return true
            }
            if focusedControl == .subtitles, togglesSubtitles {
                beginSubtitleHold()
            } else {
                handleSelect()
            }
            showOsd()
            return true
        case .leftArrow:
            seekOrMoveFocus(forward: false)
            return true
        case .rightArrow:
            seekOrMoveFocus(forward: true)
            return true
        #if os(tvOS)
        case .pageUp, .pageDown:
            // A remote's channel buttons arrive as page presses. They follow the
            // guide's order like the carousel and wrap at the ends.
            guard isLive, channelList.count > 1 else { return false }
            let step = type == .pageUp ? 1 : -1
            let next = (selectedChannelIndex + step + channelList.count) % channelList.count
            send(["event": "selectChannel", "channelId": channelList[next].channelId])
            return true
        #endif
        default:
            break
        }
        return false
    }

    /// Handles one complete tap from the session remote. A tap never starts a hold.
    func handleRemoteNavigation(_ command: String) {
        guard viewIfLoaded?.window != nil, !isBeingDismissed else { return }
        if remoteMenuTransition {
            if pendingRemoteMenuCommands.count < 8 { pendingRemoteMenuCommands.append(command) }
            return
        }
        if let modal = presentedViewController {
            if let remote = modal as? RemotePlayerNavigable {
                remote.handleRemoteNavigation(command)
            } else if let alert = modal as? UIAlertController {
                // UIKit ignores a dismiss while the alert is still animating and
                // never finishes the swap, so a tap that lands then is dropped.
                guard !alert.isBeingPresented, !alert.isBeingDismissed else { return }
                if command == "back" {
                    // A progress prompt has no cancellation action.
                    if !alert.actions.isEmpty { alert.dismiss(animated: true) }
                } else if !alert.actions.isEmpty {
                    presentRemoteMenu(for: alert)
                }
            } else if command == "back" {
                modal.dismiss(animated: true)
            }
            return
        }
        if command == "back" { handleMenuTap(); return }
        let key: UIPress.PressType
        switch command {
        case "moveup": key = .upArrow
        case "movedown": key = .downArrow
        case "moveleft": key = .leftArrow
        case "moveright": key = .rightArrow
        case "select": key = .select
        default: return
        }
        _ = handleNavigationPress(key)
        endSubtitleHold(toggles: true)
        endScrubHold()
    }

    private func makePlayerMenu(title: String?, message: String?, preferredStyle: UIAlertController.Style) -> UIAlertController {
        remoteMenuActions.removeAll()
        return UIAlertController(title: title, message: message, preferredStyle: preferredStyle)
    }

    private func makePlayerAction(title: String?, style: UIAlertAction.Style, handler: ((UIAlertAction) -> Void)? = nil) -> UIAlertAction {
        let action = UIAlertAction(title: title, style: style, handler: handler)
        remoteMenuActions[ObjectIdentifier(action)] = handler ?? { _ in }
        return action
    }

    private func presentRemoteMenu(for alert: UIAlertController) {
        let entries = alert.actions.map { action in
            RemotePlayerMenu.Entry(action: action, invoke: remoteMenuActions[ObjectIdentifier(action)] ?? { _ in })
        }
        let menu = RemotePlayerMenu(title: alert.title, message: alert.message, entries: entries)
        remoteMenuTransition = true
        alert.dismiss(animated: false) { [weak self] in
            guard let self else { return }
            guard self.viewIfLoaded?.window != nil, !self.isBeingDismissed else {
                self.remoteMenuTransition = false
                self.pendingRemoteMenuCommands.removeAll()
                return
            }
            self.present(menu, animated: false) {
                self.remoteMenuTransition = false
                // The tap that opened this menu only shows it, since the action
                // the alert had focused is private. Taps that came in during the
                // swap run here.
                let commands = self.pendingRemoteMenuCommands
                self.pendingRemoteMenuCommands.removeAll()
                for queued in commands { menu.handleRemoteNavigation(queued) }
            }
            // UIKit refuses the menu if something else got presented first, and
            // then its completion never runs.
            if self.presentedViewController !== menu {
                self.remoteMenuTransition = false
                self.pendingRemoteMenuCommands.removeAll()
            }
        }
    }

    /// The button acts on release, since a press still held by then was a
    /// hold for the menu.
    private func beginSubtitleHold() {
        subtitleHoldTimer?.invalidate()
        subtitleHoldTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: false) {
            [weak self] _ in
            Task { @MainActor in
                guard let self, self.subtitleHoldTimer != nil else { return }
                self.subtitleHoldTimer = nil
                self.presentSubtitleMenu()
            }
        }
    }

    private func endSubtitleHold(toggles: Bool) {
        guard let timer = subtitleHoldTimer else { return }
        timer.invalidate()
        subtitleHoldTimer = nil
        if toggles { activate(.subtitles) }
    }

    override func pressesEnded(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        endSubtitleHold(toggles: true)
        endScrubHold()
        super.pressesEnded(presses, with: event)
    }

    override func pressesCancelled(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        endSubtitleHold(toggles: false)
        endScrubHold()
        super.pressesCancelled(presses, with: event)
    }

    // Hold the D-pad left/right edge to scrub continuously (for users who click
    // the ring instead of swiping); steps accelerate the longer it is held.
    private func beginScrubHold(forward: Bool) {
        guard !isLive else { return }
        scrubHoldTimer?.invalidate()
        scrubHoldForward = forward
        scrubHoldStart = ProcessInfo.processInfo.systemUptime
        scrubHoldTimer = Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) {
            [weak self] _ in
            Task { @MainActor in self?.tickScrubHold() }
        }
    }

    private func tickScrubHold() {
        guard scrubHoldTimer != nil else { return }
        guard clickpadSeekingAllowed else {
            scrubHoldTimer?.invalidate()
            scrubHoldTimer = nil
            abandonScrub()
            return
        }
        let held = ProcessInfo.processInfo.systemUptime - scrubHoldStart
        guard held >= 0.4 else { return }
        let base = Double(scrubHoldForward ? skipForwardMs : skipBackMs)
        let accel = min(6.0, 1.0 + held * 1.5)
        let deltaMs = Int(base * 0.25 * accel) * (scrubHoldForward ? 1 : -1)
        adjustScrub(byMs: deltaMs)
        showOsd()
    }

    private func endScrubHold() {
        guard scrubHoldTimer != nil else { return }
        scrubHoldTimer?.invalidate()
        scrubHoldTimer = nil
        // While the preview holds a paused frame the session outlives the key
        // and play is what commits. Otherwise letting go is the commit.
        if scrub.targetMs != nil && !scrub.pausesVideo {
            if clickpadSeekingAllowed {
                scrub.commit()
            } else {
                abandonScrub()
            }
        }
    }

    private func handleSelect() {
        switch focusedZone {
        case .scrubber:
            // Select lands a pending scrub without forcing play, so a seek
            // made while paused stays paused.
            if scrub.targetMs != nil && clickpadSeekingAllowed {
                scrub.commit()
            } else {
                togglePlayPause()
            }
        case .buttons, .dock:
            guard let id = focusedControl else { return }
            activate(id)
        }
    }

    /// Quick Subtitle Toggle turns the button into a switch, and holding it
    /// opens the menu. With no track to switch on the menu is all it has.
    private var togglesSubtitles: Bool { quickSubtitleToggle && !isLive && !subtitleTracks.isEmpty }

    private var focusedControl: ControlId? {
        switch focusedZone {
        case .buttons:
            return controls.indices.contains(focusedControlIndex) ? controls[focusedControlIndex] : nil
        case .dock:
            return dockControls.indices.contains(focusedDockIndex) ? dockControls[focusedDockIndex] : nil
        case .scrubber:
            return nil
        }
    }

    /// The dock sits over the right end of the timeline and the transport
    /// beside its left end. Up reaches the dock, and down comes back to the
    /// timeline and then the transport. On Live TV, up past the dock opens the
    /// channels.
    private func moveFocusVertically(up: Bool) {
        let visible = isOsdOnScreen
        if up, !visible, quickSubtitleToggle, !isLive {
            send(["event": "toggleSubtitles"])
            return
        }
        let canScrub = !isLive || rewindRange != nil
        if up {
            if visible, focusedZone != .dock, !dockControls.isEmpty {
                focusedZone = .dock
            } else if isLive {
                presentChannelCarousel()
                return
            } else if !visible || focusedZone != .dock {
                focusedZone = .scrubber
            }
        } else {
            switch focusedZone {
            case .dock where visible && canScrub:
                focusedZone = .scrubber
            default:
                focusedZone = !controls.isEmpty ? .buttons : (canScrub ? .scrubber : .dock)
            }
        }
        updateFocusHighlight()
        showOsd()
    }

    private var clickpadSeekingAllowed: Bool {
        switch clickpadSeekMode {
        case .always:
            return true
        case .controlsVisible:
            return isOsdOnScreen
        case .pausedOnly:
            return isOsdOnScreen && isPaused()
        }
    }

    private func revealControlsForBlockedSeek() {
        if !isOsdOnScreen {
            focusedZone = isLive && rewindRange == nil ? .buttons : .scrubber
        }
        updateFocusHighlight()
        showOsd()
    }

    /// In Always mode, a sideways press with the OSD down seeks straight away
    /// instead of moving a button highlight nobody can see, which made a skip
    /// take three presses: one to raise the OSD, one to reach the button and
    /// one to fire it. The zone follows the seek, so the OSD arrives on the
    /// scrubber and the press after it keeps seeking.
    ///
    /// A live stream seeks only when it keeps a window to rewind through,
    /// and otherwise keeps the button behaviour.
    private func seekOrMoveFocus(forward: Bool) {
        // Left/Right still navigates visible action buttons in every mode.
        if (!isOsdOnScreen || focusedZone == .scrubber) && !clickpadSeekingAllowed {
            revealControlsForBlockedSeek()
            return
        }
        if !isOsdOnScreen, !isLive || rewindRange != nil {
            focusedZone = .scrubber
            updateFocusHighlight()
        }
        handleHorizontal(forward: forward)
        if focusedZone == .scrubber { beginScrubHold(forward: forward) }
        showOsd()
    }

    private func handleHorizontal(forward: Bool) {
        switch focusedZone {
        case .scrubber:
            if isLive {
                step(byMs: forward ? skipForwardMs : -skipBackMs)
            } else {
                adjustScrub(byMs: forward ? skipForwardMs : -skipBackMs)
            }
        case .buttons:
            // The timeline sits right after the transport capsule.
            if forward, focusedControlIndex >= controls.count - 1, !isLive || rewindRange != nil {
                focusedZone = .scrubber
            } else {
                let next = focusedControlIndex + (forward ? 1 : -1)
                focusedControlIndex = min(controls.count - 1, max(0, next))
            }
            updateFocusHighlight()
        case .dock:
            let next = focusedDockIndex + (forward ? 1 : -1)
            focusedDockIndex = min(dockControls.count - 1, max(0, next))
            updateFocusHighlight()
        }
    }

    private func activate(_ id: ControlId) {
        switch id {
        case .prev:
            send(["event": "previous"])
        case .skipBack:
            step(byMs: -skipBackMs)
        case .playPause:
            togglePlayPause()
        case .skipForward:
            step(byMs: skipForwardMs)
        case .next:
            send(["event": "next"])
        case .speed:
            presentSpeedMenu()
        case .sleepTimer:
            presentSleepTimerMenu()
        case .chapters:
            presentChapterMenu()
        case .episodes:
            send(["event": "openEpisodes"])
        case .queue:
            send(["event": "openQueue"])
        case .subtitles:
            if togglesSubtitles {
                send(["event": "toggleSubtitles"])
            } else {
                presentSubtitleMenu()
            }
        case .castDevices:
            send(["event": "openCast"])
        case .audio:
            presentAudioMenu()
        case .cast:
            presentCastPanel()
        case .quality:
            presentQualityMenu()
        case .zoom:
            player.cycleZoomMode()
            appliedZoom = player.zoomMode
            send(["event": "setZoomMode", "mode": player.zoomMode.wire])
            controlIcons[.zoom]?.image = UIImage(
                systemName: player.zoomMode.iconName,
                withConfiguration: UIImage.SymbolConfiguration(pointSize: 27 * Self.controlScale, weight: .medium))
        case .info:
            presentInfoPanel()
        case .channels:
            presentChannelCarousel()
        case .guide:
            send(["event": "openGuide"])
        case .record:
            send(["event": "record"])
        case .orientation:
            send(["event": "toggleOrientation"])
        case .favorite:
            send(["event": "toggleFavorite"])
        case .syncplay:
            if party != nil { presentWatchParty() } else { presentSyncPlay() }
        case .goLive:
            player.seekToLiveEdge()
            if isPaused() { togglePlayPause() }
        case .more:
            presentMoreMenu()
        case .volume, .fullscreen, .floatOnTop:
            break
        }
    }

    // The Dart side pauses before requesting this and resumes on Continue, so
    // the modal never touches the transport itself. Returning true is the
    // promise that the prompt will be on screen, which the Dart side needs
    // before it blocks waiting for an answer.
    func presentStillWatching() -> Bool {
        guard !stillWatchingShown else { return true }
        stillWatchingShown = true
        hideNextUpCard()
        if let presented = presentedViewController {
            presented.dismiss(animated: false) { [weak self] in
                self?.presentStillWatchingPanel()
            }
        } else {
            presentStillWatchingPanel()
        }
        return true
    }

    /// Panels are laid out for a television too, so on iPhone and iPad they go
    /// up through the same scaling host as the player.
    private func presentPanel(_ panel: UIViewController) {
        #if os(iOS)
        present(
            IosNativePlayerHostController(content: panel, closesOnOutsideTap: true), animated: true)
        #else
        let covering = panel
        covering.modalPresentationStyle = .overFullScreen
        present(covering, animated: true)
        #endif
    }

    private func presentStillWatchingPanel() {
        let panel = StillWatchingViewController(
            strings: promptStrings,
            accent: themeAccent,
            surface: hasThemeConfig ? glassSurface : UIColor(white: 0.1, alpha: 1),
            onContinue: { [weak self] in
                guard let self else { return }
                self.stillWatchingShown = false
                self.send(["event": "stillWatchingContinue"])
            },
            onExit: { [weak self] in
                guard let self else { return }
                self.stillWatchingShown = false
                self.send(["event": "stillWatchingStop"])
            })
        presentPanel(panel)
    }

    /// The wait and the 3, 2, 1 sit where the transport controls would.
    private var partyHolding: Bool { party?.waitingTitle != nil || party?.countdownTo != nil }

    func applyWatchParty(_ args: [String: Any]?) {
        let wasActive = party != nil
        let wasHolding = partyHolding
        party = args.map(WatchPartyState.init)
        partyOverlay.accent = themeAccent
        partyOverlay.apply(party)
        // Dismissed like Back does, so a paused player doesn't keep them up.
        if partyHolding, !wasHolding {
            osdDismissed = true
            hideOsd()
        }
        if wasActive != (party != nil) { rebuildControls() }
        if let party {
            partyPanel?.apply(party)
        } else if let panel = partyPanel {
            (panel.parent ?? panel).dismiss(animated: true)
        }
    }

    func showToast(_ text: String) {
        partyOverlay.showToast(text: text, icon: nil)
    }

    func showWatchPartyEvent(_ args: [String: Any]) {
        guard party != nil else { return }
        let text = (args["text"] as? String) ?? ""
        let name = (args["name"] as? String) ?? ""
        switch args["type"] as? String {
        case "toast": partyOverlay.showToast(text: text, icon: (args["icon"] as? String) ?? "")
        case "chat": partyOverlay.showChat(name: name, text: text)
        case "reaction": partyOverlay.showReaction(kind: (args["kind"] as? String) ?? "", name: name)
        default: break
        }
    }

    private func presentWatchParty() {
        guard let party else { return }
        #if os(iOS)
        let showsFocus = keyboardDriven
        #else
        let showsFocus = true
        #endif
        let panel = WatchPartyPanelViewController(
            state: party,
            accent: themeAccent,
            surface: hasThemeConfig ? glassSurface : UIColor(white: 0.1, alpha: 1),
            showsFocus: showsFocus,
            onAction: { [weak self] action in self?.send(action) },
            onClosed: { [weak self] in
                #if os(iOS)
                self?.becomeFirstResponder()
                #endif
            })
        partyPanel = panel
        presentPanel(panel)
    }

    private func presentSyncPlay() {
        guard let group = syncPlay else { return }
        let panel = SyncPlayPanelViewController(
            groupName: group.name,
            participants: group.participants,
            ignoreWait: group.ignoreWait,
            strings: promptStrings,
            onIgnoreWait: { [weak self] value in self?.send(["event": "syncplayIgnoreWait", "value": value]) },
            onLeave: { [weak self] in self?.send(["event": "syncplayLeave"]) })
        presentPanel(panel)
    }

    private var carouselTheme: ChannelCarouselTheme {
        ChannelCarouselTheme(
            accent: themeAccent,
            surface: hasThemeConfig ? glassSurface : UIColor(white: 0.1, alpha: 1),
            surfaceVariant: glassSurfaceVariant,
            onSurface: hasThemeConfig ? glassOnSurface : .white,
            rangeTrack: glassRangeTrack,
            rangeProgress: hasThemeConfig ? glassRangeProgress : themeAccent,
            isGlass: glassActive)
    }

    private func presentChannelCarousel() {
        guard !channelList.isEmpty, presentedViewController == nil else { return }
        // Opening from the OSD button should put the OSD back on the way out.
        let restoreOsd = isOsdOnScreen
        hideOsd()
        let overlay = ChannelCarouselOverlayViewController(
            entries: channelList,
            startIndex: selectedChannelIndex,
            theme: carouselTheme)
        overlay.onChannelSelected = { [weak self] channelId in
            self?.send(["event": "selectChannel", "channelId": channelId])
        }
        overlay.onShowControls = { [weak self] in
            self?.showOsd()
        }
        overlay.onDismissed = { [weak self] in
            if restoreOsd { self?.showOsd() }
        }
        channelCarousel = overlay
        #if os(iOS)
        // The carousel is laid out for a television, so it goes up through the
        // scaling host. It closes itself on a tap outside, which keeps its
        // slide out and puts the controls back the way the remote does.
        present(IosNativePlayerHostController(content: overlay), animated: false)
        #else
        overlay.modalPresentationStyle = .overFullScreen
        present(overlay, animated: false)
        #endif
    }

    private func updateFocusHighlight() {
        for (id, container) in controlViews {
            #if os(tvOS)
            let showsFocus = true
            #else
            // A touch screen has no focus to show until a key is pressed.
            let showsFocus = keyboardDriven
            #endif
            let isFocused = showsFocus && focusedControl == id
            container.backgroundColor =
                isFocused ? .white : UIColor(white: 1, alpha: 0)
            controlIcons[id]?.tintColor = isFocused ? .black : controlTint(for: id)
            container.transform =
                isFocused ? CGAffineTransform(scaleX: 1.1, y: 1.1) : .identity
            // A centered transport button sits on its own glass, which the
            // white focus fill replaces.
            container.subviews.first { $0 is UIVisualEffectView }?.alpha = isFocused ? 0 : 1
        }
        let scrubFocused = focusedZone == .scrubber
        let thicker = scrubFocused ? CGAffineTransform(scaleX: 1, y: 1.5) : .identity
        scrubber.transform = thicker
        chapterOverlay.transform = thicker
        positionScrubKnob()
        scrubber.trackTintColor =
            scrubFocused ? UIColor(white: 1, alpha: 0.45) : UIColor(white: 1, alpha: 0.28)
        updateTooltip()
    }

    private func tooltipText(for id: ControlId) -> String {
        let key: String
        switch id {
        case .playPause: key = isPaused() ? "play" : "pause"
        case .favorite: key = isFavorite ? "unfavorite" : "favorite"
        case .syncplay:
            if let party { return party.string("button", "Watch Party") }
            key = id.rawValue
        case .record: key = liveRecord?.timer == true ? "cancelRecording" : "record"
        case .orientation: key = orientationLock == true ? "orientationUnlock" : "orientationLock"
        default: key = id.rawValue
        }
        return promptStrings.label(key)
    }

    private func updateTooltip() {
        #if os(iOS)
        // The tooltip names the focused button, and a touch screen has none.
        if !keyboardDriven {
            tooltipView.isHidden = true
            return
        }
        #endif
        guard presentedViewController == nil, let focused = focusedControl,
            let control = controlViews[focused]
        else {
            tooltipView.isHidden = true
            return
        }
        tooltipLabel.text = tooltipText(for: focused)
        tooltipLabel.sizeToFit()
        let padH: CGFloat = 16
        let padV: CGFloat = 8
        let width = tooltipLabel.bounds.width + padH * 2
        let height = tooltipLabel.bounds.height + padV * 2
        let controlFrame = control.convert(control.bounds, to: osdContainer)
        tooltipLabel.frame = CGRect(
            x: padH, y: padV, width: tooltipLabel.bounds.width,
            height: tooltipLabel.bounds.height)
        let minX: CGFloat = 90
        let maxX = osdContainer.bounds.width - 90 - width
        let x = min(max(minX, controlFrame.midX - width / 2), max(minX, maxX))
        // Under the transport, which sits at the bottom edge, and over the dock,
        // so neither covers the title.
        let y =
            controls.contains(focused)
            ? min(controlFrame.maxY + 20, osdContainer.bounds.height - height - 4)
            : controlFrame.minY - height - 24
        tooltipView.frame = CGRect(x: x, y: y, width: width, height: height)
        tooltipView.isHidden = false
    }

    private func send(_ event: [String: Any]) { onEvent?(event) }

    private func sendCinemaSkip(_ action: String) {
        send(["event": "cinemaSkipAction", "action": action, "generation": cinemaSkipGeneration])
    }

    private var isGroupCoordinated: Bool { party != nil || syncPlay != nil }

    private func togglePlayPause() {
        if party == nil && scrub.targetMs != nil && !clickpadSeekingAllowed {
            // Let the play/pause press act on the current player state,
            // without the abandoned preview resuming playback first.
            scrub.resumesAfter = false
            abandonScrub()
        }
        if isGroupCoordinated {
            if scrub.targetMs != nil {
                scrub.commit()
                return
            }
            switch player.state {
            case .playing, .buffering, .opening: send(["event": "pause"])
            default: send(["event": "play"])
            }
            return
        }
        // During a paused scrub session play means go to the scrubbed spot
        // and carry on from there, not resume where the video was paused.
        if scrub.targetMs != nil {
            scrub.resumesAfter = true
            scrub.commit()
            return
        }
        switch player.state {
        case .playing, .buffering, .opening:
            player.pause()
        case .paused where rewindsOnPlay && !isLive:
            send(["event": "play"])
        default:
            player.resume()
        }
    }

    private func isPaused() -> Bool {
        player.state == .paused
    }

    private func adjustScrub(byMs deltaMs: Int) {
        if !isLive {
            trickplay.prefetch(
                aroundMs: scrub.shownMs ?? scrub.positionMs, durationMs: durationMs,
                forward: deltaMs > 0, sheetsAhead: 2)
        }
        scrub.adjust(byMs: deltaMs)
    }

    private var durationMs: Int { Int(player.duration * 1000) }

    private func abandonScrub() {
        scrubHoldTimer?.invalidate()
        scrubHoldTimer = nil
        scrub.abandon()
    }

    private func setupScrub() {
        scrub.isLive = { [weak self] in self?.isLive == true }
        scrub.inParty = { [weak self] in self?.isGroupCoordinated == true }
        scrub.send = { [weak self] in self?.send($0) }
        scrub.onChange = { [weak self] in
            self?.renderProgress()
            self?.updateTrickplay()
        }
        trickplay.onLoad = { [weak self] in self?.updateTrickplay() }
    }

    private var controlsBuiltWithRewind = false

    private var rewindRange: ClosedRange<Double>? { isLive ? player.rewindRange : nil }

    private func step(byMs deltaMs: Int) {
        guard !isLive || rewindRange != nil else { return }
        let fromMs = party == nil ? scrub.stepBaseMs : scrub.positionMs
        scrub.jump(toMs: fromMs + deltaMs)
    }

    func seekFromHost(toSeconds seconds: TimeInterval) {
        abandonScrub()
        player.seek(to: seconds)
    }

    private func hideTrickplay() {
        trickplayContainer.isHidden = true
        trickplayStrip.isHidden = true
        trickplayCover.isHidden = true
    }

    private func updateTrickplay() {
        guard trickplay.hasPreview, let target = scrub.shownMs, player.duration > 0 else {
            hideTrickplay()
            return
        }
        if trickplay.mode == .full {
            trickplayContainer.isHidden = true
            trickplayStrip.isHidden = true
            renderTrickplayCover(targetMs: target)
            return
        }
        trickplayCover.isHidden = true

        let scrubFrame = scrubber.convert(scrubber.bounds, to: osdContainer)
        let trackWidth = scrubFrame.width
        guard trackWidth > 0 else {
            hideTrickplay()
            return
        }
        // The preview stands on the timeline's glass, not on the bar inside it.
        let scrubberGap: CGFloat = 14
        let previewBottom = timelineGlass.convert(timelineGlass.bounds, to: osdContainer).minY - scrubberGap
        let timelineTopInView = timelineGlass.convert(timelineGlass.bounds, to: view).minY
        let budget = timelineTopInView - scrubberGap - topContainer.frame.maxY
        let tile = trickplay.tileSize(trackWidth: trackWidth, budget: budget)
        let travel = trickplay.tileTravel(
            budget: budget, trackWidth: trackWidth, tileHeight: tile.height)
        let mainLeft = trickplay.tileLeft(
            fraction: Double(target) / Double(durationMs), trackWidth: trackWidth,
            tileWidth: tile.width)
        let y = previewBottom - travel - tile.height

        if trickplay.mode == .strip {
            trickplayContainer.isHidden = true
            renderTrickplayStrip(
                targetMs: target, mainLeft: mainLeft, originX: scrubFrame.minX, y: y, tile: tile,
                trackWidth: trackWidth)
            return
        }
        trickplayStrip.isHidden = true
        trickplayContainer.layer.borderColor = themeAccent.cgColor
        trickplayContainer.frame = CGRect(
            x: scrubFrame.minX + mainLeft, y: y, width: tile.width, height: tile.height)
        trickplayImageView.frame = trickplayContainer.bounds
        if let image = trickplayTile(atMs: target) {
            trickplayImageView.image = image
            trickplayContainer.isHidden = false
        } else {
            trickplayContainer.isHidden = true
        }
    }

    private func renderTrickplayStrip(
        targetMs: Int, mainLeft: CGFloat, originX: CGFloat, y: CGFloat, tile: CGSize,
        trackWidth: CGFloat
    ) {
        let spacing = TrickplayStore.stripSpacing
        let step = tile.width + spacing
        let (leftCount, rightCount) = TrickplayStore.stripCounts(
            tileLeft: mainLeft, tileWidth: tile.width, trackWidth: trackWidth)
        let count = leftCount + 1 + rightCount
        while trickplayStripTiles.count < count {
            let tileView = UIImageView()
            tileView.contentMode = .scaleAspectFill
            tileView.clipsToBounds = true
            tileView.backgroundColor = .black
            tileView.layer.cornerRadius = 8
            trickplayStrip.addSubview(tileView)
            trickplayStripTiles.append(tileView)
        }
        for (index, tileView) in trickplayStripTiles.enumerated() {
            tileView.isHidden = index >= count
        }
        let leftOffset = mainLeft - CGFloat(leftCount) * step
        trickplayStrip.frame = CGRect(
            x: originX + leftOffset, y: y, width: CGFloat(count) * step - spacing,
            height: tile.height)
        let stepMs = max(skipForwardMs, 1)
        for index in 0..<count {
            let slot = index - leftCount
            let tileView = trickplayStripTiles[index]
            tileView.frame = CGRect(
                x: CGFloat(index) * step, y: 0, width: tile.width, height: tile.height)
            tileView.layer.borderWidth = slot == 0 ? 2 : 1
            tileView.layer.borderColor =
                slot == 0 ? themeAccent.cgColor : UIColor(white: 1, alpha: 0.25).cgColor
            let image = trickplayTile(atMs: targetMs + slot * stepMs)
            tileView.image = image
            tileView.alpha = image == nil ? 0 : 1
        }
        trickplayStrip.isHidden = false
    }

    private func renderTrickplayCover(targetMs: Int) {
        trickplayCover.frame = view.bounds
        switch player.zoomMode {
        case .fit: trickplayCover.contentMode = .scaleAspectFit
        case .zoomToFill: trickplayCover.contentMode = .scaleAspectFill
        case .stretch: trickplayCover.contentMode = .scaleToFill
        }
        if let image = trickplayTile(atMs: targetMs) {
            trickplayCover.image = image
            trickplayCover.isHidden = false
        } else {
            trickplayCover.isHidden = true
        }
    }

    private func trickplayTile(atMs ms: Int) -> UIImage? {
        trickplay.tile(atMs: ms, durationMs: durationMs).map { UIImage(cgImage: $0) }
    }

    private func setSubtitlesRaised(_ raised: Bool) {
        guard raised != subtitlesRaised else { return }
        subtitlesRaised = raised
        reapplySubtitleClearance()
    }

    /// An appearance change can reset the native position while the OSD is still visible.
    func reapplySubtitleClearance() {
        player.setSubtitlePosition(
            subtitlesRaised ? min(baseSubtitlePos, Self.subtitleRaisedPosition) : baseSubtitlePos)
    }

    /// The dim, the top bar, the bottom bar and, on iOS, the centered
    /// transport come and go together. Only the top bar's close button is any
    /// use on a phone before the video shows.
    private func setOsdShown(_ shown: Bool) {
        osdShown = shown
        let alpha = shown ? 1 - controlsDimming : 0
        partyOverlay.setBottomInset(shown ? 340 : 0)
        topContainer.alpha = alpha
        #if os(iOS)
        let ready = loadingDismissed
        centerTransport.alpha = ready ? alpha : 0
        #else
        let ready = true
        #endif
        osdScrim.alpha = shown && ready ? 1 : 0
        osdContainer.alpha = ready ? alpha : 0
        layoutSkipButton(osdShown: shown)
        view.layoutIfNeeded()
    }

    /// Cinema Mode keeps its button low. Otherwise it rises over the dock
    /// while the controls are up and settles back when they go.
    private func layoutSkipButton(osdShown: Bool) {
        skipBottomConstraint?.constant =
            cinemaSkipActive ? -48 : -(osdShown ? Self.skipRaisedInset : Self.skipRestingInset)
    }

    /// A transform rather than a constraint, so moving it every tick doesn't
    /// lay out the whole player.
    private func positionScrubKnob() {
        let x = CGFloat(scrubber.progress) * scrubber.bounds.width
        let scale: CGFloat = focusedZone == .scrubber ? 1.3 : 1
        scrubKnob.transform = CGAffineTransform(translationX: x, y: 0).scaledBy(x: scale, y: scale)
    }

    private func hideOsd() {
        setSubtitlesRaised(false)
        UIView.animate(withDuration: 0.3) {
            self.setOsdShown(false)
        }
    }

    // Alpha drops to 0 the moment the hide animation starts while the OSD
    // keeps rendering through the fade, so the presentation layer is what
    // says whether the user can still see it.
    private var isOsdOnScreen: Bool {
        if osdShown { return true }
        guard let presented = topContainer.layer.presentation() else { return false }
        return presented.opacity > 0.1
    }

    /// Every player menu opens as a glass card over the button that asked for
    /// it. The sheet only carries the actions, and their handlers come from
    /// makePlayerAction, the same ones the session remote runs.
    private func presentSheet(_ sheet: UIAlertController, from id: ControlId) {
        let entries = sheet.actions.filter(\.isEnabled).map { action in
            var title = action.title ?? ""
            let checked = title.hasPrefix("\u{2713} ")
            if checked { title.removeFirst(2) }
            let run = remoteMenuActions[ObjectIdentifier(action)] ?? { _ in }
            return GlassMenuViewController.Entry(
                title: title, checked: checked, isCancel: action.style == .cancel,
                run: { run(action) })
        }
        presentGlassMenu(title: sheet.title, message: sheet.message, entries: entries, from: id)
    }

    private func presentGlassMenu(
        title: String?, message: String?, entries: [GlassMenuViewController.Entry], from id: ControlId
    ) {
        // A menu reached through More hangs from the More button.
        let anchor = controlViews[id] ?? controlViews[.more]
        let menu = GlassMenuViewController(
            title: title, message: message, entries: entries,
            anchor: anchor.map { $0.convert($0.bounds, to: nil) })
        menu.onClosed = { [weak self] in
            guard let self else { return }
            #if os(iOS)
            self.becomeFirstResponder()
            #endif
            self.showOsd()
            self.updateFocusHighlight()
        }
        present(menu, animated: true)
        updateTooltip()
    }

    private func presentMoreMenu() {
        let entries = moreControls.map { id in
            GlassMenuViewController.Entry(
                title: tooltipText(for: id), value: moreValue(for: id), symbol: iconName(for: id),
                run: { [weak self] in self?.activate(id) })
        }
        presentGlassMenu(title: nil, message: nil, entries: entries, from: .more)
    }

    private func moreValue(for id: ControlId) -> String? {
        switch id {
        case .speed:
            let rate = Double(player.rate)
            return rate > 0 && abs(rate - 1) >= 0.01 ? String(format: "%g\u{00D7}", rate) : nil
        case .quality:
            return promptStrings.quality(selectedBitrateMbps)
        case .sleepTimer:
            return sleepTimer?.remaining
        default:
            return nil
        }
    }

    private func presentAudioMenu() {
        let sheet = self.makePlayerMenu(
            title: promptStrings.label("audio"), message: nil, preferredStyle: .actionSheet)
        for track in audioTracks {
            sheet.addAction(
                self.makePlayerAction(title: ticked(track.name, track.selected), style: .default) {
                    [weak self] _ in
                    self?.send(["event": "selectAudio", "index": track.index])
                })
        }
        let delayLabel = subtitleText("audioDelayLabel")
        if !delayLabel.isEmpty {
            sheet.addAction(self.makePlayerAction(title: delayLabel + "…", style: .default) {
                [weak self] _ in self?.presentAudioDelayPanel(label: delayLabel)
            })
        }
        sheet.addAction(self.makePlayerAction(title: promptStrings.label("cancel"), style: .cancel))
        presentSheet(sheet, from: .audio)
    }

    private func subtitleText(_ key: String) -> String { subtitleMenu.text(key) }

    private func presentSubtitleMenu(secondary: Bool = false, selectTrack: Bool = false) {
        let secondaryTracks = subtitleMenu.secondaryTracks
        let tracks = secondary ? secondaryTracks : subtitleTracks
        let showSlots = !secondary && !selectTrack && !secondaryTracks.isEmpty
        let showControls = secondary || !selectTrack
        let sheet = makePlayerMenu(
            title: secondary ? subtitleText("secondaryTitle") : subtitleText("menuTitle"),
            message: nil, preferredStyle: .actionSheet)
        if showSlots {
            sheet.addAction(makePlayerAction(title: subtitleText("primaryTitle"), style: .default) {
                [weak self] _ in self?.presentSubtitleMenu(selectTrack: true)
            })
            sheet.addAction(makePlayerAction(title: subtitleText("title"), style: .default) {
                [weak self] _ in self?.presentSubtitleMenu(secondary: true)
            })
        } else {
            let offTitle = ticked(subtitleText("off"), !tracks.contains(where: \.selected))
            sheet.addAction(makePlayerAction(title: offTitle, style: .default) { [weak self] _ in
                self?.selectSubtitle(-1, secondary: secondary)
            })
            for track in tracks {
                sheet.addAction(makePlayerAction(title: ticked(track.name, track.selected), style: .default) {
                    [weak self] _ in self?.selectSubtitle(track.index, secondary: secondary)
                })
            }
        }
        if showControls {
            sheet.addAction(makePlayerAction(title: subtitleText("delayLabel") + "…", style: .default) {
                [weak self] _ in self?.presentSubtitleDelayPanel(secondary: secondary)
            })
            for field in subtitleMenu.appearanceFields(secondary: secondary) {
                sheet.addAction(makePlayerAction(title: subtitleMenu.title(of: field) + "…", style: .default) {
                    [weak self] _ in self?.presentSubtitleAppearanceMenu(field: field)
                })
            }
        }
        if !secondary && !showSlots && canDownloadSubtitles {
            sheet.addAction(makePlayerAction(title: promptStrings.label("downloadSubtitles") + "…", style: .default) {
                [weak self] _ in self?.beginSubtitleSearch()
            })
        }
        sheet.addAction(makePlayerAction(title: subtitleText("cancel"), style: .cancel))
        presentSheet(sheet, from: .subtitles)
    }

    /// Applies a subtitle choice from a system remote, where -1 turns both
    /// slots off. Returns false once the player is gone. A player hidden
    /// behind the guide keeps playing, so it takes the choice too.
    func selectSubtitleFromRemote(_ index: Int) -> Bool {
        guard viewIfLoaded?.window != nil || keepsPlayingWhileHidden, !isBeingDismissed
        else { return false }
        selectSubtitle(index, secondary: false)
        if index < 0 {
            selectSubtitle(-1, secondary: true)
        }
        return true
    }

    private func selectSubtitle(_ index: Int, secondary: Bool) {
        if secondary {
            send(["event": "selectSecondarySubtitle", "index": index])
        } else {
            send(["event": "selectSubtitle", "index": index])
        }
    }

    /// The delay sits at the top, clear of the subtitles it moves, and the
    /// controls step aside until it closes.
    private func presentSubtitleDelayPanel(secondary: Bool) {
        let panel = SubtitleDelayPanelViewController(
            secondary: secondary,
            label: subtitleText(secondary ? "secondaryDelayLabel" : "delayLabel"),
            resetTitle: subtitleText("reset"),
            delay: secondary ? player.secondaryDelayAdjustment : player.subtitleOverlay.delaySeconds,
            accent: themeAccent,
            showsTimeline: !isLive,
            position: { [weak self] in self?.player.currentTime ?? 0 },
            applyDelay: { [weak self] seconds in
                self?.applySubtitleDelay(seconds, secondary: secondary) ?? seconds
            })
        panel.onClosed = { [weak self] in self?.showOsd() }
        delayPanel = panel
        hideOsd()
        presentPanel(panel)
        if !isLive {
            send(["event": "loadSubtitleCues", "secondary": secondary])
        }
    }

    func showSubtitleCues(_ args: [String: Any]) {
        guard let panel = delayPanel,
            panel.secondary == (args["secondary"] as? Bool ?? false)
        else { return }
        panel.setCues(
            parseSubtitleCues(args["cues"]).map {
                SubtitleTimelineView.Cue(start: $0.start, end: $0.end, text: $0.text)
            })
    }

    private func applySubtitleDelay(_ seconds: TimeInterval, secondary: Bool) -> TimeInterval {
        let rounded = (seconds * 10).rounded() / 10
        if secondary {
            let bounded = min(max(rounded, -5), 5)
            player.setSecondarySubtitleDelay(bounded)
            send(["event": "setSecondarySubtitleDelay", "delayMs": Int((bounded * 1000).rounded())])
            return bounded
        }
        player.setSubtitleDelay(rounded)
        send(player.delaysEvent)
        return rounded
    }

    private func presentAudioDelayPanel(label: String) {
        let panel = SubtitleDelayPanelViewController(
            secondary: false,
            label: label,
            resetTitle: subtitleText("reset"),
            delay: player.audioDelaySeconds,
            accent: themeAccent,
            showsTimeline: false,
            position: { 0 },
            applyDelay: { [weak self] seconds in
                // The engine carries 2 s either way.
                let bounded = min(max((seconds * 10).rounded() / 10, -2), 2)
                self?.scheduleAudioDelay(bounded)
                return bounded
            })
        panel.onClosed = { [weak self] in self?.showOsd() }
        delayPanel = panel
        hideOsd()
        presentPanel(panel)
    }

    /// Each change re-cuts the stream at the playhead, so a run of presses is
    /// applied once.
    private func scheduleAudioDelay(_ seconds: TimeInterval) {
        audioDelayTimer?.invalidate()
        audioDelayTimer = Timer.scheduledTimer(withTimeInterval: 0.35, repeats: false) {
            [weak self] _ in
            Task { @MainActor in
                guard let self else { return }
                self.player.setAudioDelay(seconds)
                self.send(self.player.delaysEvent)
            }
        }
    }

    private func presentSubtitleAppearanceMenu(field: String) {
        let color = field == "textColor"
        let sheet = makePlayerMenu(
            title: subtitleMenu.title(of: field),
            message: color ? nil : subtitleMenu.valueText(of: field), preferredStyle: .actionSheet)
        let choices = color
            ? subtitleMenu.colors.map { (ticked($0.title, $0.selected), $0.value) }
            : subtitleMenu.steps(for: field).map { ($0.title, $0.value) }
        for (title, value) in choices {
            sheet.addAction(makePlayerAction(title: title, style: .default) { [weak self] _ in
                guard let self else { return }
                if let event = self.subtitleMenu.set(field, to: value) { self.send(event) }
                self.presentSubtitleAppearanceMenu(field: field)
            })
        }
        sheet.addAction(makePlayerAction(title: subtitleText("done"), style: .cancel))
        presentSheet(sheet, from: .subtitles)
    }

    private func beginSubtitleSearch() {
        send(["event": "searchSubtitles"])
    }

    /// Put up a spinner-less "working on it" alert for the stretch between
    /// picking a subtitle and the server listing it. Without this the sheet just
    /// closes and nothing happens for as long as the refresh takes, which reads
    /// as the press having been ignored.
    func showSubtitleProgress(_ message: String) {
        let alert = self.makePlayerMenu(title: message, message: nil, preferredStyle: .alert)
        subtitleProgressAlert = alert
        present(alert, animated: true)
    }

    /// Take the progress alert down. A message turns it into an alert the viewer
    /// has to acknowledge, which is how a failure or a subtitle that never
    /// turned up gets reported instead of being swallowed.
    func hideSubtitleProgress(message: String?) {
        dismissSubtitleProgress { [weak self] in
            guard let self, let message, !message.isEmpty else { return }
            let alert = self.makePlayerMenu(title: message, message: nil, preferredStyle: .alert)
            alert.addAction(self.makePlayerAction(title: "OK", style: .cancel))
            self.present(alert, animated: true)
        }
    }

    /// A message from Dart, such as how a recording change went or a channel
    /// that failed to tune. An action label adds a button that calls onAction.
    /// It goes over whatever is already up, like the channel strip.
    func presentMessage(
        _ message: String, title: String? = nil, actionLabel: String?, closeLabel: String,
        onAction: @escaping () -> Void
    ) {
        // A titled message (a server's) shows its title above the text;
        // otherwise the text is the alert's title, as before.
        let titled = !(title ?? "").isEmpty
        let alert = makePlayerMenu(
            title: titled ? title : message,
            message: titled ? message : nil,
            preferredStyle: .alert
        )
        if let actionLabel, !actionLabel.isEmpty {
            alert.addAction(makePlayerAction(title: actionLabel, style: .default) { _ in onAction() })
        }
        alert.addAction(makePlayerAction(title: closeLabel, style: .cancel))
        let show = { [weak self] in
            guard let self else { return }
            var top: UIViewController = self
            while let next = top.presentedViewController, !next.isBeingDismissed { top = next }
            top.present(alert, animated: true)
        }
        if isOnScreen { show() } else { pendingMessage = show }
    }

    /// Dismissal is asynchronous, so whatever comes next has to wait for the
    /// completion rather than be presented on top of an alert on its way out.
    private func dismissSubtitleProgress(then next: @escaping () -> Void) {
        guard let existing = subtitleProgressAlert else {
            next()
            return
        }
        subtitleProgressAlert = nil
        existing.dismiss(animated: true) { next() }
    }

    func presentRemoteSubtitleResults(_ results: [[String: Any]]) {
        let show = { [weak self] in
            guard let self else { return }
            let found = FoundSubtitle.parse(results)
            if found.isEmpty {
                let alert = self.makePlayerMenu(
                    title: self.promptStrings.label("noSubtitlesFound"), message: nil, preferredStyle: .alert)
                alert.addAction(self.makePlayerAction(title: "OK", style: .cancel))
                self.present(alert, animated: true)
                return
            }
            let sheet = self.makePlayerMenu(
                title: self.promptStrings.label("downloadSubtitles"), message: nil, preferredStyle: .actionSheet)
            for subtitle in found {
                sheet.addAction(
                    self.makePlayerAction(title: subtitle.name, style: .default) { [weak self] _ in
                        self?.send(["event": "downloadSubtitle", "id": subtitle.id])
                    })
            }
            sheet.addAction(self.makePlayerAction(title: promptStrings.label("cancel"), style: .cancel))
            self.presentSheet(sheet, from: .subtitles)
        }
        dismissSubtitleProgress { show() }
    }

    private func presentChapterMenu() {
        let chapters = self.chapters
        guard !chapters.isEmpty else { return }
        let positionMs = Int(player.currentTime * 1000)
        let panel = CardRowPanelViewController(
            title: promptStrings.label("chapters"),
            cards: chapters.map {
                (
                    title: $0.title, subtitle: formatPlaybackTime(Double($0.startMs) / 1000.0),
                    imageUrl: $0.imageUrl)
            },
            itemSize: CGSize(width: 400, height: 300),
            imageHeight: 225,
            currentIndex: chapters.lastIndex { $0.startMs <= positionMs } ?? 0,
            accent: themeAccent,
            placeholderSymbol: "film"
        ) { [weak self] index in
            guard let self else { return }
            self.dismiss(animated: true) {
                self.scrub.jump(toMs: chapters[index].startMs)
                self.showOsd()
            }
        }
        presentPanel(panel)
    }

    private func presentSpeedMenu() {
        let sheet = self.makePlayerMenu(
            title: promptStrings.label("speed"), message: nil, preferredStyle: .actionSheet)
        let current = Double(player.rate)
        for speed in playerSpeeds {
            let title = ticked(String(format: "%gx", speed), abs(speed - current) < 0.01)
            sheet.addAction(
                self.makePlayerAction(title: title, style: .default) {
                    [weak self] _ in
                    self?.send(["event": "setSpeed", "speed": speed])
                })
        }
        sheet.addAction(self.makePlayerAction(title: promptStrings.label("cancel"), style: .cancel))
        presentSheet(sheet, from: .speed)
    }

    private func presentSleepTimerMenu() {
        guard let sleepTimer else { return }
        presentSleepTimerChoices(sleepTimer.choices, message: sleepTimer.remaining)
    }

    /// Custom opens its lengths as a second menu of the same kind.
    private func presentSleepTimerChoices(_ choices: [SleepTimerMenu.Choice], message: String?) {
        let sheet = self.makePlayerMenu(
            title: promptStrings.label("sleepTimer"), message: message, preferredStyle: .actionSheet)
        for choice in choices {
            let title = choice.label + (choice.choices.isEmpty ? "" : "\u{2026}")
            sheet.addAction(
                self.makePlayerAction(title: ticked(title, choice.selected), style: .default) {
                    [weak self] _ in
                    if choice.choices.isEmpty {
                        self?.send(choice.event)
                    } else {
                        self?.presentSleepTimerChoices(choice.choices, message: choice.label)
                    }
                })
        }
        sheet.addAction(self.makePlayerAction(title: promptStrings.label("cancel"), style: .cancel))
        presentSheet(sheet, from: .sleepTimer)
    }

    private func presentQualityMenu() {
        let sheet = self.makePlayerMenu(
            title: promptStrings.label("quality"), message: nil, preferredStyle: .actionSheet)
        for mbps in playerBitrates {
            let title = ticked(promptStrings.quality(mbps), mbps == selectedBitrateMbps)
            sheet.addAction(
                self.makePlayerAction(title: title, style: .default) {
                    [weak self] _ in
                    self?.send(["event": "setBitrate", "mbps": mbps])
                })
        }
        sheet.addAction(self.makePlayerAction(title: promptStrings.label("cancel"), style: .cancel))
        presentSheet(sheet, from: .quality)
    }

    private func presentInfoPanel() {
        let panel = InfoPanelViewController(
            sections: playbackInfoSections(
                streamInfoSections, droppedFrames: player.droppedFrameCount,
                label: streamInfoDroppedFramesLabel),
            heading: streamInfoTitle,
            action: stats.map { [weak self] stats in
                (
                    title: self?.promptStrings.label(self?.statsHost == nil ? "showStats" : "hideStats") ?? "",
                    run: { self?.togglePlaybackStats(stats) }
                )
            })
        presentPanel(panel)
    }

    /// Live numbers over the picture, out of reach of touches and focus.
    private func togglePlaybackStats(_ info: PlaybackStatsInfo) {
        if let host = statsHost {
            statsHost = nil
            host.willMove(toParent: nil)
            host.view.removeFromSuperview()
            host.removeFromParent()
            return
        }
        let host = UIHostingController(
            rootView: PlaybackStatsOverlay(
                player: player, info: { [weak self] in self?.stats ?? info }, strings: promptStrings,
                scale: 2))
        host.view.translatesAutoresizingMaskIntoConstraints = false
        host.view.backgroundColor = .clear
        host.view.isUserInteractionEnabled = false
        host.sizingOptions = .intrinsicContentSize
        addChild(host)
        view.insertSubview(host.view, belowSubview: osdScrim)
        NSLayoutConstraint.activate([
            host.view.leadingAnchor.constraint(equalTo: titleBlock.leadingAnchor),
            // Below the top bar's buttons, so it stays put when they come up.
            host.view.topAnchor.constraint(equalTo: view.topAnchor, constant: 160),
        ])
        host.didMove(toParent: self)
        statsHost = host
    }

    /// Dart's answer to the `openEpisodes` the Episodes button sends.
    func showEpisodeBrowser(_ args: [String: Any]) {
        let content = EpisodeBrowserContent(args)
        if let browser = episodeBrowser {
            browser.update(content)
            return
        }
        // Something else already holds the screen, so Dart is told the browser
        // closed rather than left waiting on one that never opened.
        guard presentedViewController == nil else {
            send(["event": "episodesClosed"])
            return
        }
        let browser = EpisodeBrowserViewController(content: content, theme: carouselTheme)
        browser.onSelectSeason = { [weak self] seasonId in
            self?.send(["event": "selectEpisodesSeason", "seasonId": seasonId])
        }
        browser.onSelectEpisode = { [weak self] episodeId in
            self?.send(["event": "selectEpisode", "episodeId": episodeId])
        }
        browser.onClosed = { [weak self] in
            self?.send(["event": "episodesClosed"])
        }
        episodeBrowser = browser
        presentPanel(browser)
    }

    func updateEpisodeBrowser(_ args: [String: Any]) {
        episodeBrowser?.update(EpisodeBrowserContent(args))
    }

    func hideEpisodeBrowser() {
        episodeBrowser?.dismiss(animated: true)
    }

    private func presentCastPanel() {
        let people = castPeople
        let panel = CardRowPanelViewController(
            title: promptStrings.label("cast"),
            cards: people.map { (title: $0.name, subtitle: $0.subtitle, imageUrl: $0.imageUrl) },
            itemSize: CGSize(width: 240, height: 360),
            imageHeight: 280,
            currentIndex: nil,
            accent: themeAccent,
            placeholderSymbol: "person.fill"
        ) { [weak self] index in
            let personId = people[index].id
            guard let self, !personId.isEmpty else { return }
            self.dismiss(animated: true) {
                self.send(["event": "openCastPerson", "personId": personId])
            }
        }
        presentPanel(panel)
    }

    func showNextUpCard(_ args: [String: Any]) {
        // Drop any in-flight touch scrub so its pending seek can't land
        // underneath the card.
        finishPanScrub(commit: false)
        nextUp = NextUp(args)
        // updateOsd keeps the OSD down while the card is visible, so this
        // doesn't need to latch osdDismissed the way an explicit dismiss does.
        hideOsd()
        renderNextUpCard()
    }

    func updateNextUpCard(_ changes: [String: Any]) {
        nextUp?.update(changes)
        renderNextUpCard()
    }

    /// This view keeps a television's width on every screen, where the card is
    /// as big as the screen's own points make it.
    private var nextUpUnit: CGFloat {
        let width = view.bounds.width
        return (nextUp?.scale ?? 1) * width / (view.window?.bounds.width ?? width)
    }

    private func renderNextUpCard() {
        guard let nextUp else { return }
        let card = NextUpCard(
            card: nextUp, strings: promptStrings, unit: nextUpUnit,
            onAction: { [weak self] in self?.pressNextUpAction() },
            onClose: { [weak self] in self?.closeNextUpCard() })
        if let host = nextUpHost {
            host.rootView = card
            return
        }
        let host = UIHostingController(rootView: card)
        host.view.translatesAutoresizingMaskIntoConstraints = false
        host.view.backgroundColor = .clear
        #if os(tvOS)
        // The presses land in this controller, so the focus engine stays out.
        host.view.isUserInteractionEnabled = false
        #endif
        addChild(host)
        view.insertSubview(host.view, belowSubview: partyOverlay)
        NSLayoutConstraint.activate([
            host.view.topAnchor.constraint(equalTo: view.topAnchor),
            host.view.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            host.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            host.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        ])
        host.didMove(toParent: self)
        nextUpHost = host
    }

    private func pressNextUpAction() {
        guard let card = nextUp else { return }
        if card.playsNext { hideNextUpCard() }
        send(["event": card.playsNext ? "nextUpPlay" : "nextUpRemind"])
    }

    /// On Apple TV Menu goes back to the picture, so Close leaves the player.
    private func closeNextUpCard() {
        hideNextUpCard()
        #if os(tvOS)
        send(["event": "nextUpCancel"])
        #else
        send(["event": "nextUpDismiss"])
        #endif
    }

    func hideNextUpCard() {
        nextUp = nil
        guard let host = nextUpHost else { return }
        nextUpHost = nil
        host.willMove(toParent: nil)
        host.view.removeFromSuperview()
        host.removeFromParent()
    }

    private func updatePauseOverlay() {
        let shouldShow =
            !cinemaSkipActive && isPaused() && pauseOverview != nil && !isOsdOnScreen
        let visible = pauseOverlay.alpha > 0.5
        if shouldShow && !visible, let overview = pauseOverview {
            pauseTitleLabel.text = hasLogo ? headerPrimary : (headerPrimary.isEmpty ? headerSecondary : headerPrimary)
            setPauseText(overview)
            UIView.animate(withDuration: 0.25) { self.pauseOverlay.alpha = 1 }
        } else if !shouldShow && visible {
            UIView.animate(withDuration: 0.2) { self.pauseOverlay.alpha = 0 }
        }
    }

    private func showOsd() {
        guard !cinemaSkipActive else { return }
        lastShowAt = CACurrentMediaTime()
        osdDismissed = false
        setSubtitlesRaised(true)
        if !osdShown {
            UIView.animate(withDuration: 0.2) {
                self.setOsdShown(true)
            }
        }
    }

    private func renderProgress() {
        if isLive {
            renderLiveProgress()
            return
        }
        let duration = player.duration
        let current =
            scrub.shownMs.map { Double($0) / 1000.0 } ?? player.currentTime
        scrubber.progress = duration > 0 ? Float(min(1, max(0, current / duration))) : 0
        let text = { (slot: TimeSlot) in
            self.timeSlots.text(
                slot, current: current, duration: duration, rate: Double(self.player.rate))
        }
        belowLeftLabel.text = text(timeSlots.belowLeft)
        belowRightLabel.text = text(timeSlots.belowRight)
        setMetaLine(timeSlots.besideTitle.map(text))
        positionScrubKnob()
    }

    /// The two outer slots of the lower row sit at the ends of the timeline.
    /// The other four join into the line under the title.
    private func setMetaLine(_ parts: [String]) {
        let text = dotted(parts, gap: "  ")
        guard metaLabel.text != text else { return }
        metaLabel.text = text
        metaLabel.isHidden = text.isEmpty
    }

    /// Live has no runtime to lay out, so the program bounds take the ends of
    /// the timeline. The episode is the line under the title, and everything
    /// else stays clear.
    private func renderLiveProgress() {
        setMetaLine([liveProgram?.episodeLine ?? ""])
        defer { positionScrubKnob() }
        if let range = rewindRange {
            let span = range.upperBound - range.lowerBound
            let current =
                scrub.shownMs.map { Double($0) / 1000.0 } ?? player.currentTime
            let behind = max(0, range.upperBound - current)
            scrubber.progress = Float(min(1, max(0, (current - range.lowerBound) / span)))
            belowLeftLabel.text = timeSlots.clock.string(from: Date().addingTimeInterval(-behind))
            belowRightLabel.text =
                behind > AetherPlayerWrapper.liveEdgeSlackSeconds
                ? "-\(formatPlaybackTime(behind))" : promptStrings.label("live")
            let goLiveFocused =
                focusedZone == .buttons && controls.indices.contains(focusedControlIndex)
                && controls[focusedControlIndex] == .goLive
            if !goLiveFocused {
                controlIcons[.goLive]?.tintColor =
                    behind > AetherPlayerWrapper.liveEdgeSlackSeconds ? UIColor(white: 1, alpha: 0.85) : .systemRed
            }
        } else if let program = liveProgram, program.endMs > program.startMs {
            let nowMs = Date().timeIntervalSince1970 * 1000
            let span = Double(program.endMs - program.startMs)
            let progress = (nowMs - Double(program.startMs)) / span
            scrubber.progress = Float(min(1, max(0, progress)))
            belowLeftLabel.text = clockString(epochMs: program.startMs)
            belowRightLabel.text = clockString(epochMs: program.endMs)
        } else {
            scrubber.progress = 1
            belowLeftLabel.text = timeSlots.clock.string(from: Date())
            belowRightLabel.text = promptStrings.label("live")
        }
    }

    private func clockString(epochMs: Int) -> String {
        let date = Date(timeIntervalSince1970: Double(epochMs) / 1000.0)
        return timeSlots.clock.string(from: date)
    }

    private func updateOsd() {
        if isLive, (rewindRange != nil) != controlsBuiltWithRewind {
            let focused = controls.indices.contains(focusedControlIndex)
                ? controls[focusedControlIndex] : nil
            rebuildControls()
            if let focused, let index = controls.firstIndex(of: focused) {
                focusedControlIndex = index
                updateFocusHighlight()
            }
        }
        renderProgress()
        if scrub.shownMs == nil {
            trickplay.prefetch(
                aroundMs: scrub.positionMs, durationMs: durationMs, forward: true, sheetsAhead: 1)
        }
        if let playIcon = controlIcons[.playPause] {
            // Keeps whichever size the button was built at, docked or centered.
            playIcon.image = UIImage(
                systemName: isPaused() ? "play.fill" : "pause.fill",
                withConfiguration: playIcon.image?.symbolConfiguration
                    ?? UIImage.SymbolConfiguration(pointSize: 27 * Self.controlScale, weight: .medium))
        }
        #if os(iOS)
        for (id, control) in controlViews { control.accessibilityLabel = tooltipText(for: id) }
        #endif

        updateSkipSegmentCountdown()
        updatePauseOverlay()
        updateLoadingOverlay()
        updateBuffering()

        // A pause with a description puts the controls away at once so it shows.
        // The pause a scrub makes for its preview doesn't count.
        let describing = isPaused() && pauseOverview != nil
        if describing && !pausedWithDescription && scrub.shownMs == nil {
            osdDismissed = true
        }
        pausedWithDescription = describing

        // A glass menu opens over its button, so the controls stay up under it.
        #if os(iOS)
        let loading = !loadingDismissed
        #else
        let loading = false
        #endif
        let shouldShow = loading ||
            !cinemaSkipActive && !osdDismissed && !nextUpVisible && delayPanel == nil
            && ((isPaused() && pauseOverview == nil) || scrub.shownMs != nil
                || presentedViewController is GlassMenuViewController
                // It can't reach a control that isn't showing.
                || UIAccessibility.isVoiceOverRunning
                || (CACurrentMediaTime() - lastShowAt < hideDelay))
        updateSubtitleLoadingPill(osdShown: shouldShow)
        let visible = osdShown
        if shouldShow && !visible {
            setSubtitlesRaised(true)
            UIView.animate(withDuration: 0.2) {
                self.setOsdShown(true)
            }
        } else if !shouldShow && visible {
            setSubtitlesRaised(false)
            UIView.animate(withDuration: 0.3) {
                self.setOsdShown(false)
            }
        }
    }

}

extension NativeApplePlayerViewController: UIGestureRecognizerDelegate {
    func gestureRecognizer(
        _ gestureRecognizer: UIGestureRecognizer,
        shouldRecognizeSimultaneouslyWith _: UIGestureRecognizer
    ) -> Bool {
        #if os(iOS)
        // Once the hold wins, a swipe or tap can't start under it.
        if gestureRecognizer === speedHold || pictureTaps.contains(gestureRecognizer) {
            return false
        }
        #endif
        return true
    }

    #if os(iOS)
    /// Two quick presses on a button are two presses, not a double tap on the
    /// picture behind it.
    func gestureRecognizer(
        _ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch
    ) -> Bool {
        guard pictureTaps.contains(gestureRecognizer) else { return true }
        var touched = touch.view
        while let current = touched, current !== view {
            if current is UIControl || current.gestureRecognizers?.isEmpty == false { return false }
            touched = current.superview
        }
        return true
    }

    func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        gestureRecognizer !== speedHold || canHoldForSpeed
    }
    #endif
}

/// Roboto only ships in the Flutter assets, so it's registered with Core Text
/// once before the panel uses it.
private let robotoRegistered: Void = {
    guard let fonts = SubtitleFontLocator.bundledFontsDirectory() else { return }
    for name in ["Roboto-Regular", "Roboto-Bold"] {
        let url = URL(fileURLWithPath: fonts).appendingPathComponent("\(name).ttf")
        _ = CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
    }
}()

#if os(iOS)
/// Touch stands in for the Siri Remote on iPhone and iPad. Every gesture ends
/// in the same actions the remote's presses reach.
extension NativeApplePlayerViewController {
    private func setupTouchGestures() {
        let doubleTap = UITapGestureRecognizer(
            target: self, action: #selector(handleTouchDoubleTap(_:)))
        doubleTap.numberOfTapsRequired = 2
        view.addGestureRecognizer(doubleTap)

        let twoFingerTap = UITapGestureRecognizer(
            target: self, action: #selector(handleTouchTwoFingerTap))
        twoFingerTap.numberOfTouchesRequired = 2
        view.addGestureRecognizer(twoFingerTap)

        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTouchTap))
        tap.require(toFail: doubleTap)
        view.addGestureRecognizer(tap)

        pictureTaps = [doubleTap, tap]
        pictureTaps.forEach { $0.delegate = self }

        view.addGestureRecognizer(
            UIPanGestureRecognizer(target: self, action: #selector(handleTouchPan(_:))))
        speedHold.addTarget(self, action: #selector(handleSpeedHold(_:)))
        speedHold.delegate = self
        view.addGestureRecognizer(speedHold)
        setupSpeedHoldIndicator()
        volumeView.alpha = 0.01
        view.addSubview(volumeView)
        NotificationCenter.default.addObserver(
            self, selector: #selector(restoreBrightness),
            name: UIApplication.didEnterBackgroundNotification, object: nil)
        for indicator in [brightnessIndicator, volumeIndicator] {
            indicator.alpha = 0
            view.insertSubview(indicator, belowSubview: osdScrim)
        }

        skipSegmentButton.addGestureRecognizer(
            UITapGestureRecognizer(target: self, action: #selector(handleSkipSegmentTap)))

        setupTopBarButtons()
    }

    /// Not docked, the transport sits across the middle of the picture. It's
    /// added last so the pause card can't cover it, and it fades with the rest
    /// of the controls, which keeps it from taking touches while they're down.
    private func setupCenterTransport() {
        centerTransport.translatesAutoresizingMaskIntoConstraints = false
        centerTransport.axis = .horizontal
        centerTransport.alignment = .center
        centerTransport.spacing = 44
        centerTransport.alpha = 0
        view.addSubview(centerTransport)
        // A little above center, which keeps it clear of the raised skip button.
        let y = centerTransport.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -60)
        centerTransportY = y
        NSLayoutConstraint.activate([
            centerTransport.centerXAnchor.constraint(equalTo: view.centerXAnchor), y,
        ])
    }

    /// The safe area is in the screen's points, and this view is drawn on a
    /// wider canvas that gets shrunk to fit.
    private func layoutPicture() {
        guard let screen = view.superview, screen.bounds.width > 0 else { return }
        let scale = view.bounds.width / screen.bounds.width
        let split = splitAtFold && view.bounds.height > view.bounds.width
        let safe = keepClearOfIsland ? screen.safeAreaInsets : .zero
        pictureView.frame = view.bounds.inset(
            by: UIEdgeInsets(
                top: 0, left: safe.left * scale,
                bottom: split ? view.bounds.height / 2 + 8 * scale : 0, right: safe.right * scale))
        let centerY = split ? view.bounds.height / 4 - 60 : -60
        if centerTransportY?.constant != centerY { centerTransportY?.constant = centerY }
    }

    /// Takes every touch while the controls are locked. Holding the pill lets
    /// them go.
    private func setupLockedOverlay() {
        lockedOverlay.frame = view.bounds
        lockedOverlay.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        lockedOverlay.isHidden = true
        view.addSubview(lockedOverlay)
        // The player's own recognizers sit on the view underneath, and they
        // would still see these touches.
        for recognizer in [
            UITapGestureRecognizer(), UIPanGestureRecognizer(), UILongPressGestureRecognizer(),
        ] {
            lockedOverlay.addGestureRecognizer(recognizer)
        }

        let pill = Self.makeGlass(radius: 42)
        lockedOverlay.addSubview(pill)
        let symbol = UIImageView(image: UIImage(systemName: "lock.fill"))
        symbol.tintColor = UIColor(white: 1, alpha: 0.8)
        symbol.contentMode = .scaleAspectFit
        unlockLabel.text = promptStrings.label("longPressToUnlock")
        unlockLabel.font = .systemFont(ofSize: 28, weight: .medium)
        unlockLabel.textColor = UIColor(white: 1, alpha: 0.8)
        let row = UIStackView(arrangedSubviews: [symbol, unlockLabel])
        row.translatesAutoresizingMaskIntoConstraints = false
        row.spacing = 16
        pill.contentView.addSubview(row)
        pill.addGestureRecognizer(
            UILongPressGestureRecognizer(target: self, action: #selector(handleUnlockHold(_:))))
        NSLayoutConstraint.activate([
            pill.topAnchor.constraint(
                equalTo: lockedOverlay.safeAreaLayoutGuide.topAnchor, constant: 46),
            pill.trailingAnchor.constraint(equalTo: timelineGlass.trailingAnchor),
            pill.heightAnchor.constraint(equalToConstant: 84),
            row.leadingAnchor.constraint(equalTo: pill.contentView.leadingAnchor, constant: 32),
            row.trailingAnchor.constraint(equalTo: pill.contentView.trailingAnchor, constant: -32),
            row.centerYAnchor.constraint(equalTo: pill.contentView.centerYAnchor),
            symbol.widthAnchor.constraint(equalToConstant: 34),
        ])
    }

    private func lockControls() {
        osdDismissed = true
        hideOsd()
        lockedOverlay.isHidden = false
    }

    @objc private func handleUnlockHold(_ recognizer: UILongPressGestureRecognizer) {
        guard recognizer.state == .began else { return }
        lockedOverlay.isHidden = true
        showOsd()
    }

    /// The remote leaves with its Menu button, which a touch screen doesn't
    /// have, so the top bar gets a close button on the left. AirPlay sits on
    /// the right, since a phone is where people pick a speaker or a TV.
    private func setupTopBarButtons() {
        let closeGlass = Self.makeGlass(radius: 52)
        let close = UIButton(type: .system)
        close.translatesAutoresizingMaskIntoConstraints = false
        close.tintColor = .white
        close.accessibilityLabel = promptStrings.label("close")
        close.setImage(
            UIImage(
                systemName: "xmark",
                withConfiguration: UIImage.SymbolConfiguration(pointSize: 40, weight: .semibold)),
            for: .normal)
        close.addAction(
            UIAction { [weak self] _ in self?.dismiss(animated: true) },
            for: .primaryActionTriggered)
        topContainer.addSubview(closeGlass)
        closeGlass.contentView.addSubview(close)

        let lock = UIButton(type: .system)
        lock.translatesAutoresizingMaskIntoConstraints = false
        lock.tintColor = .white
        lock.setImage(
            UIImage(
                systemName: "lock",
                withConfiguration: UIImage.SymbolConfiguration(pointSize: 40, weight: .semibold)),
            for: .normal)
        lock.addAction(
            UIAction { [weak self] _ in self?.lockControls() }, for: .primaryActionTriggered)
        lockButtonGlass.isHidden = !controlsLockAllowed
        topContainer.addSubview(lockButtonGlass)
        lockButtonGlass.contentView.addSubview(lock)

        let airPlayGlass = Self.makeGlass(radius: 52)
        let airPlay = AVRoutePickerView()
        airPlay.translatesAutoresizingMaskIntoConstraints = false
        airPlay.tintColor = .white
        airPlay.activeTintColor = themeAccent
        airPlay.prioritizesVideoDevices = true
        topContainer.addSubview(airPlayGlass)
        airPlayGlass.contentView.addSubview(airPlay)

        let closeTop = closeGlass.topAnchor.constraint(
            equalTo: topContainer.safeAreaLayoutGuide.topAnchor, constant: 36)
        self.closeTop = closeTop
        NSLayoutConstraint.activate([
            closeGlass.leadingAnchor.constraint(equalTo: titleBlock.leadingAnchor),
            closeTop,
            closeGlass.widthAnchor.constraint(equalToConstant: 104),
            closeGlass.heightAnchor.constraint(equalToConstant: 104),
            close.leadingAnchor.constraint(equalTo: closeGlass.contentView.leadingAnchor),
            close.trailingAnchor.constraint(equalTo: closeGlass.contentView.trailingAnchor),
            close.topAnchor.constraint(equalTo: closeGlass.contentView.topAnchor),
            close.bottomAnchor.constraint(equalTo: closeGlass.contentView.bottomAnchor),

            lockButtonGlass.trailingAnchor.constraint(
                equalTo: airPlayGlass.leadingAnchor, constant: -24),
            lockButtonGlass.centerYAnchor.constraint(equalTo: closeGlass.centerYAnchor),
            lockButtonGlass.widthAnchor.constraint(equalToConstant: 104),
            lockButtonGlass.heightAnchor.constraint(equalToConstant: 104),
            lock.leadingAnchor.constraint(equalTo: lockButtonGlass.contentView.leadingAnchor),
            lock.trailingAnchor.constraint(equalTo: lockButtonGlass.contentView.trailingAnchor),
            lock.topAnchor.constraint(equalTo: lockButtonGlass.contentView.topAnchor),
            lock.bottomAnchor.constraint(equalTo: lockButtonGlass.contentView.bottomAnchor),

            airPlayGlass.trailingAnchor.constraint(equalTo: timelineGlass.trailingAnchor),
            airPlayGlass.centerYAnchor.constraint(equalTo: closeGlass.centerYAnchor),
            airPlayGlass.widthAnchor.constraint(equalToConstant: 104),
            airPlayGlass.heightAnchor.constraint(equalToConstant: 104),
            airPlay.centerXAnchor.constraint(equalTo: airPlayGlass.contentView.centerXAnchor),
            airPlay.centerYAnchor.constraint(equalTo: airPlayGlass.contentView.centerYAnchor),
            airPlay.widthAnchor.constraint(equalToConstant: 84),
            airPlay.heightAnchor.constraint(equalToConstant: 84),
        ])
    }

    /// Keeps the bottom bar, which the other side controls are pinned to, and
    /// Skip inside the side safe area, and Close level with a corner camera.
    private func layoutSafeAreaMargins() {
        guard let screen = view.superview else { return }
        let safe = view.convert(screen.bounds.inset(by: screen.safeAreaInsets), from: screen)
        let left = safe.minX - view.bounds.minX
        let right = view.bounds.maxX - safe.maxX
        func set(_ constraint: NSLayoutConstraint?, _ constant: CGFloat) {
            if let constraint, constraint.constant != constant { constraint.constant = constant }
        }
        for constraint in bottomBarLeading { set(constraint, max(Self.margin, left)) }
        set(bottomBarTrailing, -max(Self.margin, right))
        set(skipTrailing, -max(48, right))
        var top: CGFloat = 36
        if let window = view.window, let camera = topCornerCutout(in: window) {
            let cameraY = view.convert(CGPoint(x: 0, y: camera.midY), from: window).y
            top = max(top, cameraY - view.safeAreaInsets.top - 52)
        }
        set(closeTop, top)
    }

    /// The camera cutout beside a top corner, if the screen has one there.
    private func topCornerCutout(in window: UIWindow) -> CGRect? {
        #if canImport(UIKit, _version: 9127.0.85)
        if #available(iOS 27.1, *) {
            let safe = window.bounds.inset(by: window.safeAreaInsets)
            return window.reservedRegions(kind: .occlusion).map(\.frame)
                .filter { $0.maxY < window.bounds.height / 3 && ($0.midX < safe.minX || $0.midX > safe.maxX) }
                .min { $0.width * $0.height < $1.width * $1.height }
        }
        #endif
        return nil
    }

    /// A drag sideways scrubs the way the remote's touch surface does, and one
    /// that starts on the timeline keeps the knob under the finger. With
    /// Swipe to Seek off it only scrubs while the controls show, since a drag
    /// is the only way to scrub here. Up or down changes brightness on the
    /// left half and volume on the right, the same as the Flutter player,
    /// while that setting is on.
    @objc private func handleTouchPan(_ recognizer: UIPanGestureRecognizer) {
        switch recognizer.state {
        case .began:
            panDirectionDecided = false
            verticalSwipe = nil
            panStartInWindow = recognizer.location(in: nil)
            touchPanSeeks = swipeSeekEnabled || isOsdOnScreen
            panScrubFollowsFinger =
                isOsdOnScreen
                && timelineGlass.bounds.insetBy(dx: 0, dy: -24)
                    .contains(recognizer.location(in: timelineGlass))
        case .changed:
            if !panDirectionDecided {
                let t = recognizer.translation(in: nil)
                if abs(t.y) > 24, abs(t.y) > abs(t.x) {
                    panDirectionDecided = true
                    beginVerticalSwipe()
                } else if abs(t.x) > 24 {
                    panDirectionDecided = true
                }
            }
            if verticalSwipe != nil {
                updateVerticalSwipe(recognizer)
                return
            }
        case .ended, .cancelled, .failed:
            if verticalSwipe != nil {
                verticalSwipe = nil
                return
            }
        default:
            break
        }
        if touchPanSeeks { handleScrubPan(recognizer) }
    }

    private func beginVerticalSwipe() {
        guard swipeGesturesEnabled, presentedViewController == nil, !nextUpVisible,
            let window = view.window
        else { return }
        // The top and bottom edges belong to the system's own swipes.
        let top = max(window.safeAreaInsets.top, 48)
        let bottom = max(window.safeAreaInsets.bottom, 48)
        guard panStartInWindow.y > top, panStartInWindow.y < window.bounds.height - bottom
        else { return }
        let isVolume = panStartInWindow.x > window.bounds.width / 2
        if !isVolume, brightnessBeforeSwipe == nil, let screen = window.windowScene?.screen {
            brightnessBeforeSwipe = (screen, screen.brightness)
        }
        let start =
            isVolume
            ? AVAudioSession.sharedInstance().outputVolume
            : Float(window.windowScene?.screen.brightness ?? 0.5)
        verticalSwipe = (isVolume, start)
    }

    @objc func restoreBrightness() {
        guard let saved = brightnessBeforeSwipe else { return }
        brightnessBeforeSwipe = nil
        saved.screen.brightness = saved.value
    }

    private func updateVerticalSwipe(_ recognizer: UIPanGestureRecognizer) {
        guard let swipe = verticalSwipe, let window = view.window else { return }
        let delta = Float(-recognizer.translation(in: nil).y / (window.bounds.height * 0.7))
        let value = min(1, max(0, swipe.startValue + delta))
        let percent = "\(Int((value * 100).rounded()))%"
        if swipe.isVolume {
            volumeView.subviews.lazy.compactMap { $0 as? UISlider }.first?.value = value
            volumeIndicator.flash(
                symbol: value <= 0
                    ? "speaker.slash.fill" : (value < 0.5 ? "speaker.wave.1.fill" : "speaker.wave.3.fill"),
                value: value, label: percent)
        } else {
            window.windowScene?.screen.brightness = CGFloat(value)
            brightnessIndicator.flash(
                symbol: value <= 0.25 ? "sun.min" : (value >= 0.75 ? "sun.max.fill" : "sun.max"),
                value: value, label: percent)
        }
    }

    /// Only with the controls down, so a slow press on a button isn't taken
    /// for a hold. Live can't run ahead of the broadcast.
    private var canHoldForSpeed: Bool {
        presentedViewController == nil && !nextUpVisible && !cinemaSkipActive && !isLive
            && !isOsdOnScreen && scrub.targetMs == nil && player.state == .playing
            && !isGroupCoordinated
    }

    @objc private func handleSpeedHold(_ recognizer: UILongPressGestureRecognizer) {
        switch recognizer.state {
        case .began:
            speedBeforeHold = Double(player.rate)
            send(["event": "setSpeed", "speed": 2])
            UIView.animate(withDuration: 0.2) { self.speedHoldIndicator.alpha = 1 }
        case .ended, .cancelled:
            guard let speed = speedBeforeHold else { return }
            speedBeforeHold = nil
            send(["event": "setSpeed", "speed": speed])
            UIView.animate(withDuration: 0.2) { self.speedHoldIndicator.alpha = 0 }
        default:
            break
        }
    }

    /// The Flutter player's 2x pill, at the doubled scale.
    private func setupSpeedHoldIndicator() {
        let text = NSMutableAttributedString(string: "2x ")
        let symbol = NSTextAttachment()
        symbol.image = UIImage(
            systemName: "forward.fill",
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 30, weight: .semibold)
        )?.withTintColor(.white, renderingMode: .alwaysOriginal)
        text.append(NSAttributedString(attachment: symbol))
        speedHoldIndicator.attributedText = text
        speedHoldIndicator.font = .systemFont(ofSize: 32, weight: .semibold)
        speedHoldIndicator.textColor = .white
        speedHoldIndicator.textAlignment = .center
        speedHoldIndicator.backgroundColor = UIColor(white: 0, alpha: 0.6)
        speedHoldIndicator.layer.cornerRadius = 28
        speedHoldIndicator.clipsToBounds = true
        speedHoldIndicator.alpha = 0
        speedHoldIndicator.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(speedHoldIndicator)
        NSLayoutConstraint.activate([
            speedHoldIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            speedHoldIndicator.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 48),
            speedHoldIndicator.widthAnchor.constraint(equalToConstant: 168),
            speedHoldIndicator.heightAnchor.constraint(equalToConstant: 72),
        ])
    }

    /// Placed the way the Flutter player aligns them, 85% of the way to a side.
    private func layoutGestureIndicators() {
        let size = GestureIndicatorView.size
        let bounds = view.bounds
        func frame(alignX: CGFloat) -> CGRect {
            CGRect(
                x: (bounds.width - size.width) * (alignX + 1) / 2,
                y: (bounds.height - size.height) / 2,
                width: size.width, height: size.height)
        }
        brightnessIndicator.frame = frame(alignX: gestureIndicatorsInverted ? 0.85 : -0.85)
        volumeIndicator.frame = frame(alignX: gestureIndicatorsInverted ? -0.85 : 0.85)
    }

    @objc private func handleTouchTap() {
        guard presentedViewController == nil, !nextUpVisible, loadingDismissed else { return }
        // Cinema Mode keeps the controls down, so a tap brings up the Skip
        // button the way the remote's right press does.
        if cinemaSkipActive {
            sendCinemaSkip("reveal")
            return
        }
        if isOsdOnScreen {
            osdDismissed = true
            hideOsd()
        } else {
            showOsd()
        }
    }

    /// Either side skips the way the remote's skip buttons do, and the middle
    /// plays or pauses.
    @objc private func handleTouchDoubleTap(_ recognizer: UITapGestureRecognizer) {
        guard presentedViewController == nil, !nextUpVisible else { return }
        if cinemaSkipActive {
            togglePlayPause()
            return
        }
        let x = recognizer.location(in: view).x
        let third = view.bounds.width / 3
        if isLive || (x >= third && x <= third * 2) {
            togglePlayPause()
        } else {
            activate(x < third ? .skipBack : .skipForward)
        }
        showOsd()
    }

    @objc private func handleTouchTwoFingerTap() {
        guard presentedViewController == nil, !nextUpVisible else { return }
        togglePlayPause()
    }

    @objc private func handleControlTap(_ recognizer: UITapGestureRecognizer) {
        guard let tapped = recognizer.view,
            let id = controlViews.first(where: { $0.value === tapped })?.key
        else { return }
        activate(id)
        showOsd()
    }

    @objc private func handleControlHold(_ recognizer: UILongPressGestureRecognizer) {
        guard recognizer.state == .began, togglesSubtitles else { return }
        presentSubtitleMenu()
        showOsd()
    }

    @objc private func handleSkipSegmentTap() {
        // Cinema Mode shows its Skip in the same button.
        if cinemaSkipActive {
            sendCinemaSkip("activate")
            return
        }
        guard skipSegmentActive else { return }
        hideSkipSegment()
        send(["event": "skipSegment"])
    }
}
#endif

private func infoFont(_ size: CGFloat, bold: Bool = false) -> UIFont {
    _ = robotoRegistered
    return UIFont(name: bold ? "Roboto-Bold" : "Roboto-Regular", size: size)
        ?? .systemFont(ofSize: size, weight: bold ? .semibold : .regular)
}

/// The Playback Information panel. Its rows aren't focusable, so Up and Down
/// scroll the list and Select or Back close it.
private final class InfoPanelViewController: UIViewController, RemotePlayerNavigable,
    UIScrollViewDelegate
{
    private static let panelWidth: CGFloat = 935
    private static let border: CGFloat = 2
    private static let side: CGFloat = 27
    private static let textWidth: CGFloat = panelWidth - 2 * border - 2 * side
    private static let scrollStep: CGFloat = 200
    private static let labelGap: CGFloat = 20

    private let sections: [[String: Any]]
    private let heading: String
    /// The button beside the heading, which Select presses.
    private let action: (title: String, run: () -> Void)?
    private let actionLabel = PaddedLabel()
    private let panel = UIView()
    private let scrollView = UIScrollView()
    private let thumb = UIView()
    private let dimText = UIColor(white: 1, alpha: 0.54)
    private var holdTimer: Timer?
    private var panStartY: CGFloat = 0

    init(
        sections: [[String: Any]], heading: String, action: (title: String, run: () -> Void)?
    ) {
        self.sections = sections
        self.heading = heading
        self.action = action
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(white: 0, alpha: 0.54)

        // The system dismisses presented controllers on menu through its own
        // window level recognizer. Owning one here wins the arbitration.
        let menuTap = UITapGestureRecognizer(target: self, action: #selector(closePanel))
        menuTap.allowedPressTypes = [NSNumber(value: UIPress.PressType.menu.rawValue)]
        view.addGestureRecognizer(menuTap)

        let pan = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
        pan.allowedTouchTypes = [NSNumber(value: UITouch.TouchType.indirect.rawValue)]
        view.addGestureRecognizer(pan)

        panel.translatesAutoresizingMaskIntoConstraints = false
        panel.backgroundColor = UIColor(white: 26.0 / 255.0, alpha: 0.9)
        panel.layer.cornerRadius = 33
        panel.layer.borderWidth = Self.border
        panel.layer.borderColor =
            UIColor(red: 142.0 / 255.0, green: 200.0 / 255.0, blue: 240.0 / 255.0, alpha: 0.33)
            .cgColor
        panel.clipsToBounds = true
        view.addSubview(panel)

        // The layer border draws inside the bounds, so the content lays out
        // inside this guide to stay clear of it.
        let inner = UILayoutGuide()
        panel.addLayoutGuide(inner)

        let title = UILabel()
        title.translatesAutoresizingMaskIntoConstraints = false
        title.text = heading
        title.font = infoFont(33, bold: true)
        title.textColor = .white
        panel.addSubview(title)

        actionLabel.translatesAutoresizingMaskIntoConstraints = false
        actionLabel.text = action?.title
        actionLabel.isHidden = action == nil
        actionLabel.font = infoFont(22, bold: true)
        actionLabel.textColor = .black
        actionLabel.backgroundColor = .white
        actionLabel.layer.cornerRadius = 10
        actionLabel.clipsToBounds = true
        actionLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        #if os(iOS)
        actionLabel.isUserInteractionEnabled = true
        actionLabel.addGestureRecognizer(
            UITapGestureRecognizer(target: self, action: #selector(pressAction)))
        #endif
        panel.addSubview(actionLabel)

        let rule = UIView()
        rule.translatesAutoresizingMaskIntoConstraints = false
        rule.backgroundColor = UIColor(white: 1, alpha: 0.08)
        panel.addSubview(rule)

        let list = UIStackView(arrangedSubviews: listViews())
        list.translatesAutoresizingMaskIntoConstraints = false
        list.axis = .vertical

        // On tvOS scrolling is driven from the presses and the pan below, so the
        // scroll view's own pan stays out of it. On iOS a finger drags the list.
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        #if os(tvOS)
        scrollView.isScrollEnabled = false
        #endif
        scrollView.showsVerticalScrollIndicator = false
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.contentInsetAdjustmentBehavior = .never
        scrollView.delegate = self
        scrollView.addSubview(list)
        panel.addSubview(scrollView)

        thumb.backgroundColor = UIColor(white: 1, alpha: 0.3)
        thumb.layer.cornerRadius = 2.5
        thumb.isHidden = true
        panel.addSubview(thumb)

        // Below the labels' compression resistance, so a long list scrolls
        // inside the capped panel instead of squeezing its rows.
        let fitList = scrollView.frameLayoutGuide.heightAnchor.constraint(
            equalTo: scrollView.contentLayoutGuide.heightAnchor)
        fitList.priority = UILayoutPriority(500)

        NSLayoutConstraint.activate([
            panel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            panel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            panel.widthAnchor.constraint(equalToConstant: Self.panelWidth),
            // A phone's canvas is shorter than the 1080 a TV gets.
            panel.heightAnchor.constraint(lessThanOrEqualTo: view.heightAnchor, constant: -80),

            inner.topAnchor.constraint(equalTo: panel.topAnchor, constant: Self.border),
            inner.bottomAnchor.constraint(equalTo: panel.bottomAnchor, constant: -Self.border),
            inner.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: Self.border),
            inner.trailingAnchor.constraint(equalTo: panel.trailingAnchor, constant: -Self.border),

            title.topAnchor.constraint(equalTo: inner.topAnchor, constant: 33),
            title.leadingAnchor.constraint(equalTo: inner.leadingAnchor, constant: 40),
            title.trailingAnchor.constraint(
                lessThanOrEqualTo: actionLabel.leadingAnchor, constant: -20),
            actionLabel.centerYAnchor.constraint(equalTo: title.centerYAnchor),
            actionLabel.trailingAnchor.constraint(equalTo: inner.trailingAnchor, constant: -32),

            rule.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 20),
            rule.leadingAnchor.constraint(equalTo: inner.leadingAnchor),
            rule.trailingAnchor.constraint(equalTo: inner.trailingAnchor),
            rule.heightAnchor.constraint(equalToConstant: 2),

            scrollView.topAnchor.constraint(equalTo: rule.bottomAnchor, constant: 13),
            scrollView.leadingAnchor.constraint(equalTo: inner.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: inner.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: inner.bottomAnchor, constant: -33),

            list.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            list.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            list.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            list.bottomAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -27),
            list.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            fitList,
        ])
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        // The panel's own subviews take their frames after this pass, so they
        // are laid out first to place the thumb against the final list size.
        panel.layoutIfNeeded()
        layoutThumb()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        endHold()
    }

    private func listViews() -> [UIView] {
        var views: [UIView] = []
        for section in sections {
            let rows = ((section["rows"] as? [[String: Any]]) ?? []).compactMap { rowView($0) }
            guard !rows.isEmpty else { continue }
            let header = makeLabel((section["title"] as? String) ?? "", size: 27, bold: true)
            views.append(padded(header, top: 20, bottom: 7))
            views += rows
        }
        return views
    }

    private func rowView(_ row: [String: Any]) -> UIView? {
        if let note = row["note"] as? String {
            guard !note.isEmpty else { return nil }
            return padded(makeLabel(note, size: 20, color: dimText), top: 0, bottom: 7)
        }
        guard let value = row["value"] as? String, !value.isEmpty else { return nil }
        let name = makeLabel((row["label"] as? String) ?? "", size: 22, color: dimText)
        name.setContentHuggingPriority(.required, for: .horizontal)
        name.setContentCompressionResistancePriority(.required, for: .horizontal)
        let valueLabel = makeLabel(
            value, size: 22, bold: (row["bold"] as? Bool) ?? false,
            width: Self.textWidth - ceil(name.intrinsicContentSize.width) - Self.labelGap)
        valueLabel.textAlignment = .right
        let line = UIStackView(arrangedSubviews: [name, valueLabel])
        line.alignment = .top
        line.spacing = Self.labelGap
        return padded(line, top: 5, bottom: 5)
    }

    /// The wrap width is set up front so each row's height is right on the
    /// first layout pass, which the panel height and the thumb depend on.
    private func makeLabel(
        _ text: String, size: CGFloat, bold: Bool = false, color: UIColor = .white,
        width: CGFloat? = nil
    ) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = infoFont(size, bold: bold)
        label.textColor = color
        label.numberOfLines = 0
        label.preferredMaxLayoutWidth = width ?? Self.textWidth
        return label
    }

    private func padded(_ child: UIView, top: CGFloat, bottom: CGFloat) -> UIView {
        let box = UIView()
        child.translatesAutoresizingMaskIntoConstraints = false
        box.addSubview(child)
        NSLayoutConstraint.activate([
            child.topAnchor.constraint(equalTo: box.topAnchor, constant: top),
            child.bottomAnchor.constraint(equalTo: box.bottomAnchor, constant: -bottom),
            child.leadingAnchor.constraint(equalTo: box.leadingAnchor, constant: Self.side),
            child.trailingAnchor.constraint(equalTo: box.trailingAnchor, constant: -Self.side),
        ])
        return box
    }

    private func scroll(by delta: CGFloat) {
        scroll(to: scrollView.contentOffset.y + delta, animated: true)
    }

    private func scroll(to y: CGFloat, animated: Bool) {
        let maxY = max(0, scrollView.contentSize.height - scrollView.bounds.height)
        let target = min(maxY, max(0, y))
        guard target != scrollView.contentOffset.y else { return }
        guard animated else {
            scrollView.contentOffset.y = target
            return
        }
        UIView.animate(
            withDuration: 0.12, delay: 0, options: [.curveEaseOut, .beginFromCurrentState]
        ) {
            self.scrollView.contentOffset.y = target
        }
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        layoutThumb()
    }

    private func layoutThumb() {
        let track = scrollView.frame
        let content = scrollView.contentSize.height
        thumb.isHidden = content <= track.height + 0.5
        guard !thumb.isHidden else { return }
        let length = max(40, track.height * track.height / content)
        let progress = min(1, max(0, scrollView.contentOffset.y / (content - track.height)))
        thumb.frame = CGRect(
            x: track.maxX - 8 - 5, y: track.minY + (track.height - length) * progress,
            width: 5, height: length)
    }

    /// A swipe down moves down the list, the same direction a swipe moves focus.
    @objc private func handlePan(_ recognizer: UIPanGestureRecognizer) {
        switch recognizer.state {
        case .began:
            panStartY = scrollView.contentOffset.y
        case .changed:
            scroll(to: panStartY + recognizer.translation(in: view).y, animated: false)
        default:
            break
        }
    }

    @objc private func closePanel() {
        endHold()
        guard !isBeingDismissed else { return }
        dismiss(animated: true)
    }

    @objc private func pressAction() {
        closePanel()
        action?.run()
    }

    /// One step per press, then the timer repeats while the key is held. When
    /// tvOS repeats the press itself, each one restarts the timer first.
    private func beginHold(_ direction: CGFloat) {
        holdTimer?.invalidate()
        let delta = direction * Self.scrollStep
        scroll(by: delta)
        let timer = Timer(
            fire: Date().addingTimeInterval(0.35), interval: 0.12, repeats: true
        ) { [weak self] _ in
            Task { @MainActor in self?.scroll(by: delta) }
        }
        RunLoop.main.add(timer, forMode: .common)
        holdTimer = timer
    }

    private func endHold() {
        holdTimer?.invalidate()
        holdTimer = nil
    }

    func handleRemoteNavigation(_ command: String) {
        switch command {
        case "moveup": scroll(by: -Self.scrollStep)
        case "movedown": scroll(by: Self.scrollStep)
        case "select": pressAction()
        case "back": closePanel()
        default: break
        }
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        for press in presses {
            switch press.type {
            case .upArrow, .downArrow:
                beginHold(press.type == .downArrow ? 1 : -1)
                return
            case .select:
                pressAction()
                return
            case .menu, .leftArrow, .rightArrow:
                // Menu is consumed so the down press can't reach the system
                // while the recognizer decides on release.
                return
            default:
                break
            }
        }
        super.pressesBegan(presses, with: event)
    }

    override func pressesEnded(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        if presses.contains(where: { $0.type == .upArrow || $0.type == .downArrow }) {
            endHold()
        }
        super.pressesEnded(presses, with: event)
    }

    override func pressesCancelled(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        endHold()
        super.pressesCancelled(presses, with: event)
    }
}

/// A row of cards over the player, used by the cast and chapter panels.
/// It opens on the card at `currentIndex` and marks it with the accent.
private final class CardRowPanelViewController: UIViewController, RemotePlayerNavigable,
    UICollectionViewDataSource, UICollectionViewDelegate
{
    private let panelTitle: String
    private let cards: [(title: String, subtitle: String, imageUrl: String)]
    private let itemSize: CGSize
    private let imageHeight: CGFloat
    private let currentIndex: Int?
    private let accent: UIColor
    private let placeholderSymbol: String
    private let onSelect: (Int) -> Void
    private var collectionView: UICollectionView!
    private var scrolledToCurrent = false

    init(
        title: String,
        cards: [(title: String, subtitle: String, imageUrl: String)],
        itemSize: CGSize,
        imageHeight: CGFloat,
        currentIndex: Int?,
        accent: UIColor,
        placeholderSymbol: String,
        onSelect: @escaping (Int) -> Void
    ) {
        self.panelTitle = title
        self.cards = cards
        self.itemSize = itemSize
        self.imageHeight = imageHeight
        self.currentIndex = currentIndex
        self.accent = accent
        self.placeholderSymbol = placeholderSymbol
        self.onSelect = onSelect
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(white: 0, alpha: 0.6)

        let title = UILabel()
        title.translatesAutoresizingMaskIntoConstraints = false
        title.text = panelTitle
        title.font = .systemFont(ofSize: 40, weight: .bold)
        title.textColor = .white
        view.addSubview(title)

        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = itemSize
        layout.minimumLineSpacing = 36
        layout.sectionInset = UIEdgeInsets(top: 0, left: 90, bottom: 0, right: 90)

        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .clear
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(CardRowCell.self, forCellWithReuseIdentifier: "card")
        view.addSubview(collectionView)

        NSLayoutConstraint.activate([
            title.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 90),
            title.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 80),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 40),
            collectionView.heightAnchor.constraint(equalToConstant: itemSize.height + 60),
        ])
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        guard !scrolledToCurrent, let currentIndex, currentIndex < cards.count else { return }
        scrolledToCurrent = true
        collectionView.layoutIfNeeded()
        collectionView.scrollToItem(
            at: IndexPath(item: currentIndex, section: 0), at: .centeredHorizontally,
            animated: false)
    }

    func indexPathForPreferredFocusedView(in collectionView: UICollectionView) -> IndexPath? {
        cards.isEmpty ? nil : IndexPath(item: currentIndex ?? 0, section: 0)
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int)
        -> Int
    {
        cards.count
    }

    func collectionView(
        _ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        let cell =
            collectionView.dequeueReusableCell(withReuseIdentifier: "card", for: indexPath)
            as! CardRowCell
        let card = cards[indexPath.item]
        cell.configure(
            name: card.title, subtitle: card.subtitle, imageUrl: card.imageUrl,
            imageHeight: imageHeight, placeholderSymbol: placeholderSymbol,
            isCurrent: indexPath.item == currentIndex, accent: accent)
        return cell
    }

    func collectionView(
        _ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath
    ) {
        onSelect(indexPath.item)
    }

    func handleRemoteNavigation(_ command: String) {
        if command == "back" { dismiss(animated: true); return }
        guard !cards.isEmpty else { return }
        let system = UIFocusSystem.focusSystem(for: view)
        let cell = system?.focusedItem as? UICollectionViewCell
        let focused = cell.flatMap { collectionView.indexPath(for: $0) }
        if command == "select", let focused {
            collectionView(collectionView, didSelectItemAt: focused)
            return
        }
        let delta = command == "moveleft" ? -1 : command == "moveright" ? 1 : 0
        let index =
            focused.map { min(cards.count - 1, max(0, $0.item + delta)) } ?? (currentIndex ?? 0)
        let target = IndexPath(item: index, section: 0)
        collectionView.scrollToItem(at: target, at: .centeredHorizontally, animated: false)
        collectionView.layoutIfNeeded()
        if let targetCell = collectionView.cellForItem(at: target) {
            system?.requestFocusUpdate(to: targetCell)
            system?.updateFocusIfNeeded()
        }
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        for press in presses where press.type == .menu {
            dismiss(animated: true)
            return
        }
        super.pressesBegan(presses, with: event)
    }
}

private final class CardRowCell: UICollectionViewCell {
    private let imageView = UIImageView()
    private let nameLabel = UILabel()
    private let roleLabel = UILabel()
    private var imageUrl = ""
    private var imageHeight: NSLayoutConstraint!
    private var placeholder: UIImage?
    private var isCurrent = false
    private var accent = UIColor.white

    override init(frame: CGRect) {
        super.init(frame: frame)

        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        imageView.backgroundColor = UIColor(white: 0.2, alpha: 1)
        imageView.tintColor = UIColor(white: 1, alpha: 0.5)
        contentView.addSubview(imageView)

        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.font = .systemFont(ofSize: 24, weight: .semibold)
        nameLabel.textColor = .white
        nameLabel.numberOfLines = 1
        #if os(tvOS)
        nameLabel.enablesMarqueeWhenAncestorFocused = true
        #endif
        contentView.addSubview(nameLabel)

        roleLabel.translatesAutoresizingMaskIntoConstraints = false
        roleLabel.font = .systemFont(ofSize: 20, weight: .regular)
        roleLabel.textColor = UIColor(white: 1, alpha: 0.6)
        roleLabel.numberOfLines = 1
        contentView.addSubview(roleLabel)

        imageHeight = imageView.heightAnchor.constraint(equalToConstant: 280)
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageHeight,

            nameLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 12),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),

            roleLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            roleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            roleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(
        name: String, subtitle: String, imageUrl: String, imageHeight: CGFloat,
        placeholderSymbol: String, isCurrent: Bool, accent: UIColor
    ) {
        nameLabel.text = name
        roleLabel.text = subtitle
        roleLabel.isHidden = subtitle.isEmpty
        self.imageHeight.constant = imageHeight
        self.isCurrent = isCurrent
        self.accent = accent
        placeholder = UIImage(
            systemName: placeholderSymbol,
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 56))
        updateBorder()
        self.imageUrl = imageUrl
        show(nil)
        guard !imageUrl.isEmpty, let url = URL(string: imageUrl) else { return }
        let expected = imageUrl
        MoonfinURLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            let image = data.flatMap { UIImage(data: $0) }
            DispatchQueue.main.async {
                guard let self, self.imageUrl == expected else { return }
                self.show(image)
            }
        }.resume()
    }

    private func show(_ image: UIImage?) {
        imageView.image = image ?? placeholder
        imageView.contentMode = image == nil ? .center : .scaleAspectFill
    }

    private func updateBorder() {
        imageView.layer.borderWidth = isFocused || isCurrent ? 4 : 0
        imageView.layer.borderColor = (isFocused ? UIColor.white : accent).cgColor
    }

    override func didUpdateFocus(
        in context: UIFocusUpdateContext, with coordinator: UIFocusAnimationCoordinator
    ) {
        coordinator.addCoordinatedAnimations {
            let focused = self.isFocused
            self.imageView.transform =
                focused ? CGAffineTransform(scaleX: 1.1, y: 1.1) : .identity
            self.updateBorder()
        }
    }
}

final class PaddedLabel: UILabel {
    var insets = UIEdgeInsets(top: 4, left: 12, bottom: 4, right: 12)

    override func drawText(in rect: CGRect) {
        super.drawText(in: rect.inset(by: insets))
    }

    override var intrinsicContentSize: CGSize {
        let size = super.intrinsicContentSize
        return CGSize(
            width: size.width + insets.left + insets.right,
            height: size.height + insets.top + insets.bottom)
    }
}

// Mirrors the Flutter StillWatchingDialog at the same 2x scale the other
// prompt surfaces use: a glass card with an eye badge, title, body copy, a
// full width accent Continue over a quiet Stop. Focus is the two stacked
// buttons with the soft overlay Material renders, no border ring.
private final class StillWatchingViewController: UIViewController, RemotePlayerNavigable {
    private let strings: PromptStrings
    private let accent: UIColor
    private let surface: UIColor
    private let onContinue: () -> Void
    private let onExit: () -> Void

    private let continueOverlay = UIView()
    private let stopOverlay = UIView()
    private var focusOnContinue = true
    private var answered = false

    init(
        strings: PromptStrings,
        accent: UIColor,
        surface: UIColor,
        onContinue: @escaping () -> Void,
        onExit: @escaping () -> Void
    ) {
        self.strings = strings
        self.accent = accent
        self.surface = surface
        self.onContinue = onContinue
        self.onExit = onExit
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(white: 0, alpha: 0.54)

        // The system dismisses presented controllers on menu through its own
        // window level recognizer, which would skip the exit callback and
        // leave the Dart side waiting. Owning a menu recognizer wins the
        // arbitration, the same as the player does.
        let menuTap = UITapGestureRecognizer(target: self, action: #selector(handleMenuTap))
        menuTap.allowedPressTypes = [NSNumber(value: UIPress.PressType.menu.rawValue)]
        #if os(iOS)
        // A tap recognizer takes every finger too, so a tap on Continue could
        // land here and answer Stop. Only the Menu press should reach this one.
        menuTap.allowedTouchTypes = []
        #endif
        view.addGestureRecognizer(menuTap)

        let card = UIView()
        card.translatesAutoresizingMaskIntoConstraints = false
        card.layer.cornerRadius = 48
        card.clipsToBounds = true
        view.addSubview(card)

        let glass = UIVisualEffectView(effect: UIBlurEffect(style: .dark))
        glass.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(glass)

        let tint = UIView()
        tint.translatesAutoresizingMaskIntoConstraints = false
        tint.backgroundColor = surface.withAlphaComponent(0.22)
        card.addSubview(tint)

        let badge = UIView()
        badge.translatesAutoresizingMaskIntoConstraints = false
        badge.backgroundColor = accent.withAlphaComponent(0.16)
        badge.layer.cornerRadius = 54
        badge.layer.borderWidth = 1
        badge.layer.borderColor = accent.withAlphaComponent(0.4).cgColor
        card.addSubview(badge)

        let eye = UIImageView(
            image: UIImage(
                systemName: "eye",
                withConfiguration: UIImage.SymbolConfiguration(pointSize: 44, weight: .regular)))
        eye.translatesAutoresizingMaskIntoConstraints = false
        eye.tintColor = accent
        badge.addSubview(eye)

        let title = UILabel()
        title.translatesAutoresizingMaskIntoConstraints = false
        title.text = strings.stillWatchingTitle
        title.font = .systemFont(ofSize: 38, weight: .semibold)
        title.textColor = .white
        title.textAlignment = .center
        card.addSubview(title)

        let body = UILabel()
        body.translatesAutoresizingMaskIntoConstraints = false
        body.text = strings.stillWatchingBody
        body.font = .systemFont(ofSize: 28, weight: .regular)
        body.textColor = UIColor(white: 1, alpha: 0.62)
        body.textAlignment = .center
        body.numberOfLines = 0
        card.addSubview(body)

        let continueButton = UIView()
        continueButton.translatesAutoresizingMaskIntoConstraints = false
        continueButton.backgroundColor = accent
        continueButton.layer.cornerRadius = 28
        continueButton.clipsToBounds = true
        card.addSubview(continueButton)

        continueOverlay.translatesAutoresizingMaskIntoConstraints = false
        continueOverlay.backgroundColor = UIColor(white: 1, alpha: 0.12)
        continueButton.addSubview(continueOverlay)

        let continueLabel = UILabel()
        continueLabel.translatesAutoresizingMaskIntoConstraints = false
        continueLabel.text = strings.stillWatchingContinue
        continueLabel.font = .systemFont(ofSize: 30, weight: .semibold)
        continueLabel.textColor = .white
        continueLabel.textAlignment = .center
        continueButton.addSubview(continueLabel)

        let stopButton = UIView()
        stopButton.translatesAutoresizingMaskIntoConstraints = false
        stopButton.layer.cornerRadius = 28
        stopButton.clipsToBounds = true
        card.addSubview(stopButton)

        stopOverlay.translatesAutoresizingMaskIntoConstraints = false
        stopOverlay.backgroundColor = UIColor(white: 1, alpha: 0.12)
        stopButton.addSubview(stopOverlay)

        let stopLabel = UILabel()
        stopLabel.translatesAutoresizingMaskIntoConstraints = false
        stopLabel.text = strings.stillWatchingStop
        stopLabel.font = .systemFont(ofSize: 28, weight: .medium)
        stopLabel.textColor = UIColor(white: 1, alpha: 0.6)
        stopLabel.textAlignment = .center
        stopButton.addSubview(stopLabel)

        #if os(iOS)
        continueButton.addGestureRecognizer(
            UITapGestureRecognizer(target: self, action: #selector(handleContinueTap)))
        stopButton.addGestureRecognizer(
            UITapGestureRecognizer(target: self, action: #selector(handleStopTap)))
        #endif

        NSLayoutConstraint.activate([
            card.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            card.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            card.widthAnchor.constraint(equalToConstant: 720),

            glass.topAnchor.constraint(equalTo: card.topAnchor),
            glass.bottomAnchor.constraint(equalTo: card.bottomAnchor),
            glass.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            glass.trailingAnchor.constraint(equalTo: card.trailingAnchor),
            tint.topAnchor.constraint(equalTo: card.topAnchor),
            tint.bottomAnchor.constraint(equalTo: card.bottomAnchor),
            tint.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            tint.trailingAnchor.constraint(equalTo: card.trailingAnchor),

            badge.topAnchor.constraint(equalTo: card.topAnchor, constant: 52),
            badge.centerXAnchor.constraint(equalTo: card.centerXAnchor),
            badge.widthAnchor.constraint(equalToConstant: 108),
            badge.heightAnchor.constraint(equalToConstant: 108),
            eye.centerXAnchor.constraint(equalTo: badge.centerXAnchor),
            eye.centerYAnchor.constraint(equalTo: badge.centerYAnchor),

            title.topAnchor.constraint(equalTo: badge.bottomAnchor, constant: 32),
            title.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 48),
            title.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -48),

            body.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 16),
            body.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 48),
            body.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -48),

            continueButton.topAnchor.constraint(equalTo: body.bottomAnchor, constant: 48),
            continueButton.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 48),
            continueButton.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -48),
            continueOverlay.topAnchor.constraint(equalTo: continueButton.topAnchor),
            continueOverlay.bottomAnchor.constraint(equalTo: continueButton.bottomAnchor),
            continueOverlay.leadingAnchor.constraint(equalTo: continueButton.leadingAnchor),
            continueOverlay.trailingAnchor.constraint(equalTo: continueButton.trailingAnchor),
            continueLabel.topAnchor.constraint(equalTo: continueButton.topAnchor, constant: 26),
            continueLabel.bottomAnchor.constraint(equalTo: continueButton.bottomAnchor, constant: -26),
            continueLabel.leadingAnchor.constraint(equalTo: continueButton.leadingAnchor),
            continueLabel.trailingAnchor.constraint(equalTo: continueButton.trailingAnchor),

            stopButton.topAnchor.constraint(equalTo: continueButton.bottomAnchor, constant: 20),
            stopButton.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 48),
            stopButton.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -48),
            stopButton.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -48),
            stopOverlay.topAnchor.constraint(equalTo: stopButton.topAnchor),
            stopOverlay.bottomAnchor.constraint(equalTo: stopButton.bottomAnchor),
            stopOverlay.leadingAnchor.constraint(equalTo: stopButton.leadingAnchor),
            stopOverlay.trailingAnchor.constraint(equalTo: stopButton.trailingAnchor),
            stopLabel.topAnchor.constraint(equalTo: stopButton.topAnchor, constant: 22),
            stopLabel.bottomAnchor.constraint(equalTo: stopButton.bottomAnchor, constant: -22),
            stopLabel.leadingAnchor.constraint(equalTo: stopButton.leadingAnchor),
            stopLabel.trailingAnchor.constraint(equalTo: stopButton.trailingAnchor),
        ])

        updateFocusHighlight()
    }

    private func updateFocusHighlight() {
        continueOverlay.isHidden = !focusOnContinue
        stopOverlay.isHidden = focusOnContinue
    }

    private func resolve(continueWatching: Bool) {
        guard !answered else { return }
        answered = true
        dismiss(animated: true) {
            continueWatching ? self.onContinue() : self.onExit()
        }
    }

    @objc private func handleMenuTap() {
        resolve(continueWatching: false)
    }

    @objc private func handleContinueTap() {
        resolve(continueWatching: true)
    }

    @objc private func handleStopTap() {
        resolve(continueWatching: false)
    }

    // If the panel leaves the screen without an answer, resolve as continue
    // so playback resumes instead of the prompt hanging the session.
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        if !answered {
            answered = true
            onContinue()
        }
    }

    func handleRemoteNavigation(_ command: String) {
        switch command {
        case "moveup": focusOnContinue = true; updateFocusHighlight()
        case "movedown": focusOnContinue = false; updateFocusHighlight()
        case "select": resolve(continueWatching: focusOnContinue)
        case "back": resolve(continueWatching: false)
        default: break
        }
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        for press in presses {
            switch press.type {
            case .upArrow:
                focusOnContinue = true
                updateFocusHighlight()
                return
            case .downArrow:
                focusOnContinue = false
                updateFocusHighlight()
                return
            case .select:
                resolve(continueWatching: focusOnContinue)
                return
            case .menu:
                return
            default:
                break
            }
        }
        super.pressesBegan(presses, with: event)
    }
}

private final class SyncPlayPanelViewController: UIViewController, RemotePlayerNavigable {
    private let groupName: String
    private let participants: [String]
    private var ignoreWait: Bool
    private let strings: PromptStrings
    private let onIgnoreWait: (Bool) -> Void
    private let onLeave: () -> Void
    private let ignoreWaitButton = UIButton(type: .system)
    private let leaveButton = UIButton(type: .system)

    init(
        groupName: String, participants: [String], ignoreWait: Bool, strings: PromptStrings,
        onIgnoreWait: @escaping (Bool) -> Void, onLeave: @escaping () -> Void
    ) {
        self.groupName = groupName
        self.participants = participants
        self.ignoreWait = ignoreWait
        self.strings = strings
        self.onIgnoreWait = onIgnoreWait
        self.onLeave = onLeave
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(white: 0, alpha: 0.6)

        let panel = UIView()
        panel.translatesAutoresizingMaskIntoConstraints = false
        panel.backgroundColor = UIColor(white: 0.1, alpha: 0.97)
        panel.layer.cornerRadius = 22
        view.addSubview(panel)

        let title = UILabel()
        title.translatesAutoresizingMaskIntoConstraints = false
        title.text = groupName
        title.font = .systemFont(ofSize: 38, weight: .bold)
        title.textColor = .white
        panel.addSubview(title)

        let countLabel = UILabel()
        countLabel.translatesAutoresizingMaskIntoConstraints = false
        countLabel.text = participants.count == 1
            ? "1 participant" : "\(participants.count) participants"
        countLabel.font = .systemFont(ofSize: 24, weight: .regular)
        countLabel.textColor = UIColor(white: 1, alpha: 0.6)
        panel.addSubview(countLabel)

        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.alignment = .leading
        stack.spacing = 8
        for participant in participants {
            let label = UILabel()
            label.text = participant
            label.font = .systemFont(ofSize: 24, weight: .medium)
            label.textColor = .white
            stack.addArrangedSubview(label)
        }
        panel.addSubview(stack)

        ignoreWaitButton.translatesAutoresizingMaskIntoConstraints = false
        ignoreWaitButton.titleLabel?.font = .systemFont(ofSize: 28, weight: .semibold)
        updateIgnoreWaitTitle()
        ignoreWaitButton.addAction(
            UIAction { [weak self] _ in
                guard let self else { return }
                self.ignoreWait.toggle()
                self.updateIgnoreWaitTitle()
                self.onIgnoreWait(self.ignoreWait)
            }, for: .primaryActionTriggered)
        panel.addSubview(ignoreWaitButton)

        leaveButton.translatesAutoresizingMaskIntoConstraints = false
        leaveButton.setTitle(strings.label("leaveGroup"), for: .normal)
        leaveButton.setTitleColor(
            UIColor(red: 0.95, green: 0.3, blue: 0.3, alpha: 1), for: .normal)
        leaveButton.titleLabel?.font = .systemFont(ofSize: 28, weight: .semibold)
        leaveButton.addAction(
            UIAction { [weak self] _ in
                self?.dismiss(animated: true) { self?.onLeave() }
            }, for: .primaryActionTriggered)
        panel.addSubview(leaveButton)

        NSLayoutConstraint.activate([
            panel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            panel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            panel.widthAnchor.constraint(equalToConstant: 820),

            title.topAnchor.constraint(equalTo: panel.topAnchor, constant: 48),
            title.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: 56),

            countLabel.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 6),
            countLabel.leadingAnchor.constraint(equalTo: title.leadingAnchor),

            stack.topAnchor.constraint(equalTo: countLabel.bottomAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: title.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: panel.trailingAnchor, constant: -56),

            ignoreWaitButton.topAnchor.constraint(
                equalTo: stack.bottomAnchor, constant: 32),
            ignoreWaitButton.leadingAnchor.constraint(equalTo: title.leadingAnchor),

            leaveButton.topAnchor.constraint(
                equalTo: ignoreWaitButton.bottomAnchor, constant: 16),
            leaveButton.leadingAnchor.constraint(equalTo: title.leadingAnchor),
            leaveButton.bottomAnchor.constraint(equalTo: panel.bottomAnchor, constant: -48),
        ])
    }

    private func updateIgnoreWaitTitle() {
        ignoreWaitButton.setTitle(
            ticked(strings.label("ignoreWait"), ignoreWait), for: .normal)
    }

    func handleRemoteNavigation(_ command: String) {
        if command == "back" { dismiss(animated: true); return }
        let system = UIFocusSystem.focusSystem(for: view)
        if command == "select", let button = system?.focusedItem as? UIButton {
            button.sendActions(for: .primaryActionTriggered)
            return
        }
        guard command == "moveup" || command == "movedown" else { return }
        let target = command == "movedown" ? leaveButton : ignoreWaitButton
        system?.requestFocusUpdate(to: target)
        system?.updateFocusIfNeeded()
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        for press in presses where press.type == .menu {
            dismiss(animated: true)
            return
        }
        super.pressesBegan(presses, with: event)
    }
}

private final class SubtitleDelayPanelViewController: UIViewController, RemotePlayerNavigable {
    let secondary: Bool
    var onClosed: (() -> Void)?
    private let label: String
    private let resetTitle: String
    private var delay: TimeInterval
    private let accent: UIColor
    private let showsTimeline: Bool
    private let position: () -> TimeInterval
    private let applyDelay: (TimeInterval) -> TimeInterval
    private let valueLabel = UILabel()
    private let timeline = SubtitleTimelineView()
    private var buttons: [UIButton] = []
    private var resetButton: UIButton?
    private var displayLink: CADisplayLink?

    init(
        secondary: Bool, label: String, resetTitle: String, delay: TimeInterval,
        accent: UIColor, showsTimeline: Bool, position: @escaping () -> TimeInterval,
        applyDelay: @escaping (TimeInterval) -> TimeInterval
    ) {
        self.secondary = secondary
        self.label = label
        self.resetTitle = resetTitle
        self.delay = delay
        self.accent = accent
        self.showsTimeline = showsTimeline
        self.position = position
        self.applyDelay = applyDelay
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        // Nothing dims the picture, so each step's effect shows while it's made.
        view.backgroundColor = .clear

        let panel = UIView()
        panel.translatesAutoresizingMaskIntoConstraints = false
        panel.backgroundColor = UIColor(white: 0.1, alpha: 0.92)
        panel.layer.cornerRadius = 22
        view.addSubview(panel)

        let title = UILabel()
        title.text = label
        title.font = .systemFont(ofSize: 26, weight: .semibold)
        title.textColor = UIColor(white: 1, alpha: 0.7)
        valueLabel.font = .monospacedDigitSystemFont(ofSize: 26, weight: .bold)
        valueLabel.textColor = accent
        valueLabel.setContentHuggingPriority(.required, for: .horizontal)
        let header = UIStackView(arrangedSubviews: [title, valueLabel])

        let steps = UIStackView()
        steps.distribution = .fillEqually
        steps.spacing = 16
        for step in [-0.5, -0.1, 0, 0.1, 0.5] {
            var config = UIButton.Configuration.plain()
            config.title = step == 0 ? resetTitle : String(format: "%+.1f s", step)
            config.cornerStyle = .capsule
            config.contentInsets = NSDirectionalEdgeInsets(top: 16, leading: 12, bottom: 16, trailing: 12)
            config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer {
                var attributes = $0
                attributes.font = .systemFont(ofSize: 28, weight: .semibold)
                return attributes
            }
            let button = UIButton(configuration: config)
            // A filled pill reads as a button on a touch screen, and the remote's
            // focus turns it white the way the player's own controls do.
            button.configurationUpdateHandler = { button in
                let lit = button.isFocused
                button.configuration?.baseForegroundColor = lit ? .black : .white
                button.configuration?.background.backgroundColor = UIColor(
                    white: 1, alpha: lit ? 1 : button.isHighlighted ? 0.28 : 0.14)
            }
            button.addAction(
                UIAction { [weak self] _ in
                    guard let self else { return }
                    self.setDelay(step == 0 ? 0 : self.delay + step)
                }, for: .primaryActionTriggered)
            if step == 0 { resetButton = button }
            buttons.append(button)
            steps.addArrangedSubview(button)
        }

        timeline.accent = accent
        timeline.isHidden = !showsTimeline
        timeline.heightAnchor.constraint(equalToConstant: 100).isActive = true

        let stack = UIStackView(arrangedSubviews: [header, steps, timeline])
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 20
        panel.addSubview(stack)

        NSLayoutConstraint.activate([
            panel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            panel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            panel.widthAnchor.constraint(equalToConstant: 1080),
            stack.topAnchor.constraint(equalTo: panel.topAnchor, constant: 28),
            stack.bottomAnchor.constraint(equalTo: panel.bottomAnchor, constant: -28),
            stack.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: 40),
            stack.trailingAnchor.constraint(equalTo: panel.trailingAnchor, constant: -40),
        ])
        setDelay(delay, apply: false)
    }

    override var preferredFocusEnvironments: [UIFocusEnvironment] {
        resetButton.map { [$0] } ?? super.preferredFocusEnvironments
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard showsTimeline, displayLink == nil else { return }
        let link = CADisplayLink(target: self, selector: #selector(tick))
        link.preferredFramesPerSecond = 30
        link.add(to: .main, forMode: .common)
        displayLink = link
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        displayLink?.invalidate()
        displayLink = nil
        onClosed?()
        onClosed = nil
    }

    /// An empty list means the track has no lines to show, such as an image one.
    func setCues(_ cues: [SubtitleTimelineView.Cue]) {
        timeline.cues = cues
        timeline.isHidden = !showsTimeline || cues.isEmpty
        tick()
    }

    private func setDelay(_ seconds: TimeInterval, apply: Bool = true) {
        delay = apply ? applyDelay(seconds) : seconds
        valueLabel.text = String(format: "%+.1f s", delay)
        timeline.delay = delay
        timeline.setNeedsDisplay()
    }

    @objc private func tick() {
        timeline.position = position()
        timeline.setNeedsDisplay()
    }

    func handleRemoteNavigation(_ command: String) {
        let system = UIFocusSystem.focusSystem(for: view)
        let focused = buttons.firstIndex { $0 === system?.focusedItem }
        switch command {
        case "back":
            dismiss(animated: true)
        case "select":
            if let focused { buttons[focused].sendActions(for: .primaryActionTriggered) }
        case "moveleft", "moveright":
            let step = command == "moveright" ? 1 : -1
            let next = min(max((focused ?? buttons.count / 2) + step, 0), buttons.count - 1)
            system?.requestFocusUpdate(to: buttons[next])
            system?.updateFocusIfNeeded()
        default:
            break
        }
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        for press in presses where press.type == .menu {
            dismiss(animated: true)
            return
        }
        super.pressesBegan(presses, with: event)
    }
}

/// The lines around the playhead on a ten second window. The delay moves the
/// lines rather than the playhead, so they slide under a fixed mark the same
/// way the subtitles shift against the picture.
private final class SubtitleTimelineView: UIView {
    struct Cue {
        let start: TimeInterval
        let end: TimeInterval
        let text: String
    }

    private static let window: TimeInterval = 10
    private static let rulerHeight: CGFloat = 26

    var cues: [Cue] = []
    var position: TimeInterval = 0
    var delay: TimeInterval = 0
    var accent: UIColor = .white

    override init(frame: CGRect) {
        super.init(frame: frame)
        isOpaque = false
        contentMode = .redraw
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func draw(_ rect: CGRect) {
        let start = max(0, position - Self.window / 2)
        let end = start + Self.window
        let width = bounds.width
        func x(_ time: TimeInterval) -> CGFloat { CGFloat((time - start) / Self.window) * width }

        let rulerStyle: [NSAttributedString.Key: Any] = [
            .font: UIFont.monospacedDigitSystemFont(ofSize: 18, weight: .regular),
            .foregroundColor: UIColor(white: 1, alpha: 0.54),
        ]
        var second = start.rounded(.up)
        while second <= end {
            let whole = Int(second)
            let text = String(format: "%d:%02d", whole / 60, whole % 60) as NSString
            let size = text.size(withAttributes: rulerStyle)
            let left = x(second) - size.width / 2
            // A time at the very edge would be cut in half, so it's left out.
            if left >= 0, left + size.width <= width {
                text.draw(at: CGPoint(x: left, y: 0), withAttributes: rulerStyle)
            }
            second += 1
        }

        let track = CGRect(
            x: 0, y: Self.rulerHeight + 6, width: width,
            height: bounds.height - Self.rulerHeight - 6)
        let trackPath = UIBezierPath(roundedRect: track, cornerRadius: 12)
        UIColor(white: 0, alpha: 0.35).setFill()
        trackPath.fill()
        UIColor(white: 1, alpha: 0.12).setStroke()
        trackPath.stroke()

        UIGraphicsGetCurrentContext()?.saveGState()
        trackPath.addClip()
        let font = UIFont.systemFont(ofSize: 20)
        let paragraph = NSMutableParagraphStyle()
        paragraph.lineBreakMode = .byTruncatingTail
        for cue in cues {
            let from = cue.start + delay
            let to = cue.end + delay
            if from >= end { break }
            if to <= start { continue }
            let active = position >= from && position <= to
            let left = max(0, x(from))
            // A line too short to see still gets a sliver, so it doesn't vanish.
            let bar = CGRect(
                x: left, y: track.minY + 10,
                width: max(min(width, x(to)) - left, 4), height: track.height - 20)
            (active ? accent.withAlphaComponent(0.85) : UIColor(white: 1, alpha: 0.16)).setFill()
            UIBezierPath(roundedRect: bar, cornerRadius: 6).fill()
            let textRect = bar.insetBy(dx: 10, dy: (bar.height - font.lineHeight) / 2)
            guard textRect.width > 0 else { continue }
            (cue.text as NSString).draw(
                in: textRect,
                withAttributes: [
                    .font: font,
                    .foregroundColor: active ? UIColor.white : UIColor(white: 1, alpha: 0.7),
                    .paragraphStyle: paragraph,
                ])
        }
        UIColor.white.setFill()
        UIRectFill(CGRect(x: x(position) - 1.5, y: track.minY, width: 3, height: track.height))
        UIGraphicsGetCurrentContext()?.restoreGState()
    }
}

/// An overlay on the native player that handles session remote commands itself.
@MainActor
protocol RemotePlayerNavigable: AnyObject {
    func handleRemoteNavigation(_ command: String)
}

/// UIKit has no public way to trigger a UIAlertAction from code, so when a
/// session remote command reaches an alert, this table replaces it with the
/// same actions. Alerts driven by the Siri Remote stay native.
private final class RemotePlayerMenu: UITableViewController, RemotePlayerNavigable {
    struct Entry {
        let action: UIAlertAction
        let invoke: (UIAlertAction) -> Void
    }
    private let entries: [Entry]
    private let message: String?
    private var selectedIndex = 0
    private var answered = false

    init(title: String?, message: String?, entries: [Entry]) {
        self.entries = entries.filter { $0.action.isEnabled }
        self.message = message
        super.init(style: .grouped)
        self.title = title
        modalPresentationStyle = .overFullScreen
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.backgroundColor = UIColor(white: 0.08, alpha: 0.98)
        tableView.contentInset = UIEdgeInsets(top: 60, left: 240, bottom: 60, right: 240)
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "action")
        tableView.remembersLastFocusedIndexPath = true
    }

    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        [title, message].compactMap { $0 }.joined(separator: "\n")
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { entries.count }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "action", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = entries[indexPath.row].action.title
        cell.contentConfiguration = content
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) { activate(indexPath.row) }

    override func tableView(_ tableView: UITableView, didUpdateFocusIn context: UITableViewFocusUpdateContext, with coordinator: UIFocusAnimationCoordinator) {
        if let next = context.nextFocusedIndexPath { selectedIndex = next.row }
    }

    override func indexPathForPreferredFocusedView(in tableView: UITableView) -> IndexPath? {
        entries.isEmpty ? nil : IndexPath(row: selectedIndex, section: 0)
    }

    private func activate(_ index: Int) {
        guard !answered, !isBeingDismissed, entries.indices.contains(index) else { return }
        answered = true
        let entry = entries[index]
        dismiss(animated: true) { entry.invoke(entry.action) }
    }

    func handleRemoteNavigation(_ command: String) {
        guard !answered, !isBeingDismissed else { return }
        if command == "back" {
            if let cancel = entries.firstIndex(where: { $0.action.style == .cancel }) {
                activate(cancel)
            } else {
                answered = true
                dismiss(animated: true)
            }
            return
        }
        guard !entries.isEmpty else { return }
        if command == "select" { activate(selectedIndex); return }
        switch command {
        case "moveup", "moveleft": selectedIndex = max(0, selectedIndex - 1)
        case "movedown", "moveright": selectedIndex = min(entries.count - 1, selectedIndex + 1)
        default: return
        }
        let path = IndexPath(row: selectedIndex, section: 0)
        tableView.scrollToRow(at: path, at: .middle, animated: false)
        tableView.layoutIfNeeded()
        if let cell = tableView.cellForRow(at: path) {
            let system = UIFocusSystem.focusSystem(for: view)
            system?.requestFocusUpdate(to: cell)
            system?.updateFocusIfNeeded()
        }
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        if presses.contains(where: { $0.type == .menu }) {
            handleRemoteNavigation("back")
            return
        }
        super.pressesBegan(presses, with: event)
    }
}

/// The player's menus, a glass card over the button that asked for one. The
/// Siri Remote moves through it with the focus engine, a touch screen taps it,
/// and the session remote and a keyboard go through handleRemoteNavigation.
private final class GlassMenuViewController: UIViewController, RemotePlayerNavigable,
    UITableViewDataSource, UITableViewDelegate
{
    struct Entry {
        var title: String
        var value: String? = nil
        var symbol: String? = nil
        var checked = false
        var isCancel = false
        let run: () -> Void
    }

    #if os(tvOS)
    static let rowHeight: CGFloat = 72
    static let width: CGFloat = 820
    static let fontSize: CGFloat = 29
    static let padding: CGFloat = 16
    static let gap: CGFloat = 28
    static let radius: CGFloat = 40
    #else
    static let rowHeight: CGFloat = 44
    static let width: CGFloat = 340
    static let fontSize: CGFloat = 16
    static let padding: CGFloat = 6
    static let gap: CGFloat = 10
    static let radius: CGFloat = 22
    #endif
    static var textInset: CGFloat { rowHeight * 0.3 }

    /// Runs once the card is gone, whichever way it went.
    var onClosed: (() -> Void)?
    private let rows: [Entry]
    private let cancel: Entry?
    private let anchor: CGRect?
    private let hasLeading: Bool
    private let backdrop = UIView()
    // Tinted dark so the rows stay readable over a bright picture.
    private let card = NativeApplePlayerViewController.makeGlass(
        radius: GlassMenuViewController.radius, tint: UIColor(white: 0, alpha: 0.45))
    private let header = UIStackView()
    private let tableView = UITableView(frame: .zero, style: .plain)
    private var selectedIndex: Int
    private var chosen: Entry?
    private var closing = false
    private var scrolledToSelection = false
    #if os(iOS)
    private var keyboardDriven = false
    #endif

    /// The anchor is in window coordinates, so it holds on a phone too, where
    /// the player is a scaled TV canvas.
    init(title: String?, message: String?, entries: [Entry], anchor: CGRect?) {
        rows = entries.filter { !$0.isCancel }
        cancel = entries.first { $0.isCancel }
        self.anchor = anchor
        hasLeading = rows.contains { $0.checked || $0.symbol != nil }
        selectedIndex = rows.firstIndex { $0.checked } ?? 0
        super.init(nibName: nil, bundle: nil)
        for (text, alpha, weight) in [
            (title, CGFloat(0.6), UIFont.Weight.semibold), (message, CGFloat(0.5), UIFont.Weight.regular),
        ] {
            guard let text, !text.isEmpty else { continue }
            let label = UILabel()
            label.text = text
            label.font = .systemFont(ofSize: Self.fontSize * 0.82, weight: weight)
            label.textColor = UIColor(white: 1, alpha: alpha)
            label.numberOfLines = 2
            header.addArrangedSubview(label)
        }
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .clear
        backdrop.backgroundColor = UIColor(white: 0, alpha: 0.15)
        backdrop.frame = view.bounds
        backdrop.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(backdrop)
        #if os(iOS)
        backdrop.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(close)))
        #else
        // The system would take Menu and dismiss without the cancel action.
        let menuTap = UITapGestureRecognizer(target: self, action: #selector(close))
        menuTap.allowedPressTypes = [NSNumber(value: UIPress.PressType.menu.rawValue)]
        view.addGestureRecognizer(menuTap)
        #endif
        card.translatesAutoresizingMaskIntoConstraints = true
        view.addSubview(card)

        header.translatesAutoresizingMaskIntoConstraints = false
        header.axis = .vertical
        header.spacing = 4
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .clear
        #if os(iOS)
        tableView.separatorStyle = .none
        #endif
        tableView.rowHeight = Self.rowHeight
        tableView.contentInsetAdjustmentBehavior = .never
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(GlassMenuCell.self, forCellReuseIdentifier: "row")
        let content = card.contentView
        content.addSubview(header)
        content.addSubview(tableView)
        let hasHeader = !header.arrangedSubviews.isEmpty
        NSLayoutConstraint.activate([
            header.topAnchor.constraint(equalTo: content.topAnchor, constant: hasHeader ? Self.padding + 8 : 0),
            header.leadingAnchor.constraint(
                equalTo: content.leadingAnchor, constant: Self.padding + Self.textInset),
            header.trailingAnchor.constraint(
                equalTo: content.trailingAnchor, constant: -(Self.padding + Self.textInset)),
            tableView.topAnchor.constraint(equalTo: header.bottomAnchor, constant: hasHeader ? 8 : Self.padding),
            tableView.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: Self.padding),
            tableView.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -Self.padding),
            tableView.bottomAnchor.constraint(equalTo: content.bottomAnchor, constant: -Self.padding),
        ])
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let bounds = view.bounds
        let width = min(Self.width, bounds.width - Self.gap * 2)
        var headerHeight = Self.padding
        if !header.arrangedSubviews.isEmpty {
            let fit = header.systemLayoutSizeFitting(
                CGSize(width: width - (Self.padding + Self.textInset) * 2, height: 0),
                withHorizontalFittingPriority: .required, verticalFittingPriority: .fittingSizeLevel)
            headerHeight = Self.padding + 8 + fit.height + 8
        }
        // The table's own measure, since tvOS spaces its rows past their height.
        let rowsHeight = rows.isEmpty ? 0 : tableView.rect(forSection: 0).height
        let wanted = headerHeight + rowsHeight + Self.padding
        let anchorRect = anchor.map { view.convert($0, from: nil) }
        let topLimit = view.safeAreaInsets.top + Self.gap
        let bottomLimit = anchorRect.map { $0.minY - Self.gap } ?? bounds.maxY - Self.gap
        let height = min(wanted, max(Self.rowHeight * 2, bottomLimit - topLimit))
        var x = (bounds.width - width) / 2
        var y = (bounds.height - height) / 2
        if let rect = anchorRect {
            // Under the right half it lines up with the button's right edge.
            x = rect.midX > bounds.midX ? rect.maxX - width : rect.minX
            y = max(topLimit, bottomLimit - height)
        }
        x = min(max(x, Self.gap), bounds.width - Self.gap - width)
        card.frame = CGRect(x: x, y: y, width: width, height: height)
        tableView.isScrollEnabled = wanted > height
        if !scrolledToSelection, rows.indices.contains(selectedIndex) {
            scrolledToSelection = true
            tableView.layoutIfNeeded()
            tableView.scrollToRow(at: IndexPath(row: selectedIndex, section: 0), at: .middle, animated: false)
        }
    }

    override var preferredFocusEnvironments: [UIFocusEnvironment] { [tableView] }

    #if os(iOS)
    override var canBecomeFirstResponder: Bool { true }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        becomeFirstResponder()
    }
    #endif

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        guard !closing else { return }
        closing = true
        onClosed?()
        (chosen ?? cancel)?.run()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { rows.count }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "row", for: indexPath)
        if let row = cell as? GlassMenuCell {
            row.configure(rows[indexPath.row], leading: hasLeading)
            #if os(iOS)
            row.setRemoteSelected(keyboardDriven && indexPath.row == selectedIndex)
            #endif
        }
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        activate(indexPath.row)
    }

    func tableView(
        _ tableView: UITableView, didUpdateFocusIn context: UITableViewFocusUpdateContext,
        with coordinator: UIFocusAnimationCoordinator
    ) {
        if let next = context.nextFocusedIndexPath { selectedIndex = next.row }
    }

    func indexPathForPreferredFocusedView(in tableView: UITableView) -> IndexPath? {
        rows.isEmpty ? nil : IndexPath(row: selectedIndex, section: 0)
    }

    private func activate(_ index: Int) {
        guard chosen == nil, !isBeingDismissed, rows.indices.contains(index) else { return }
        chosen = rows[index]
        dismiss(animated: true)
    }

    @objc private func close() {
        guard chosen == nil, !isBeingDismissed else { return }
        dismiss(animated: true)
    }

    func handleRemoteNavigation(_ command: String) {
        guard chosen == nil, !isBeingDismissed else { return }
        switch command {
        case "back": close()
        case "select": activate(selectedIndex)
        case "moveup", "moveleft": moveSelection(by: -1)
        case "movedown", "moveright": moveSelection(by: 1)
        default: break
        }
    }

    private func moveSelection(by step: Int) {
        guard !rows.isEmpty else { return }
        selectedIndex = min(rows.count - 1, max(0, selectedIndex + step))
        let path = IndexPath(row: selectedIndex, section: 0)
        tableView.scrollToRow(at: path, at: .none, animated: false)
        tableView.layoutIfNeeded()
        #if os(tvOS)
        if let cell = tableView.cellForRow(at: path) {
            let system = UIFocusSystem.focusSystem(for: view)
            system?.requestFocusUpdate(to: cell)
            system?.updateFocusIfNeeded()
        }
        #else
        keyboardDriven = true
        for case let cell as GlassMenuCell in tableView.visibleCells {
            cell.setRemoteSelected(tableView.indexPath(for: cell)?.row == selectedIndex)
        }
        #endif
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        #if os(iOS)
        let commands: [UIPress.PressType: String] = [
            .menu: "back", .upArrow: "moveup", .downArrow: "movedown", .select: "select",
        ]
        if let command = presses.lazy.compactMap({ commands[$0.remoteType] }).first {
            handleRemoteNavigation(command)
            return
        }
        #else
        if presses.contains(where: { $0.type == .menu }) {
            close()
            return
        }
        #endif
        super.pressesBegan(presses, with: event)
    }
}

private final class GlassMenuCell: UITableViewCell {
    private let leadIcon = UIImageView()
    private let titleLabel = UILabel()
    private let valueLabel = UILabel()
    #if os(iOS)
    private var remoteSelected = false
    #endif

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        selectionStyle = .none
        #if os(tvOS)
        focusStyle = .custom
        #endif
        let inset = GlassMenuViewController.textInset
        contentView.layer.cornerRadius = GlassMenuViewController.rowHeight * 0.32
        contentView.layer.cornerCurve = .continuous
        leadIcon.contentMode = .scaleAspectFit
        valueLabel.setContentHuggingPriority(.required, for: .horizontal)
        valueLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        titleLabel.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        let row = UIStackView(arrangedSubviews: [leadIcon, titleLabel, valueLabel])
        row.translatesAutoresizingMaskIntoConstraints = false
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = inset * 0.9
        contentView.addSubview(row)
        NSLayoutConstraint.activate([
            row.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: inset),
            row.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -inset),
            row.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            leadIcon.widthAnchor.constraint(equalToConstant: GlassMenuViewController.fontSize * 1.2),
            leadIcon.heightAnchor.constraint(equalTo: leadIcon.widthAnchor),
        ])
        applyHighlight(false)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func configure(_ entry: GlassMenuViewController.Entry, leading: Bool) {
        let size = GlassMenuViewController.fontSize
        titleLabel.text = entry.title
        titleLabel.font = .systemFont(ofSize: size, weight: .medium)
        valueLabel.text = entry.value
        valueLabel.font = .systemFont(ofSize: size, weight: .regular)
        valueLabel.isHidden = entry.value == nil
        let symbol = entry.checked ? "checkmark" : entry.symbol
        leadIcon.image = symbol.flatMap {
            UIImage(
                systemName: $0,
                withConfiguration: UIImage.SymbolConfiguration(pointSize: size * 0.85, weight: .semibold))
        }
        leadIcon.isHidden = !leading
        accessibilityLabel = [entry.title, entry.value].compactMap { $0 }.joined(separator: ", ")
        accessibilityTraits = entry.checked ? [.button, .selected] : .button
    }

    #if os(tvOS)
    override func didUpdateFocus(in context: UIFocusUpdateContext, with coordinator: UIFocusAnimationCoordinator) {
        super.didUpdateFocus(in: context, with: coordinator)
        coordinator.addCoordinatedAnimations { self.applyHighlight(self.isFocused) }
    }
    #else
    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)
        applyHighlight(highlighted || remoteSelected)
    }

    func setRemoteSelected(_ selected: Bool) {
        remoteSelected = selected
        applyHighlight(selected || isHighlighted)
    }
    #endif

    private func applyHighlight(_ on: Bool) {
        #if os(tvOS)
        contentView.backgroundColor = on ? .white : .clear
        let color: UIColor = on ? .black : .white
        #else
        contentView.backgroundColor = on ? UIColor(white: 1, alpha: 0.18) : .clear
        let color = UIColor.white
        #endif
        titleLabel.textColor = color
        leadIcon.tintColor = color
        valueLabel.textColor = color.withAlphaComponent(0.55)
    }
}

#if os(iOS)
/// The Flutter player's brightness and volume indicator, drawn at the doubled
/// scale the rest of the player uses.
private final class GestureIndicatorView: UIView {
    static let size = CGSize(width: 232, height: 424)
    private static let barHeight: CGFloat = 240
    private let iconView = UIImageView()
    private let track = UIView()
    private let fill = UIView()
    private let label = UILabel()
    private var value: CGFloat = 0
    private var hideTimer: Timer?

    init() {
        super.init(frame: CGRect(origin: .zero, size: Self.size))
        backgroundColor = UIColor(white: 0, alpha: 0.6)
        layer.cornerRadius = 28
        isUserInteractionEnabled = false
        iconView.tintColor = .white
        iconView.contentMode = .scaleAspectFit
        track.backgroundColor = UIColor(white: 1, alpha: 0.24)
        track.layer.cornerRadius = 4
        track.clipsToBounds = true
        fill.backgroundColor = .white
        track.addSubview(fill)
        label.font = .systemFont(ofSize: 26, weight: .semibold)
        label.textColor = .white
        label.textAlignment = .center
        for subview in [iconView, track, label] { addSubview(subview) }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let width = bounds.width
        iconView.frame = CGRect(x: (width - 48) / 2, y: 32, width: 48, height: 48)
        track.frame = CGRect(
            x: (width - 8) / 2, y: iconView.frame.maxY + 20, width: 8, height: Self.barHeight)
        label.frame = CGRect(x: 28, y: track.frame.maxY + 20, width: width - 56, height: 32)
        layoutFill()
    }

    private func layoutFill() {
        let height = Self.barHeight * value
        fill.frame = CGRect(x: 0, y: Self.barHeight - height, width: 8, height: height)
    }

    /// Fades out shortly after the last change, the way the Flutter one does.
    func flash(symbol: String, value: Float, label text: String) {
        iconView.image = UIImage(
            systemName: symbol,
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 40, weight: .medium))
        self.value = CGFloat(min(1, max(0, value)))
        layoutFill()
        label.text = text
        if alpha < 1 {
            UIView.animate(withDuration: 0.2) { self.alpha = 1 }
        }
        hideTimer?.invalidate()
        hideTimer = Timer.scheduledTimer(withTimeInterval: 0.8, repeats: false) { [weak self] _ in
            Task { @MainActor in
                guard let self else { return }
                UIView.animate(withDuration: 0.2) { self.alpha = 0 }
            }
        }
    }
}
#endif
