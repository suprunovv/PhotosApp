//
//  MainViewModel.swift
//  testtttttt
//
//  Created by MacBookPro on 18.09.2025.
//

import Foundation

protocol BonusViewModelProtocol {
    var onTimerUpdate: ((String) -> Void)? { get set }
    var onTimerFinished: (() -> Void)? { get set }
}

final class BonusViewModel {
    private var timer: Timer?
    private var totalSeconds: Int
    private var secondsRemaining: Int
    
    var onTimerUpdate: ((String) -> Void)?
    var onTimerFinished: (() -> Void)?
    
    init(totalSeconds: Int) {
        self.totalSeconds = totalSeconds
        secondsRemaining = totalSeconds
        start()
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    private func start() {
        timer = Timer.scheduledTimer(
            timeInterval: 1,
            target: self,
            selector: #selector(updateTime),
            userInfo: nil,
            repeats: true)
    }
    
    private func updateTimeLabel() {
        let hours = secondsRemaining / 3600
        let minutes = secondsRemaining / 60
        let seconds = secondsRemaining % 60
        let timeString = String(format: "%02d:%02d:%02d", hours, minutes, seconds)
        onTimerUpdate?(timeString)
    }
    
    @objc private func updateTime() {
        guard secondsRemaining > .zero else {
            stopTimer()
            onTimerFinished?()
            return
        }
        secondsRemaining -= 1
        updateTimeLabel()
        
    }
}

extension BonusViewModel: BonusViewModelProtocol {}
