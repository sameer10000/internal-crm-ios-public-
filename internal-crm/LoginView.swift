import SwiftUI

struct LoginView: View {
    @Binding var isLoggedIn: Bool
    
    @State private var phoneNumber = ""
    @State private var otp = ""
    @State private var otpSent = false
    @State private var errorMessage=""
    var body: some View {
        VStack(spacing: 20) {
            Text("Login")
                .font(.largeTitle)
                .bold()
            
            if !otpSent {
                TextField("Enter phone number", text: $phoneNumber)
                    .keyboardType(UIKeyboardType.phonePad)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                
                Button("Send OTP") {
                    otpSent = true
                }
                .buttonStyle(.borderedProminent)
            } else {
                Text("OTP sent to \(phoneNumber)")
                    .foregroundColor(.green)
                
                TextField("Enter OTP", text: $otp)
                    .keyboardType(UIKeyboardType.numberPad)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                
                Button("Verify OTP") {
                    if otp == "123456" {
                        isLoggedIn = true
                    }else{
                        errorMessage = "OTP is 123456"
                    }}
                .buttonStyle(.borderedProminent)
                
                Text(errorMessage)
                    .foregroundColor(.blue)
            }
            
            Spacer()
        }
        .padding(.top, 100)
    }
}
