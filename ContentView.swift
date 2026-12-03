import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem { Label("ภาพรวม", systemImage: "gauge.with.dots.needle.67percent") }
            BINEditorView()
                .tabItem { Label("BIN Editor", systemImage: "doc.text.magnifyingglass") }
            LockedMapView(title: "Fuel Map", subtitle: "ตารางจ่ายน้ำมัน")
                .tabItem { Label("Fuel", systemImage: "tablecells") }
            LockedMapView(title: "Ignition Map", subtitle: "ตารางองศาไฟ")
                .tabItem { Label("Ignition", systemImage: "bolt.fill") }
        }
        .tint(Color(red: 0.20, green: 0.84, blue: 0.67))
    }
}

struct DashboardView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("MOTO ECU TUNER")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .tracking(2)
                            .foregroundStyle(.mint)
                        Text("ECU WORKSPACE")
                            .font(.largeTitle.bold())
                        Text("เครื่องมือจัดการไฟล์ ECU สำหรับ iPhone")
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("TARGET VEHICLE").font(.caption.bold()).foregroundStyle(.secondary)
                        Text("Honda Wave 125i LED · 2023").font(.title3.bold())
                        Text("ECU เป้าหมาย: 38770-K3F-T01 — รอยืนยันจากไฟล์จริง")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                    .padding().frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 16))

                    HStack(spacing: 12) {
                        statusCard("ECU CONNECTION", "ยังไม่เชื่อมต่อ", icon: "cable.connector")
                        statusCard("BIN FILE", "ยังไม่มีไฟล์", icon: "doc")
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        Label("เริ่มจากไฟล์ BIN", systemImage: "folder")
                            .font(.headline)
                        Text("เปิดไฟล์จากแอป Files เพื่อดูข้อมูล Hex และบันทึกสำเนาที่แก้ไขแล้ว")
                            .foregroundStyle(.secondary)
                        Text("การเชื่อมต่อ USB และการเขียน ECU จริงยังไม่เปิดใช้งาน")
                            .font(.caption).foregroundStyle(.orange)
                    }
                    .padding().frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 16))
                    Text("เวอร์ชันทดสอบ: ยังไม่มีการถอดรหัส Fuel / Ignition Map หรือ checksum")
                        .font(.footnote).foregroundStyle(.secondary)
                }
                .padding()
            }
            .navigationBarHidden(true)
        }
    }

    private func statusCard(_ title: String, _ value: String, icon: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon).foregroundStyle(.mint)
            Text(title).font(.caption2).foregroundStyle(.secondary)
            Text(value).font(.subheadline.bold())
        }
        .frame(maxWidth: .infinity, minHeight: 88, alignment: .leading)
        .padding()
        .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 14))
    }
}

struct LockedMapView: View {
    let title: String
    let subtitle: String
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 14) {
                Text(title).font(.largeTitle.bold())
                Text(subtitle).foregroundStyle(.secondary)
                Image(systemName: "tablecells")
                    .font(.system(size: 42)).foregroundStyle(.mint)
                    .frame(maxWidth: .infinity).padding(24)
                Text("ยังไม่เปิดให้แก้ไข")
                    .font(.headline)
                Text("ต้องระบุตำแหน่งข้อมูล ขนาดตาราง หน่วย สูตรแปลงค่า และ checksum จากไฟล์ ECU ที่ยืนยันแล้วก่อน เพื่อป้องกันการตีความผิดและความเสียหายต่อเครื่องยนต์")
                    .foregroundStyle(.secondary)
                Spacer()
            }
            .padding()
            .navigationTitle(title)
        }
    }
}
