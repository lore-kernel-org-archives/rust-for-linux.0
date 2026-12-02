Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238023;
	b=BGV8WeYsneLIyujTxCSq5VF+hmZ7qX8Ofa895yQ1ByKgbExMI8oMNshD5FVoF+//VkYx
	 qiomV6X9iPe59wxUk+gLpNlmBV50QiZq5ueIufRv3I9oopJX6UUIsh2PuC6VC9Box/WXi
	 G8IN7K7PO1ExAFyFzVRZ4qhQZ83wDtxyU6MGLYMMpf42YCUuO8wc38p6w+bDYeQX9OYhi
	 2ARVJisNHx8uKduKEdFOhWg0F3E9Gjt1dJ7ar5yzyTK0ntRHetRqmLaOdGW8as9jQfV9g
	 ezCJ4jJr7PVpubrDFl8e5EO/a6+p7s7F+prvZgDtJCBiVWdkoYVZGrB7NHYx1QxJ4Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238023;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0CWVVJXg+k1zf7bsbgA26MgTlxiXR9ZY2BKdnNEbJV8=;
	b=QOTRwlx8CU/ymyOUYmcNEiaC/8AIAsjbBTspzUASmJ3w4acRj//kAIvSkYM11lplYGxe
	 t54ynk4Du8OqDf8V6e1Dnzgv65ZSD8awiwPgakAyvrRW5Yp1ubXxSpIuw6wNErtUlBM1F
	 X69DdGBdgwwQmw+8lrxuPfSp14kvj5kumU9VbpQjzB8f8stepjmsiXeOA8A4n/YwkG+vF
	 j5e1MlXj1IretMFbze6wxVvSNSLFV9QGFpfBVm4mlBxGKRbmIxQ/z81snLtOpPoeaKYMT
	 JGEbXOvNtNASK7ZN0BiazDML18oDRpzDnIpLpkj0hElRyaKnOj0td93SgCtY8pmR6Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fwSnyL/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E37D606A689;
	Wed,  2 Dec 2026 19:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwSnyL/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08ED41F00893;
	Wed,  2 Dec 2026 19:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238022;
	bh=0CWVVJXg+k1zf7bsbgA26MgTlxiXR9ZY2BKdnNEbJV8=;
	h=From:Date:Subject:To:Cc;
	b=fwSnyL/rfxQ+2WIR/DkkFxCo+Te/Z66DI/yGpaHTc9zgGHM202usLZCHBxImMn1vS
	 iNrWT9YIFMXPG1XBt+9HEtmpkBFwCXtiAq7U3YpG7LGzf2wMPGdiD1z9Id8t+yZI0f
	 sItIWrYoUP9UprWOklb4qCSHhgOgrbh+ExKicQzlt8uE7Y8BZ44ARI13/OiNa6OMrH
	 DtS/gHR6tXBKlVwGV3oHZLDpgx3wEdSIGu19SFfE2mXRPYislNpADhWyikX01XK0Wo
	 ZXHsE+7qxwIpChy2NHazc6Za6ZDiZh+tcODuacpvxvEaZRi10e1XRfyv9g0lLIDCxp
	 Lkel28HdyK51A==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Wed, 02 Dec 2026 19:59:40 +0100
Subject: [PATCH v5] rust: alloc: add a ring buffer implementation
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ringbuffer-v5-1-ef9e43d8c76e@kernel.org>
X-B4-Tracking: v=1; b=H4sIAJtqEGsC/23NQQ7CIBCF4asY1mJgYLC48h7GBchQiaY1VBuN6
 d2lLtSqyzfJ98+ddZQTdWw1u7NMfepS25SB8xnb7V1TE0+hbAYCjACJPKem9pcYKXMNGtEa7Vw
 EVsApU0zXZ2yzLXufunObb892L8fr30wvueTWK7RLrJz0Zn2g3NBx0eaajZ0e3taIqYXR2hAF6
 MrKCn+selkpv6wq1mNYaoquCrvfv/rDgplYXaxQ6K22MYCyEzsMwwPKr5TVWQEAAA==
X-Change-ID: 20260215-ringbuffer-42455964aaf2
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Uladzislau Rezki <urezki@gmail.com>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=19319;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=TY9bTMVwjAyYOS3QPlpulJg9rwcmPdQMe4u9MgintaQ=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrEGqe6PugwvcsJdwGexOifexTnkLmdb48lqv0U
 RQKOlC0tgOJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxBqngAKCRD6UCkIqsW9
 0C9vD/0a+3MfUcYjqQdNjyyvVa/b8CS7Wq2DSC52LpDkgwIDthcZzljh6MlO/Xc/m+0/uq3jnvI
 vocyUZq/W64DYd0r0VThLxqixnvNUEUPWRrPfVW6P2uYKfAMMaWpQNuBCRUp5d8gGY5vVqTdOnl
 KAmV9c2drBf/Cpttsb6tiYqcuNo13RzfRK8DK+4AzAmh1cuv1k5Yq7JTjEUZip8qSI5cuS3PGbv
 TLn7otky7gBt5fnzEt3zZTAsFLur/WRwUBJIX/mwJpff+ZQ+/3xg+x5tzBuyV7ALL2sjKcskkK0
 ONEp1WIs0dhrrpzSLEJjLKqevqIvMe0B1nKq1DO9YCmw92//kT0LFxRKP6rVOkZC2K8a3GWYTF5
 KYb69TIOmASwKiXRdjty1slV0Yb6NhRoW/Bxb4M+f9xHfvwcUYM1DhoHgh22zlSxeNQzzbL9FQS
 h3vjcknUCVH8KaDgJHYCDmAP746DNKTAEbx5X4YniLgkJI75B8klYB9uh/mDXR9ZQ5WYcZ0IkSf
 Wd7yg/mZuzBplaLNmXUMhntG9FLL6qd6wdT9l9P7shZJIc1JINzk1r81nA3m6G2geoniO8rHNns
 Kx9FY6KftkvPunKwyCehmm7Wr/SuWvw8ofN/2exiymgzPgwcGdDCHVRZk77DE94VwEF5Nd2MSev
 4IE2byGnDLtHMOg==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

Add a fixed-capacity FIFO ring buffer. The implementation uses a circular
buffer with head and tail pointers, providing constant-time push and pop
operations.

The module includes a few tests covering basic operations, wrap-around
behavior, interleaved push/pop sequences, and edge cases such as
single-capacity buffers.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
Changes in v5:
- Add the `alloc:` prefix to the patch subject (Danilo).
- Populate `capacity + 1` slots in `RingBuffer::new` instead of
  `nodes.capacity()` slots, which is `usize::MAX` when `Option<T>` is
  zero-sized (Danilo).
- Guard the KUnit tests with `CONFIG_RUST_RINGBUFFER_KUNIT_TEST` (Danilo).
- Link to v4: https://msgid.link/20261126-ringbuffer-v4-1-035b949fd239@kernel.org

Changes in v4:
- Add an `// INVARIANT:` comment to `RingBuffer::new` and populate the
  slots before constructing the buffer (Sashiko, Miguel).
- Add `// INVARIANT:` comments to `push_head` and `pop_tail`.
- Describe slots as occupied and vacant instead of full and empty.
- Add a module-level example (Miguel).
- Add examples to `new`, `push_head` and `pop_tail` that show both the
  success and the failure path (Miguel).
- Use intra-doc links for `true` and `None` (Miguel).
- Link to v3: https://msgid.link/20261105-ringbuffer-v3-1-b5d74efa8dc6@kernel.org

Changes in v3:
- Lay out the imports vertically, as the coding guidelines require
  (Onur).
- Mark the trivial accessors `#[inline]` (Onur).
- Rebase on v7.4-rc1.
- Link to v2: https://msgid.link/20260605-ringbuffer-v2-1-99df02489185@kernel.org

Changes in v2:
- Move the module into `rust/kernel/alloc/`, next to `Vec` (Alice).
- Drop the redundant `size` field; use `nodes.len()` instead (Alice).
- Return `ENOMEM` when `capacity + 1` overflows `usize` instead of
  panicking inside `with_capacity` (Alice).
- Simplify the `head < tail` branch of `free_count` to `tail - head`
  (Alice).
- Remove the manual `Drop` impl; the backing `KVec` already drops the
  stored slots (Alice).
- Make `RingBuffer` generic over the backing allocator. Add
  `KRingBuffer`, `VRingBuffer` and `KVRingBuffer` aliases and re-export
  them from `kernel::alloc`. The constructor now takes an additional
  `Flags` argument (Daniel, Danilo).
- Link to v1: https://msgid.link/20260215-ringbuffer-v1-1-9b359758a1b6@kernel.org
---
 rust/kernel/Kconfig.test        |  10 +
 rust/kernel/alloc.rs            |   6 +
 rust/kernel/alloc/ringbuffer.rs | 453 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 469 insertions(+)

diff --git a/rust/kernel/Kconfig.test b/rust/kernel/Kconfig.test
index 3bf4194f28c7..5d9b5711e3bf 100644
--- a/rust/kernel/Kconfig.test
+++ b/rust/kernel/Kconfig.test
@@ -33,6 +33,16 @@ config RUST_KVEC_KUNIT_TEST
 
 	  If unsure, say N.
 
+config RUST_RINGBUFFER_KUNIT_TEST
+	bool "KUnit tests for the Rust ring buffer data structure" if !KUNIT_ALL_TESTS
+	default KUNIT_ALL_TESTS
+	help
+	  This option enables KUnit tests for the Rust ring buffer data
+	  structure. These are only for development and testing, not for
+	  regular kernel use cases.
+
+	  If unsure, say N.
+
 config RUST_BITMAP_KUNIT_TEST
 	bool "KUnit tests for Rust bitmap API" if !KUNIT_ALL_TESTS
 	default KUNIT_ALL_TESTS
diff --git a/rust/kernel/alloc.rs b/rust/kernel/alloc.rs
index 68d80f3fa6c8..c27eda267317 100644
--- a/rust/kernel/alloc.rs
+++ b/rust/kernel/alloc.rs
@@ -6,6 +6,7 @@
 pub mod kbox;
 pub mod kvec;
 pub mod layout;
+pub mod ringbuffer;
 
 pub use self::kbox::Box;
 pub use self::kbox::KBox;
@@ -18,6 +19,11 @@
 pub use self::kvec::VVec;
 pub use self::kvec::Vec;
 
+pub use self::ringbuffer::KRingBuffer;
+pub use self::ringbuffer::KVRingBuffer;
+pub use self::ringbuffer::RingBuffer;
+pub use self::ringbuffer::VRingBuffer;
+
 /// Indicates an allocation error.
 #[derive(Copy, Clone, PartialEq, Eq, Debug)]
 pub struct AllocError;
diff --git a/rust/kernel/alloc/ringbuffer.rs b/rust/kernel/alloc/ringbuffer.rs
new file mode 100644
index 000000000000..db0a56defec9
--- /dev/null
+++ b/rust/kernel/alloc/ringbuffer.rs
@@ -0,0 +1,453 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! A fixed-capacity FIFO ring buffer.
+//!
+//! This module provides [`RingBuffer`], a circular buffer implementation that
+//! supports efficient push and pop operations at opposite ends of the buffer.
+//!
+//! # Examples
+//!
+//! ```
+//! use kernel::alloc::KRingBuffer;
+//!
+//! let mut buffer = KRingBuffer::new(3, GFP_KERNEL)?;
+//!
+//! // Values are pushed to the head of the buffer until it is full.
+//! buffer.push_head(1)?;
+//! buffer.push_head(2)?;
+//! buffer.push_head(3)?;
+//! assert!(buffer.full());
+//! assert_eq!(buffer.push_head(4), Err(ENOSPC));
+//!
+//! // Values are popped from the tail of the buffer in FIFO order.
+//! assert_eq!(buffer.pop_tail(), Some(1));
+//! assert_eq!(buffer.pop_tail(), Some(2));
+//! assert_eq!(buffer.free_count(), 2);
+//!
+//! // The freed slots are reused, the buffer wraps around.
+//! buffer.push_head(4)?;
+//! buffer.push_head(5)?;
+//! assert_eq!(buffer.pop_tail(), Some(3));
+//! assert_eq!(buffer.pop_tail(), Some(4));
+//! assert_eq!(buffer.pop_tail(), Some(5));
+//! assert_eq!(buffer.pop_tail(), None);
+//! # Ok::<(), Error>(())
+//! ```
+
+use super::{
+    allocator::{
+        KVmalloc,
+        Kmalloc,
+        Vmalloc, //
+    },
+    Allocator,
+    Flags,
+    Vec, //
+};
+use kernel::prelude::*;
+
+/// A fixed-capacity FIFO ring buffer.
+///
+/// `RingBuffer` is a circular buffer that allows pushing elements to the head
+/// and popping elements from the tail in constant time. The buffer has a fixed
+/// capacity specified at construction time and will return an error if a push
+/// is attempted when full.
+///
+/// The backing storage is provided by the allocator `A`. Type aliases are
+/// provided for the common choices: [`KRingBuffer`], [`VRingBuffer`] and
+/// [`KVRingBuffer`].
+///
+/// # Invariants
+///
+/// - `self.head` points at the next vacant slot.
+/// - `self.tail` points at the last occupied slot, except if the buffer is
+///   empty.
+/// - The buffer is empty when `self.head == self.tail`.
+/// - The buffer will always have at least one vacant slot, even when full.
+pub struct RingBuffer<T, A: Allocator> {
+    nodes: Vec<Option<T>, A>,
+    head: usize,
+    tail: usize,
+}
+
+/// A [`RingBuffer`] backed by [`Kmalloc`].
+pub type KRingBuffer<T> = RingBuffer<T, Kmalloc>;
+
+/// A [`RingBuffer`] backed by [`Vmalloc`].
+pub type VRingBuffer<T> = RingBuffer<T, Vmalloc>;
+
+/// A [`RingBuffer`] backed by [`KVmalloc`].
+pub type KVRingBuffer<T> = RingBuffer<T, KVmalloc>;
+
+impl<T, A: Allocator> RingBuffer<T, A> {
+    /// Creates a new `RingBuffer` with the specified capacity.
+    ///
+    /// The buffer will be able to hold exactly `capacity` elements. Memory is
+    /// allocated during construction using `flags`.
+    ///
+    /// # Errors
+    ///
+    /// Returns an error if memory allocation fails.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::alloc::KRingBuffer;
+    ///
+    /// let buffer = KRingBuffer::<u32>::new(8, GFP_KERNEL)?;
+    /// assert_eq!(buffer.free_count(), 8);
+    ///
+    /// // The memory for a buffer of this capacity cannot be allocated.
+    /// assert!(KRingBuffer::<u32>::new(usize::MAX, GFP_KERNEL).is_err());
+    /// # Ok::<(), Error>(())
+    /// ```
+    pub fn new(capacity: usize, flags: Flags) -> Result<Self> {
+        let slots = capacity.checked_add(1).ok_or(ENOMEM)?;
+        let mut nodes = Vec::with_capacity(slots, flags)?;
+
+        for _ in 0..slots {
+            nodes.push_within_capacity(None)?;
+        }
+
+        // INVARIANT: `nodes` holds `slots >= 1` slots, all of which are vacant.
+        // Thus:
+        // - `head` points at a vacant slot.
+        // - `tail` need not point at an occupied slot, since the buffer is
+        //   empty.
+        // - The buffer is empty and `head == tail`.
+        // - The buffer has at least one vacant slot.
+        Ok(Self {
+            nodes,
+            head: 0,
+            tail: 0,
+        })
+    }
+
+    /// Returns [`true`] if the buffer is full.
+    ///
+    /// When the buffer is full, any call to [`push_head`] will return an error.
+    ///
+    /// [`push_head`]: Self::push_head
+    #[inline]
+    pub fn full(&self) -> bool {
+        (self.head + 1) % self.nodes.len() == self.tail
+    }
+
+    #[inline]
+    fn empty(&self) -> bool {
+        self.head == self.tail
+    }
+
+    /// Returns the number of available slots in the buffer.
+    ///
+    /// This is the number of elements that can be pushed before the buffer
+    /// becomes full.
+    #[inline]
+    pub fn free_count(&self) -> usize {
+        (if self.head >= self.tail {
+            self.nodes.len() - (self.head - self.tail)
+        } else {
+            self.tail - self.head
+        } - 1)
+    }
+
+    /// Pushes a value to the head of the buffer.
+    ///
+    /// # Errors
+    ///
+    /// Returns [`ENOSPC`] if the buffer is full.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::alloc::KRingBuffer;
+    ///
+    /// let mut buffer = KRingBuffer::new(1, GFP_KERNEL)?;
+    ///
+    /// assert_eq!(buffer.push_head(1), Ok(()));
+    ///
+    /// // The buffer is full, so the value is rejected.
+    /// assert_eq!(buffer.push_head(2), Err(ENOSPC));
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    pub fn push_head(&mut self, value: T) -> Result {
+        if self.full() {
+            return Err(ENOSPC);
+        }
+
+        self.nodes[self.head] = Some(value);
+
+        // INVARIANT: The occupied slots are now the ones from `tail` up to and
+        // including the slot at `head`, which now holds `value`. The buffer was
+        // not full, so the slot after `head` is not `tail` and is thus vacant.
+        // After advancing `head` to that slot:
+        // - `head` points at the next vacant slot.
+        // - `tail` points at the last occupied slot. If the buffer was empty,
+        //   that is the slot that now holds `value`.
+        // - The buffer is not empty and `head != tail`.
+        // - The buffer has at least one vacant slot, the one at `head`.
+        self.head = (self.head + 1) % self.nodes.len();
+
+        Ok(())
+    }
+
+    /// Pops and returns the value at the tail of the buffer.
+    ///
+    /// Returns [`None`] if the buffer is empty. Values are returned in FIFO
+    /// order, i.e., the oldest value is returned first.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::alloc::KRingBuffer;
+    ///
+    /// let mut buffer = KRingBuffer::new(2, GFP_KERNEL)?;
+    /// buffer.push_head(1)?;
+    /// buffer.push_head(2)?;
+    ///
+    /// assert_eq!(buffer.pop_tail(), Some(1));
+    /// assert_eq!(buffer.pop_tail(), Some(2));
+    ///
+    /// // The buffer is empty, so there is no value to return.
+    /// assert_eq!(buffer.pop_tail(), None);
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    pub fn pop_tail(&mut self) -> Option<T> {
+        if self.empty() {
+            return None;
+        }
+
+        let value = self.nodes[self.tail].take();
+
+        // INVARIANT: The buffer was not empty, so the slot at `tail` was
+        // occupied. It is now vacant, and the remaining occupied slots are the
+        // ones from the slot after `tail` up to, but not including, the slot at
+        // `head`. After advancing `tail` to the slot after it:
+        // - `head` points at the next vacant slot, since `head` is unchanged
+        //   and no slot became occupied.
+        // - `tail` points at the last occupied slot, unless no occupied slots
+        //   remain.
+        // - No occupied slots remain exactly when `tail` reached `head`, so the
+        //   buffer is empty when `head == tail`.
+        // - The buffer has at least one vacant slot, the one at `head`.
+        self.tail = (self.tail + 1) % self.nodes.len();
+        value
+    }
+}
+
+#[cfg(CONFIG_RUST_RINGBUFFER_KUNIT_TEST)]
+#[kunit_tests(rust_kernel_ringbuffer)]
+mod tests {
+    use super::*;
+
+    #[test]
+    fn test_new_buffer_is_empty() {
+        let buffer: KRingBuffer<i32> =
+            KRingBuffer::new(5, GFP_KERNEL).expect("Failed to create buffer");
+        assert!(!buffer.full());
+        assert!(buffer.empty());
+    }
+
+    #[test]
+    fn test_new_buffer_has_correct_capacity() {
+        let capacity = 10;
+        let buffer: KRingBuffer<i32> =
+            KRingBuffer::new(capacity, GFP_KERNEL).expect("Failed to create buffer");
+        assert_eq!(buffer.free_count(), capacity);
+    }
+
+    #[test]
+    fn test_push_single_element() {
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(5, GFP_KERNEL).expect("Failed to create buffer");
+        assert!(buffer.push_head(42).is_ok());
+        assert!(!buffer.empty());
+        assert!(!buffer.full());
+    }
+
+    #[test]
+    fn test_push_and_pop_single_element() {
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(5, GFP_KERNEL).expect("Failed to create buffer");
+        buffer.push_head(42).expect("Failed to push");
+        let value = buffer.pop_tail();
+        assert_eq!(value, Some(42));
+        assert!(buffer.empty());
+    }
+
+    #[test]
+    fn test_push_and_pop_multiple_elements() {
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(5, GFP_KERNEL).expect("Failed to create buffer");
+
+        for i in 0..5 {
+            buffer.push_head(i).expect("Failed to push");
+        }
+
+        for i in 0..5 {
+            assert_eq!(buffer.pop_tail(), Some(i));
+        }
+
+        assert!(buffer.empty());
+    }
+
+    #[test]
+    fn test_pop_from_empty_buffer() {
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(5, GFP_KERNEL).expect("Failed to create buffer");
+        assert_eq!(buffer.pop_tail(), None);
+    }
+
+    #[test]
+    fn test_buffer_full() {
+        let capacity = 3;
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(capacity, GFP_KERNEL).expect("Failed to create buffer");
+
+        for i in 0..capacity {
+            assert!(buffer.push_head(i as i32).is_ok());
+        }
+
+        assert!(buffer.full());
+        assert_eq!(buffer.free_count(), 0);
+    }
+
+    #[test]
+    fn test_push_to_full_buffer_fails() {
+        let capacity = 3;
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(capacity, GFP_KERNEL).expect("Failed to create buffer");
+
+        for i in 0..capacity {
+            buffer.push_head(i as i32).expect("Failed to push");
+        }
+
+        assert!(buffer.full());
+        assert!(buffer.push_head(999).is_err());
+    }
+
+    #[test]
+    fn test_free_count_decreases_on_push() {
+        let capacity = 5;
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(capacity, GFP_KERNEL).expect("Failed to create buffer");
+
+        assert_eq!(buffer.free_count(), capacity);
+
+        for i in 0..capacity {
+            buffer.push_head(i as i32).expect("Failed to push");
+            assert_eq!(buffer.free_count(), capacity - i - 1);
+        }
+    }
+
+    #[test]
+    fn test_free_count_increases_on_pop() {
+        let capacity = 5;
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(capacity, GFP_KERNEL).expect("Failed to create buffer");
+
+        for i in 0..capacity {
+            buffer.push_head(i as i32).expect("Failed to push");
+        }
+
+        assert_eq!(buffer.free_count(), 0);
+
+        for i in 1..=capacity {
+            buffer.pop_tail();
+            assert_eq!(buffer.free_count(), i);
+        }
+    }
+
+    #[test]
+    fn test_wrap_around_behavior() {
+        let capacity = 3;
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(capacity, GFP_KERNEL).expect("Failed to create buffer");
+
+        // Fill the buffer.
+        for i in 0..capacity {
+            buffer.push_head(i as i32).expect("Failed to push");
+        }
+
+        // Pop two elements.
+        assert_eq!(buffer.pop_tail(), Some(0));
+        assert_eq!(buffer.pop_tail(), Some(1));
+
+        // Push two more (should wrap around).
+        buffer.push_head(10).expect("Failed to push");
+        buffer.push_head(11).expect("Failed to push");
+
+        // Verify order.
+        assert_eq!(buffer.pop_tail(), Some(2));
+        assert_eq!(buffer.pop_tail(), Some(10));
+        assert_eq!(buffer.pop_tail(), Some(11));
+        assert!(buffer.empty());
+    }
+
+    #[test]
+    fn test_fifo_order() {
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(10, GFP_KERNEL).expect("Failed to create buffer");
+
+        let values = [1, 2, 3, 4, 5];
+        for &value in &values {
+            buffer.push_head(value).expect("Failed to push");
+        }
+
+        for &expected in &values {
+            assert_eq!(buffer.pop_tail(), Some(expected));
+        }
+    }
+
+    #[test]
+    fn test_interleaved_push_pop() {
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(5, GFP_KERNEL).expect("Failed to create buffer");
+
+        buffer.push_head(1).expect("Failed to push");
+        buffer.push_head(2).expect("Failed to push");
+        assert_eq!(buffer.pop_tail(), Some(1));
+
+        buffer.push_head(3).expect("Failed to push");
+        assert_eq!(buffer.pop_tail(), Some(2));
+        assert_eq!(buffer.pop_tail(), Some(3));
+
+        assert!(buffer.empty());
+    }
+
+    #[test]
+    fn test_buffer_state_after_fill_and_drain() {
+        let capacity = 4;
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(capacity, GFP_KERNEL).expect("Failed to create buffer");
+
+        // Fill and drain twice.
+        for _ in 0..2 {
+            for i in 0..capacity {
+                buffer.push_head(i as i32).expect("Failed to push");
+            }
+            assert!(buffer.full());
+
+            for _ in 0..capacity {
+                buffer.pop_tail();
+            }
+            assert!(buffer.empty());
+        }
+    }
+
+    #[test]
+    fn test_single_capacity_buffer() {
+        let mut buffer: KRingBuffer<i32> =
+            KRingBuffer::new(1, GFP_KERNEL).expect("Failed to create buffer");
+
+        assert_eq!(buffer.free_count(), 1);
+        buffer.push_head(42).expect("Failed to push");
+        assert!(buffer.full());
+        assert_eq!(buffer.free_count(), 0);
+
+        assert_eq!(buffer.pop_tail(), Some(42));
+        assert!(buffer.empty());
+    }
+}

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260215-ringbuffer-42455964aaf2

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>


