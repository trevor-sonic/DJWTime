import Foundation

public class TurnBack{
    var timer:Timer?
    var complete:(()->Void)?
    var duration:Double = 1.0
    var repeatTime = 1
    // MARK: - init
    public init(duration:Double, _ complete:@escaping ()->Void) {
        self.duration = duration
        self.complete = complete
    }
    /// kill timer without queued task
    public func kill(){
        stop()
        complete = nil
    }
    /// kill timer and finalize queued task
    public func finalizeAndKill(){
        stop()
        complete?()
        complete = nil
    }
    public func repeatation(times:Int)->Self{
        if times > 0 {
            repeatTime = times
        }
        return self
    }
    public func start()->Self{
        timer?.invalidate()
        Timer.scheduledTimer(
            timeInterval: duration,
            target: self,
            selector: #selector(fireTimer),
            userInfo: nil,
            repeats: true)
        return self
    }
    public func stop(){
        timer?.invalidate()
        timer = nil
    }
    
    @objc func fireTimer(){
        if repeatTime > 0 {
            repeatTime -= 1
            self.complete?()
        }
    }
}
