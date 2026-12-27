// VectorSymbols/Library.swift
// The symbols there are. Each is a text, which `Notation.swift` explains.

extension Symbol {
    // MARK: Marks

    public static let check = Symbol("check", "M5 12.8 L9.8 17.6 L19 7")
    public static let cross = Symbol("cross", "M6.5 6.5 L17.5 17.5 | M17.5 6.5 L6.5 17.5")
    public static let plus = Symbol("plus", "M12 5 L12 19 | M5 12 L19 12")
    public static let minus = Symbol("minus", "M5 12 L19 12")
    public static let checkCircle = Symbol("checkCircle", "s: O12 12 9 | M8 12.4 L10.9 15.3 L16 9.4")
    public static let crossCircle = Symbol("crossCircle", "s: O12 12 9 | M9 9 L15 15 M15 9 L9 15")
    public static let plusCircle = Symbol("plusCircle", "s: O12 12 9 | M12 8 L12 16 M8 12 L16 12")
    public static let minusCircle = Symbol("minusCircle", "s: O12 12 9 | M8 12 L16 12")
    public static let circle = Symbol("circle", "O12 12 9")
    public static let circleFilled = Symbol("circleFilled", "f: O12 12 9")
    public static let square = Symbol("square", "R4 4 16 16 4")
    public static let checkSquare = Symbol("checkSquare", "s: R4 4 16 16 4 | M8 12.4 L10.9 15.3 L16 9.4")
    public static let info = Symbol("info", "s: O12 12 9 | M12 11.2 L12 16 | f: O12 7.9 1.15")
    public static let question = Symbol("question", "s: O12 12 9 | M9.6 9.6 A12 9.6 2.4 180 365 A15.6 12.6 3.6 230 180 | f: O12 16.4 1.1")
    public static let warning = Symbol("warning", "s: M12 4.2 L21 19.4 L3 19.4 Z | M12 10 L12 14 | f: O12 16.7 1.05")

    // MARK: Arrows

    public static let chevronBack = Symbol("chevronBack", isDirectional: true, "M14.5 5.5 L8 12 L14.5 18.5")
    public static let chevronForward = Symbol("chevronForward", isDirectional: true, "M9.5 5.5 L16 12 L9.5 18.5")
    public static let chevronUp = Symbol("chevronUp", "M5.5 15 L12 8.5 L18.5 15")
    public static let chevronDown = Symbol("chevronDown", "M5.5 9 L12 15.5 L18.5 9")
    public static let chevronUpDown = Symbol("chevronUpDown", "M8 9.5 L12 5.5 L16 9.5 | M8 14.5 L12 18.5 L16 14.5")
    public static let arrowBack = Symbol("arrowBack", isDirectional: true, "M20 12 L4.5 12 | M11 5.5 L4.5 12 L11 18.5")
    public static let arrowForward = Symbol("arrowForward", isDirectional: true, "M4 12 L19.5 12 | M13 5.5 L19.5 12 L13 18.5")
    public static let arrowUp = Symbol("arrowUp", "M12 20 L12 4.5 | M5.5 11 L12 4.5 L18.5 11")
    public static let arrowDown = Symbol("arrowDown", "M12 4 L12 19.5 | M5.5 13 L12 19.5 L18.5 13")
    public static let arrowOut = Symbol("arrowOut", isDirectional: true, "M7 17 L17 7 | M8.5 7 L17 7 L17 15.5")
    public static let undo = Symbol("undo", isDirectional: true, "M4.5 9 L14 9 A14 14 5 -90 90 L9 19 | M8.8 4.7 L4.5 9 L8.8 13.3")
    public static let redo = Symbol("redo", isDirectional: true, "M19.5 9 L10 9 A10 14 5 -90 -270 L15 19 | M15.2 4.7 L19.5 9 L15.2 13.3")
    public static let refresh = Symbol("refresh", "A12 12 8.3 -27 -320 | M19.4 3.8 L19.4 8.2 L15 8.2")
    public static let sync = Symbol("sync", "A12 12 8.3 -165 -27 | M19.4 3.8 L19.4 8.2 L15 8.2 | A12 12 8.3 15 153 | M4.6 20.2 L4.6 15.8 L9 15.8")
    public static let download = Symbol("download", "s: M4.5 15 L4.5 17 A7.5 17 3 180 90 L16.5 20 A16.5 17 3 90 0 L19.5 15 | M12 4 L12 15 M7.5 10.7 L12 15.2 L16.5 10.7")
    public static let share = Symbol("share", "s: M8 10 L7.5 10 A7.5 13 3 -90 -180 L4.5 17.5 A7.5 17.5 3 180 90 L16.5 20.5 A16.5 17.5 3 90 0 L19.5 13 A16.5 13 3 0 -90 L16 10 | M12 15 L12 3.5 M8 7.5 L12 3.5 L16 7.5")
    public static let expand = Symbol("expand", "M14 4.5 L19.5 4.5 L19.5 10 M19.5 4.5 L13.5 10.5 | M10 19.5 L4.5 19.5 L4.5 14 M4.5 19.5 L10.5 13.5")
    public static let collapse = Symbol("collapse", "M20 4 L13.5 10.5 M13.5 5 L13.5 10.5 L19 10.5 | M4 20 L10.5 13.5 M10.5 19 L10.5 13.5 L5 13.5")
    public static let sort = Symbol("sort", "M7.5 5 L7.5 19 M4 15.5 L7.5 19 L11 15.5 | M16.5 19 L16.5 5 M13 8.5 L16.5 5 L20 8.5")

    // MARK: Tools

    public static let search = Symbol("search", "O10.5 10.5 6.5 | M15.4 15.4 L20 20")
    public static let gear = Symbol("gear", "O12 12 2.8 | s: O12 12 7 M18.47 14.68 L20.31 15.44 M14.68 18.47 L15.44 20.31 M9.32 18.47 L8.56 20.31 M5.53 14.68 L3.69 15.44 M5.53 9.32 L3.69 8.56 M9.32 5.53 L8.56 3.69 M14.68 5.53 L15.44 3.69 M18.47 9.32 L20.31 8.56")
    public static let sliders = Symbol("sliders", isDirectional: true, "s: M4 8 L20 8 M4 16 L20 16 | x: M9 8 L9.01 8 M15 16 L15.01 16 | O9 8 2.2 O15 16 2.2")
    public static let menu = Symbol("menu", "M4 7 L20 7 | M4 12 L20 12 | M4 17 L20 17")
    public static let more = Symbol("more", "f: O5.5 12 1.6 | f: O12 12 1.6 | f: O18.5 12 1.6")
    public static let moreCircle = Symbol("moreCircle", "s: O12 12 9 | f: O8 12 1.15 O12 12 1.15 O16 12 1.15")
    public static let filter = Symbol("filter", "M4 7.5 L20 7.5 | M7 12 L17 12 | M10 16.5 L14 16.5")
    public static let grid = Symbol("grid", "R4 4 6.6 6.6 1.8 | R13.4 4 6.6 6.6 1.8 | R4 13.4 6.6 6.6 1.8 | R13.4 13.4 6.6 6.6 1.8")
    public static let list = Symbol("list", isDirectional: true, "M9 6.5 L20 6.5 M9 12 L20 12 M9 17.5 L20 17.5 | f: O4.8 6.5 1.2 O4.8 12 1.2 O4.8 17.5 1.2")
    public static let columns = Symbol("columns", "s: R3.5 4.5 17 15 3 | M9.2 4.5 L9.2 19.5 M14.8 4.5 L14.8 19.5")
    public static let sidebar = Symbol("sidebar", isDirectional: true, "s: R3.5 4.5 17 15 3 | M9.5 4.5 L9.5 19.5")
    public static let pencil = Symbol("pencil", "M4.5 19.5 L5.6 15.2 L16 4.8 A17.6 6.4 2.26 225 405 L8.8 18.4 Z | s: M13.8 7 L17 10.2")
    public static let compose = Symbol("compose", "s: M12 5 L7.5 5 A7.5 8 3 -90 -180 L4.5 16.5 A7.5 16.5 3 180 90 L16 19.5 A16 16.5 3 90 0 L19 12 | M9.5 14.5 L10 11.8 L18.2 3.6 L20.4 5.8 L12.2 14 Z")
    public static let trash = Symbol("trash", "M4.5 7 L19.5 7 | M9 7 L9 5.5 A10.5 5.5 1.5 180 270 L13.5 4 A13.5 5.5 1.5 -90 0 L15 7 | M6.5 7 L7.3 17.7 A9.8 17.5 2.5 175 90 L14.2 20 A14.2 17.5 2.5 90 5 L17.5 7 | s: M10.2 11 L10.2 16 M13.8 11 L13.8 16")
    public static let copy = Symbol("copy", "s: M15.5 5.6 A13.4 5.6 2.1 0 -90 L6.5 3.5 A6.5 6.5 3 -90 -180 L3.5 13.4 A5.6 13.4 2.1 180 90 | R8.5 8.5 12 12 3")
    public static let link = Symbol("link", "A8 16 4 45 225 L8.5 9.8 | A16 8 4 225 405 L15.5 14.2 | M9.5 14.5 L14.5 9.5")
    public static let lock = Symbol("lock", "R5 10.5 14 10 3 | M8 10.5 L8 8 A12 8 4 180 360 L16 10.5")
    public static let unlock = Symbol("unlock", "R5 10.5 14 10 3 | M8 10.5 L8 7 A12 7 4 180 345")
    public static let key = Symbol("key", "O8 16 4 | M10.8 13.2 L19.5 4.5 M16 8 L18.7 10.7 M13.3 10.7 L15.2 12.6")
    public static let eye = Symbol("eye", "s: A12 19 10.6 -139 -41 A12 5 10.6 41 139 | O12 12 3")
    public static let eyeOff = Symbol("eyeOff", "s: A12 19 10.6 -139 -41 A12 5 10.6 41 139 | O12 12 3 | x: M4.5 19.5 L19.5 4.5 | M4.5 19.5 L19.5 4.5")
    public static let pin = Symbol("pin", "M9 4 L15 4 L14.4 10.5 L17.5 14 L6.5 14 L9.6 10.5 Z | M12 14 L12 20.5")
    public static let wand = Symbol("wand", "M4 20 L14 10 | s: M17 3.5 L17 7.5 M15 5.5 L19 5.5 M19.5 11 L19.5 14 M18 12.5 L21 12.5 M9.5 4 L9.5 7 M8 5.5 L11 5.5")

    // MARK: Things

    public static let house = Symbol("house", "M4 11 L12 4 L20 11 | M6 9.5 L6 17.5 A8.5 17.5 2.5 180 90 L15.5 20 A15.5 17.5 2.5 90 0 L18 9.5 | s: M10 20 L10 15.5 A12 15.5 2 180 360 L14 20")
    public static let folder = Symbol("folder", "M3.5 9.5 L3.5 7 A6 7 2.5 180 270 L9.2 4.5 L11.5 7 L18 7 A18 9.5 2.5 -90 0 L20.5 17 A18 17 2.5 0 90 L6 19.5 A6 17 2.5 90 180 Z")
    public static let document = Symbol("document", isDirectional: true, "M13.5 3.5 L8 3.5 A8 6 2.5 -90 -180 L5.5 18 A8 18 2.5 180 90 L16 20.5 A16 18 2.5 90 0 L18.5 8.5 L13.5 3.5 | s: M13.5 3.5 L13.5 8.5 L18.5 8.5")
    public static let book = Symbol("book", "M12 6.5 L12 20 | M12 6.5 A8 9.3 4.88 -35 -90 L3.5 4.4 L3.5 17.5 L8 17.5 A8 22.4 4.88 -90 -35 | M12 6.5 A16 9.3 4.88 -145 -90 L20.5 4.4 L20.5 17.5 L16 17.5 A16 22.4 4.88 -90 -145")
    public static let calendar = Symbol("calendar", "R4 5 16 15.5 3.5 | s: M4 10 L20 10 | M8.5 3 L8.5 6.5 M15.5 3 L15.5 6.5")
    public static let clock = Symbol("clock", "s: O12 12 9 | M12 7 L12 12 | M12 12 L15.5 14")
    public static let bell = Symbol("bell", "M5 17 L19 17 L17.5 14.5 L17.5 10 A12 10 5.5 0 -180 L6.5 14.5 Z | s: A12 17.6 2.6 20 160 | M12 4.5 L12 3")
    public static let mail = Symbol("mail", "R3.5 5 17 14 3 | M4.2 7.2 L12 13 L19.8 7.2")
    public static let chat = Symbol("chat", "M8 18 L4.5 20.5 L4.5 8 A8 8 3.5 180 270 L16 4.5 A16 8 3.5 -90 0 L19.5 14.5 A16 14.5 3.5 0 90 L8 18")
    public static let phone = Symbol("phone", "R6.5 3 11 18 3 | s: M11 18 L13 18")
    public static let person = Symbol("person", "O12 8 3.60 | A12 20.5 7.5 -175 -5 Z")
    public static let people = Symbol("people", "s: A16 8.4 2.8 -100 120 M17.5 14.1 A15 19.5 5.6 -62 -5 | O9 8.4 3.24 | A9 20 6.2 -175 -5 Z")
    public static let cart = Symbol("cart", isDirectional: true, "M3 4.5 L5.5 4.5 L7.6 15 L18 15 L20 7.5 L6.1 7.5 | f: O9 18.8 1.5 | f: O16.6 18.8 1.5")
    public static let tag = Symbol("tag", "M4 11.2 L4 6 A6 6 2 180 270 L11.2 4 L20 12.8 L12.8 20 Z | f: O8.2 8.2 1.3")
    public static let bookmark = Symbol("bookmark", "M6.5 20 L6.5 6.5 A9 6.5 2.5 180 270 L15 4 A15 6.5 2.5 -90 0 L17.5 20 L12 16 Z")
    public static let flag = Symbol("flag", isDirectional: true, "M6 21 L6 4 | M6 4.5 L18.5 4.5 L15.5 9 L18.5 13.5 L6 13.5")
    public static let heart = Symbol("heart", "M12 19.4 L5.28 12.66 A8.64 9.3 4.75 135 315 A15.36 9.3 4.75 225 405 L12 19.4")
    public static let heartFilled = Symbol("heartFilled", "f: M12 19.4 L5.28 12.66 A8.64 9.3 4.75 135 315 A15.36 9.3 4.75 225 405 L12 19.4 | M12 19.4 L5.28 12.66 A8.64 9.3 4.75 135 315 A15.36 9.3 4.75 225 405 L12 19.4")
    public static let star = Symbol("star", "M12.00 3.60 L14.41 9.28 L20.56 9.82 L15.90 13.87 L17.29 19.88 L12.00 16.70 L6.71 19.88 L8.10 13.87 L3.44 9.82 L9.59 9.28 Z")
    public static let starFilled = Symbol("starFilled", "f: M12.00 3.60 L14.41 9.28 L20.56 9.82 L15.90 13.87 L17.29 19.88 L12.00 16.70 L6.71 19.88 L8.10 13.87 L3.44 9.82 L9.59 9.28 Z | M12.00 3.60 L14.41 9.28 L20.56 9.82 L15.90 13.87 L17.29 19.88 L12.00 16.70 L6.71 19.88 L8.10 13.87 L3.44 9.82 L9.59 9.28 Z")
    public static let bolt = Symbol("bolt", "M13 3.5 L5.5 13.5 L11.5 13.5 L10.5 20.5 L18.5 10 L12.5 10 Z")
    public static let globe = Symbol("globe", "O12 12 9 | s: M3 12 L21 12 A24.75 12 15.6 144.8 215.2 A-0.75 12 15.6 -35.2 35.2")
    public static let cloud = Symbol("cloud", "A7.4 14.8 3.9 90.0 258.5 A11.9 10.5 5.3 174.8 360.0 A17.1 14.6 4.1 -88.6 90.0 Z")
    public static let sun = Symbol("sun", "O12 12 4 | s: M19.00 12.00 L21.20 12.00 M16.95 16.95 L18.51 18.51 M12.00 19.00 L12.00 21.20 M7.05 16.95 L5.49 18.51 M5.00 12.00 L2.80 12.00 M7.05 7.05 L5.49 5.49 M12.00 5.00 L12.00 2.80 M16.95 7.05 L18.51 5.49")
    public static let moon = Symbol("moon", "A11 13 8 -75 165 A5.27 7.3 8 103.3 -13.6")
    public static let microphone = Symbol("microphone", "M9 7 A12 7 3 180 360 L15 12 A12 12 3 0 180 Z | s: A12 12 6.5 10 170 | s: M12 18.5 L12 21")
    public static let camera = Symbol("camera", "M8.2 7 L9.6 4.8 L14.4 4.8 L15.8 7 L17.5 7 A17.5 10 3 -90 0 L20.5 16.5 A17.5 16.5 3 0 90 L6.5 19.5 A6.5 16.5 3 90 180 L3.5 10 A6.5 10 3 180 270 Z | s: O12 13 3.4")
    public static let photo = Symbol("photo", "s: R3.5 4.5 17 15 3 | M4 16.5 L9 11.5 L13 15.5 L15.5 13 L20 17 | f: O15.6 8.9 1.4")
    public static let window = Symbol("window", "s: R3.5 4.5 17 15 3 | M3.5 9.5 L20.5 9.5")
    public static let card = Symbol("card", "s: R3 5.5 18 13 3 | M3 10 L21 10 M6.5 14.8 L10 14.8")
    public static let terminal = Symbol("terminal", "s: R3.5 4.5 17 15 3 | M7.5 9.5 L10.5 12 L7.5 14.5 | M12.5 14.8 L16 14.8")
    public static let agent = Symbol("agent", "s: R4.5 8 15 11.5 4 | M12 8 L12 4.5 | f: O12 4 1.2 | f: O9 13.5 1.3 O15 13.5 1.3")
    public static let chart = Symbol("chart", "M5.5 19.5 L5.5 13 | M12 19.5 L12 5 | M18.5 19.5 L18.5 9.5")

    // MARK: Signals and playing

    public static let play = Symbol("play", "M8 5.2 L18.5 12 L8 18.8 Z")
    public static let playFilled = Symbol("playFilled", "f: M8 5.2 L18.5 12 L8 18.8 Z | M8 5.2 L18.5 12 L8 18.8 Z")
    public static let pause = Symbol("pause", "M8.5 6 L8.5 18 | M15.5 6 L15.5 18")
    public static let stop = Symbol("stop", "R6 6 12 12 2.5")
    public static let speaker = Symbol("speaker", "M4 9.8 L7 9.8 L11.5 6 L11.5 18 L7 14.2 L4 14.2 Z | A11.5 12 4 -42 42 | A11.5 12 7.2 -45 45 | A11.5 12 10.2 -45 45")
    public static let speakerOff = Symbol("speakerOff", "M4 9.8 L7 9.8 L11.5 6 L11.5 18 L7 14.2 L4 14.2 Z | M15.4 9.4 L20.6 14.6 M20.6 9.4 L15.4 14.6")
    /// Ten seconds on, and back. Films go the same way wherever one reads from.
    public static let skipForward = Symbol("skipForward", "A12 12.4 8.3 -27 -320 | M19.4 4.2 L19.4 8.6 L15 8.6 | M8.9 11 L10.2 10 L10.2 15.2 M14.1 10 A14.1 11.5 1.5 -90 0 L15.6 13.7 A14.1 13.7 1.5 0 180 L12.6 11.5 A14.1 11.5 1.5 180 270")
    public static let skipBack = Symbol("skipBack", "A12 12.4 8.3 -153 140 | M4.6 4.2 L4.6 8.6 L9 8.6 | M8.9 11 L10.2 10 L10.2 15.2 M14.1 10 A14.1 11.5 1.5 -90 0 L15.6 13.7 A14.1 13.7 1.5 0 180 L12.6 11.5 A14.1 11.5 1.5 180 270")
    public static let captions = Symbol("captions", "R3 5.5 18 13 3 | M6.8 14.8 L11 14.8 M13.6 14.8 L17.2 14.8 | M6.8 11.4 L8.8 11.4 M11.4 11.4 L17.2 11.4")
    public static let wave = Symbol("wave", "f: O12 18 1.4 | A12 18 5 -135 -45 | A12 18 9 -135 -45 | A12 18 13 -135 -45")
    public static let waveform = Symbol("waveform", "M4.5 10.5 L4.5 13.5 M12 4.5 L12 19.5 M19.5 10.5 L19.5 13.5 | M8.25 7.5 L8.25 16.5 M15.75 8.5 L15.75 15.5")
    public static let spinner = Symbol("spinner", "A12 12 8.5 -90 180")
    public static let battery = Symbol("battery", isDirectional: true, "s: R3 7.5 16 9 2.8 | M21.5 10.7 L21.5 13.3 | f: R5.2 9.7 8 4.6 1")

    /// All of them, in the order in which they are here.
    public static let all: [Symbol] = [
        .check, .cross, .plus, .minus, .checkCircle, .crossCircle, .plusCircle, .minusCircle, .circle, .circleFilled,
        .square, .checkSquare, .info, .question, .warning, .chevronBack, .chevronForward, .chevronUp, .chevronDown,
        .chevronUpDown, .arrowBack, .arrowForward, .arrowUp, .arrowDown, .arrowOut, .undo, .redo, .refresh, .sync,
        .download, .share, .expand, .collapse, .sort, .search, .gear, .sliders, .menu, .more, .moreCircle, .filter,
        .grid, .list, .columns, .sidebar, .pencil, .compose, .trash, .copy, .link, .lock, .unlock, .key, .eye, .eyeOff,
        .pin, .wand, .house, .folder, .document, .book, .calendar, .clock, .bell, .mail, .chat, .phone, .person,
        .people, .cart, .tag, .bookmark, .flag, .heart, .heartFilled, .star, .starFilled, .bolt, .globe, .cloud, .sun,
        .moon, .microphone, .camera, .photo, .window, .card, .terminal, .agent, .chart, .play, .playFilled, .pause,
        .stop, .speaker, .speakerOff, .skipBack, .skipForward, .captions, .wave, .waveform, .spinner, .battery,
    ]
}
