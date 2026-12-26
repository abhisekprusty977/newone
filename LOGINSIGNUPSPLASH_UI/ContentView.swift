//
//  ContentView.swift
//  LOGINSIGNUPSPLASH_UI
//
//  Created by Abhisek Prusty on 05/04/26.
//

import SwiftUI

struct GetStartedView: View {
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height

            ZStack(alignment: .top) {
                Color.white
                    .ignoresSafeArea()

                // 1. Background curved shape ("UNION") spanning top-right
                Image("UNION")
                    .resizable()
                    .scaledToFit()
                    .frame(width: w * 0.93, alignment: .topTrailing)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .ignoresSafeArea(edges: .top)

                // 2. Avatars cluster matched to Screenshot 2026-12-22 at 10.51.12 PM.png
                ZStack(alignment: .top) {
                    // Small avatar: inside the light-blue curve, above & right of big avatar
                    Image("maskgroupSmall")
                        .resizable()
                        .scaledToFill()
                        .frame(width: w * 0.25, height: w * 0.25)
                        .clipShape(Circle())
                        .shadow(color: .black.opacity(0.14), radius: 10, x: 0, y: 6)
                        .offset(x: w * 0.20, y: h * 0.145)

                    // Big avatar: sitting directly on the curve edge, slight gap below small avatar
                    Image("maskgroupBig")
                        .resizable()
                        .scaledToFill()
                        .frame(width: w * 0.40, height: w * 0.40)
                        .clipShape(Circle())
                        .shadow(color: .black.opacity(0.18), radius: 14, x: 0, y: 8)
                        .offset(x: w * 0.11, y: h * 0.285)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .ignoresSafeArea(edges: .top)

                // 3. Bottom Text & "JOIN NOW" Button
                VStack(alignment: .leading, spacing: 0) {
                    Spacer()

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Let’s Get\nStarted")
                            .font(.system(size: 56, weight: .heavy))
                            .kerning(-0.5)
                            .foregroundStyle(.black)
                            .lineSpacing(-2)
                            .multilineTextAlignment(.leading)

                        Text("Grow Together")
                            .font(.system(size: 19, weight: .medium))
                            .foregroundStyle(.black.opacity(0.78))
                    }
                    .padding(.horizontal, 28)

                    NavigationLink {
                        LOGINScreen()
                    } label: {
                        Text("JOIN NOW")
                            .font(.system(size: 20, weight: .medium))
                            .tracking(0.8)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 58)
                            .background(
                                Capsule(style: .continuous)
                                    .fill(Color.black)
                            )
                            .shadow(color: .black.opacity(0.15), radius: 12, x: 0, y: 8)
                    }
                    .padding(.horizontal, 56)
                    .padding(.top, 38)
                    .padding(.bottom, max(geo.safeAreaInsets.bottom + 12, 34))
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
            }
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    NavigationStack {
        GetStartedView()
    }
}
