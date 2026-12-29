import UIKit



class SINGUP_HEADER_LYT: UIView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        Configur()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func Configur() {
        translatesAutoresizingMaskIntoConstraints = false
        layer.cornerRadius = 15
    }
}


class SINGUP_GROUP_LYT: UIView{
    override init(frame: CGRect) {
        super.init(frame: frame)
        Configur()
    }
    
    required init?(coder: NSCoder) {
        fatalError("PRIVATE_PROFILE_INTREST_LYT has not been implemented")
    }
    
    private func Configur() {
        translatesAutoresizingMaskIntoConstraints = false

        backgroundColor = APPCOLOR.LayoutColor
        layer.cornerRadius = 40

        // Border
        layer.borderWidth = 1
        layer.borderColor = APPCOLOR.LayoutToperBORDERColor.cgColor
    }
}

class SINGUP_INPUTS_LYT: UIView{
    override init(frame: CGRect) {
        super.init(frame: frame)
        Configur()
    }
    
    required init(coder: NSCoder) {
        fatalError("CHAT_ROOM_STACKVIEW_LYT has not been implemented")
    }
    
    private func Configur() {
        translatesAutoresizingMaskIntoConstraints = false
        layer.cornerRadius = 15
       // backgroundColor = .yellow
        clipsToBounds = true
    }

}

class VARIFICATION_BTN_LYT: UIView{
    override init(frame: CGRect) {
        super.init(frame: frame)
        Configur()
    }
    
    required init(coder: NSCoder) {
        fatalError("CHAT_ROOM_STACKVIEW_LYT has not been implemented")
    }
    
    private func Configur() {
        translatesAutoresizingMaskIntoConstraints = false
        layer.cornerRadius = 15
        clipsToBounds = true
    }

}



class SINGUP_DIVIDER_LYT: UIView{
    override init(frame: CGRect) {
        super.init(frame: frame)
        Configur()
    }
    
    required init?(coder: NSCoder) {
        fatalError("PRIVATE_PROFILE_INTREST_LYT has not been implemented")
    }
    
    private func Configur() {
        translatesAutoresizingMaskIntoConstraints = false
       //  backgroundColor = .green
        layer.cornerRadius = 15
    }
}

class SINGUP_OUTSIDE_LOG_LYT: UIView{
    override init(frame: CGRect) {
        super.init(frame: frame)
        Configur()
    }
    
    required init?(coder: NSCoder) {
        fatalError("PRIVATE_PROFILE_INTREST_LYT has not been implemented")
    }
    
    private func Configur() {
        translatesAutoresizingMaskIntoConstraints = false
      //  backgroundColor = .systemMint
        layer.cornerRadius = 15
    }
}

class SINGUP_ALTERNATIV_LYT: UIView{
    override init(frame: CGRect) {
        super.init(frame: frame)
        Configur()
    }
    
    required init?(coder: NSCoder) {
        fatalError("PRIVATE_PROFILE_INTREST_LYT has not been implemented")
    }
    
    private func Configur() {
        translatesAutoresizingMaskIntoConstraints = false
        // backgroundColor = APPCOLOR.LayoutToperColor
        layer.cornerRadius = 25
    }
}


class POPUP_LYT: UIView {

    private let ParentView: UIView
    private var BlurEffect:UIBlurEffect?
    private var BlurView: UIVisualEffectView?

    init(ParentView: UIView) {
        self.ParentView = ParentView
        super.init(frame: .zero)
        Configur()
        ShowAnimation()
    }

    required init?(coder: NSCoder) {
        fatalError("POPUP_LYT has not been implemented")
    }

    private func Configur() {
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = APPCOLOR.LayoutToperColor
        layer.cornerRadius = 25
        layer.borderWidth = 0.40
        layer.borderColor = APPCOLOR.ContentColor.withAlphaComponent(0.2).cgColor
        let BlurMode: UIBlurEffect.Style = APPCOLOR.Islight
            ? .systemChromeMaterial
            : .systemUltraThinMaterialDark

         BlurEffect = UIBlurEffect(style: BlurMode)
         BlurView = UIVisualEffectView(effect: BlurEffect)
        BlurView?.translatesAutoresizingMaskIntoConstraints = false
        BlurView?.alpha = 0.95
        ParentView.addSubview(BlurView!)
        ParentView.addSubview(self)

        NSLayoutConstraint.activate([
            centerXAnchor.constraint(equalTo: ParentView.centerXAnchor),
            centerYAnchor.constraint(equalTo: ParentView.centerYAnchor),
            leadingAnchor.constraint(equalTo: ParentView.leadingAnchor, constant: 20),
            trailingAnchor.constraint(equalTo: ParentView.trailingAnchor, constant: -20),
            
            BlurView?.topAnchor.constraint(equalTo: ParentView.topAnchor),
            BlurView?.bottomAnchor.constraint(equalTo: ParentView.bottomAnchor),
            BlurView?.leadingAnchor.constraint(equalTo: ParentView.leadingAnchor),
            BlurView!.trailingAnchor.constraint(equalTo: ParentView.trailingAnchor)
        ] as! [NSLayoutConstraint])
    }
    private func ShowAnimation() {

            alpha = 0
            transform = CGAffineTransform(scaleX: 0.85, y: 0.85)

            UIView.animate(
                withDuration: 0.40,
                delay: 0,
                options: [.curveEaseOut]
            ) {
            }

            UIView.animate(
                withDuration: 0.55,
                delay: 0,
                usingSpringWithDamping: 0.78,
                initialSpringVelocity: 0.4,
                options: [.curveEaseOut]
            ) {
                self.alpha = 1
                self.transform = .identity
            }
        }
    
    func RemoveBlurEfect(){
        BlurView?.removeFromSuperview()
    }
}

    class SINGUP_POPUP_USERCONTENT_LYT: UIView{
        override init(frame: CGRect) {
            super.init(frame: frame)
            Configur()
        }
        
        required init?(coder: NSCoder) {
            fatalError("PRIVATE_PROFILE_INTREST_LYT has not been implemented")
        }
        
        private func Configur() {
            translatesAutoresizingMaskIntoConstraints = false
    // backgroundColor = .green
            layer.cornerRadius = 15
        }
    }
