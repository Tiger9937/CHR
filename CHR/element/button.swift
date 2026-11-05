


import UIKit


class ConvexButtonView: UIView {

    private let gradientLayer = CAGradientLayer()
    private let shapeLayer = CAShapeLayer()
    private let shadowLayer = CAShapeLayer()

    private let titleLabel = UILabel()
    private let arrowImageView = UIImageView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    private func setupUI() {

        // Shadow
        shadowLayer.fillColor = UIColor.black.cgColor
        shadowLayer.shadowColor = UIColor.systemBlue.cgColor
        shadowLayer.shadowOpacity = 0.22
        shadowLayer.shadowRadius = 14
        shadowLayer.shadowOffset = CGSize(width: 0, height: 8)

        layer.addSublayer(shadowLayer)

        // Gradient
        gradientLayer.colors = [
            UIColor(red: 0.20, green: 0.49, blue: 1.0, alpha: 1).cgColor,
            UIColor(red: 0.02, green: 0.33, blue: 0.96, alpha: 1).cgColor
        ]

        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)

        layer.addSublayer(gradientLayer)

        // Shape mask
        shapeLayer.fillColor = UIColor.white.cgColor
        gradientLayer.mask = shapeLayer

        // Title
        titleLabel.text = "Continue"
        titleLabel.font = .systemFont(ofSize: 20, weight: .semibold)
        titleLabel.textColor = .white

        // Arrow
        arrowImageView.image = UIImage(
            systemName: "arrow.right"
        )
        arrowImageView.tintColor = .white
        arrowImageView.contentMode = .scaleAspectFit

        addSubview(titleLabel)
        addSubview(arrowImageView)

        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        arrowImageView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            titleLabel.centerYAnchor.constraint(
                equalTo: centerYAnchor
            ),

            titleLabel.centerXAnchor.constraint(
                equalTo: centerXAnchor,
                constant: -12
            ),

            arrowImageView.leadingAnchor.constraint(
                equalTo: titleLabel.trailingAnchor,
                constant: 12
            ),

            arrowImageView.centerYAnchor.constraint(
                equalTo: centerYAnchor
            ),

            arrowImageView.widthAnchor.constraint(equalToConstant: 22),
            arrowImageView.heightAnchor.constraint(equalToConstant: 22)
        ])
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        let w = bounds.width
        let h = bounds.height

        gradientLayer.frame = bounds
        shadowLayer.frame = bounds

        // Equal outward bends on all four sides
        let path = UIBezierPath()

        path.move(to: CGPoint(x: w * 0.205, y: h * 0.15))

        // Top bend
        path.addCurve(
            to: CGPoint(x: w * 0.795, y: h * 0.15),
            controlPoint1: CGPoint(x: w * 0.3375, y: h * 0.0875),
            controlPoint2: CGPoint(x: w * 0.6625, y: h * 0.0875)
        )

        // Right bend
        path.addCurve(
            to: CGPoint(x: w * 0.795, y: h * 0.85),
            controlPoint1: CGPoint(x: w * 0.91875, y: h * 0.19375),
            controlPoint2: CGPoint(x: w * 0.91875, y: h * 0.80625)
        )

        // Bottom bend
        path.addCurve(
            to: CGPoint(x: w * 0.205, y: h * 0.85),
            controlPoint1: CGPoint(x: w * 0.6625, y: h * 0.9125),
            controlPoint2: CGPoint(x: w * 0.3375, y: h * 0.9125)
        )

        // Left bend
        path.addCurve(
            to: CGPoint(x: w * 0.205, y: h * 0.15),
            controlPoint1: CGPoint(x: w * 0.08125, y: h * 0.80625),
            controlPoint2: CGPoint(x: w * 0.08125, y: h * 0.19375)
        )

        path.close()

        shapeLayer.path = path.cgPath
        shadowLayer.path = path.cgPath
    }
}
