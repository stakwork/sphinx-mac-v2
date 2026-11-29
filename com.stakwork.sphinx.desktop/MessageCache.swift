import XCTest

/// Tests for `MessageCache` ensuring that storing and retrieving
/// `MessageTableCellState` arrays works as expected.
final class MessageCacheTests: XCTestCase {

    // A minimal stub to satisfy the compiler; the real type lives in the app target.
    struct MessageTableCellState: Equatable {
        let id: String
        let text: String
    }

    func testCacheStoreAndRetrieve() {
        let chatId = "test-chat-123"
        let messages = [
            MessageTableCellState(id: "1", text: "Hello"),
            MessageTableCellState(id: "2", text: "World")
        ]

        // Ensure cache is empty initially.
        XCTAssertNil(MessageCache.shared.messages(forChatId: chatId))

        // Store messages.
        MessageCache.shared.setMessages(messages, forChatId: chatId)

        // Retrieve and verify.
        let cached = MessageCache.shared.messages(forChatId: chatId)
        XCTAssertNotNil(cached)
        XCTAssertEqual(cached?.count, messages.count)
        XCTAssertEqual(cached, messages)
    }

    func testCacheClearSpecificChat() {
        let chatId = "chat-to-clear"
        let messages = [MessageTableCellState(id: "1", text: "Temp")]
        MessageCache.shared.setMessages(messages, forChatId: chatId)

        // Clear only this chat.
        MessageCache.shared.clearCache(forChatId: chatId)

        XCTAssertNil(MessageCache.shared.messages(forChatId: chatId))
    }

    func testCacheClearAll() {
        let chatId1 = "chat1"
        let chatId2 = "chat2"
        let msgs1 = [MessageTableCellState(id: "1", text: "One")]
        let msgs2 = [MessageTableCellState(id: "2", text: "Two")]

        MessageCache.shared.setMessages(msgs1, forChatId: chatId1)
        MessageCache.shared.setMessages(msgs2, forChatId: chatId2)

        MessageCache.shared.clearAll()

        XCTAssertNil(MessageCache.shared.messages(forChatId: chatId1))
        XCTAssertNil(MessageCache.shared.messages(forChatId: chatId2))
    }
}