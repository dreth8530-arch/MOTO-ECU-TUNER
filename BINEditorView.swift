import SwiftUI
import UniformTypeIdentifiers

struct BINEditorView: View {
    @State private var data = Data()
    @State private var fileName = "ยังไม่มีไฟล์"
    @State private var showImporter = false
    @State private var showExporter = false
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("BIN Editor").font(.largeTitle.bold())
                    Text(fileName).font(.caption).foregroundStyle(.secondary)
                    Text(data.isEmpty ? "ยังไม่ได้เลือกไฟล์" : "\(data.count.formatted()) bytes · \((Double(data.count) / 1024).formatted(.number.precision(.fractionLength(2)))) KB")
                        .font(.caption).foregroundStyle(.mint)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                HStack {
                    Button { showImporter = true } label: {
                        Label("เปิดไฟล์ BIN", systemImage: "folder")
                    }
                    .buttonStyle(.borderedProminent)
                    Button { showExporter = true } label: {
                        Label("บันทึกสำเนา", systemImage: "square.and.arrow.down")
                    }
                    .buttonStyle(.bordered)
                    .disabled(data.isEmpty)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                if data.isEmpty {
                    ContentUnavailableView("ไม่มีไฟล์", systemImage: "doc.questionmark", description: Text("เลือกไฟล์ .bin จากแอป Files"))
                    Spacer()
                } else {
                    List {
                        ForEach(0..<min((data.count + 15) / 16, 256), id: \.self) { row in
                            HStack(alignment: .top, spacing: 10) {
                                Text(String(format: "%08X", row * 16))
                                    .font(.system(.caption2, design: .monospaced))
                                    .foregroundStyle(.secondary)
                                Text((0..<16).compactMap { col -> String? in
                                    let index = row * 16 + col
                                    guard index < data.count else { return nil }
                                    return String(format: "%02X", data[index])
                                }.joined(separator: " "))
                                .font(.system(.caption2, design: .monospaced))
                                .textSelection(.enabled)
                            }
                            .listRowBackground(Color.white.opacity(0.035))
                        }
                        if data.count > 256 * 16 {
                            Text("แสดง 256 แถวแรกในรุ่นต้นแบบ")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }
                    .listStyle(.plain)
                }

                Text("รุ่นนี้แสดง Hex แบบอ่านอย่างเดียวก่อน ยังไม่แก้ไบต์และไม่เขียนลง ECU")
                    .font(.caption2).foregroundStyle(.orange)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding()
            .navigationBarHidden(true)
            .fileImporter(isPresented: $showImporter, allowedContentTypes: [.data], allowsMultipleSelection: false) { result in
                do {
                    guard let url = try result.get().first else { return }
                    let access = url.startAccessingSecurityScopedResource()
                    defer { if access { url.stopAccessingSecurityScopedResource() } }
                    data = try Data(contentsOf: url)
                    fileName = url.lastPathComponent
                } catch {
                    errorMessage = error.localizedDescription
                }
            }
            .fileExporter(isPresented: $showExporter, document: BINDocument(data: data), contentType: .data, defaultFilename: outputName) { result in
                if case .failure(let error) = result { errorMessage = error.localizedDescription }
            }
            .alert("เกิดข้อผิดพลาด", isPresented: Binding(get: { errorMessage != nil }, set: { if !$0 { errorMessage = nil } })) {
                Button("ตกลง", role: .cancel) { errorMessage = nil }
            } message: {
                Text(errorMessage ?? "")
            }
        }
    }

    private var outputName: String {
        let base = (fileName as NSString).deletingPathExtension
        return (base.isEmpty ? "ecu" : base) + "_copy"
    }
}

struct BINDocument: FileDocument {
    static var readableContentTypes: [UTType] { [.data] }
    var data: Data
    init(data: Data = Data()) { self.data = data }
    init(configuration: ReadConfiguration) throws {
        data = configuration.file.regularFileContents ?? Data()
    }
    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        FileWrapper(regularFileWithContents: data)
    }
}
