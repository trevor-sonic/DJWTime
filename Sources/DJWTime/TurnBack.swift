import Foundation

public class TurnBack{
    var timer:Timer?
    var complete:()->Void = {}
    var duration:Double = 1.0
    // MARK: - init
    public init(duration:Double, _ complete:@escaping ()->Void) {
        self.duration = duration
        self.complete = complete
    }
    public func start(){
        timer?.invalidate()
        timer = Timer.scheduledTimer(
            withTimeInterval: 2,
            repeats:false,
            block: { [weak self] _ in
                self?.complete()
        })
    }
}
