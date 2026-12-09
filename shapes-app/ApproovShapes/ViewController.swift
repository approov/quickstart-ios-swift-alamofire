// MIT License
//
// Copyright (c) 2016-present, Approov Ltd.
//
// Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files
// (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge,
// publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so,
// subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
// MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR
// ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH
// THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

import UIKit
import Alamofire

// *** UNCOMMENT IF USING APPROOV
//import ApproovAFSession

class ViewController: UIViewController {
    @IBOutlet weak var statusImageView: UIImageView!
    @IBOutlet weak var statusTextView: UILabel!

    var session: Session?
    let urlHello = "https://shapes.approov.io/hello"

    // *** COMMENT OUT IF USING APPROOV API PROTECTION
    static let currentShapesEndpoint = "v1"

    // *** UNCOMMENT IF USING APPROOV API PROTECTION
    //static let currentShapesEndpoint = "v3"

    // *** UNCOMMENT THE LINE BELOW FOR APPROOV USING INSTALLATION MESSAGE SIGNING
    //static let currentShapesEndpoint = "v5"

    let urlShapes = "https://shapes.approov.io/" + currentShapesEndpoint + "/shapes"

    // *** COMMENT IF USING APPROOV SECRETS PROTECTION
    let apiSecretKey = "yXClypapWNHIifHUWmBIyPFAm"

    // *** UNCOMMENT IF USING APPROOV SECRETS PROTECTION
    //let apiSecretKey = "shapes_api_key_placeholder"

    // Sent on every request in the X-Approov-Quickstart header
    let quickstartID = "quickstart-ios-swift-alamofire"

    // Makes the requests and reads the results (see ShapesClient.swift). It is created on first use, after
    // viewDidLoad has set up the session.
    lazy var shapesClient = ShapesClient(
        session: session!,
        shapesURL: URL(string: urlShapes)!,
        apiKey: apiSecretKey,
        quickstartID: quickstartID)

    override func viewDidLoad() {
        super.viewDidLoad()

        // *** COMMENT OUT IF USING APPROOV
        session = Session()

        // *** UNCOMMENT TO USE APPROOV
        //session = ApproovSession()
        //try! ApproovService.initialize(config: "<enter-you-config-string-here>")

        // *** UNCOMMENT IF USING APPROOV SECRETS PROTECTION
        //ApproovService.addSubstitutionHeader(header: "Api-Key", prefix: nil)

        //*** UNCOMMENT THE LINES BELOW FOR APPROOV USING INSTALLATION MESSAGE SIGNING
        //ApproovService.setServiceMutator(
        //    ApproovDefaultMessageSigning().setDefaultFactory(
        //        ApproovDefaultMessageSigning.generateDefaultSignatureParametersFactory()))
    }

    // Check hello endpoint
    @IBAction func checkHello() {
        let started = shapesClient.sayHello { result in
            self.show(result)
        }
        if started {
            statusImageView.image = UIImage(named: "approov")
            statusTextView.text = "Checking connectivity..."
        }
    }

    // Check shapes endpoint
    @IBAction func checkShape() {
        let started = shapesClient.getShape { result in
            self.show(result)
        }
        if started {
            statusImageView.image = UIImage(named: "approov")
            statusTextView.text = "Checking app authenticity..."
        }
    }

    // Show the result of a request
    func show(_ result: ShapesResult) {
        switch result.stage {
        case .hello:
            statusImageView.image = UIImage(named: "hello")
        case .shape(let kind):
            statusImageView.image = UIImage(named: kind.rawValue)
        default:
            statusImageView.image = UIImage(named: "confused")
        }
        statusTextView.text = "\(result.pill): \(result.title)"
    }
}
