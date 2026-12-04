Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378713;
	b=jUq6/nMqc03i/L1znkDQ1I/YUhyW4qtnXLfxqYiE/ZVPTeD1XGLWDZIGrL+4FPTW18Yd
	 2y4cgQlL3F9qgPqr0L+QwvVL/Di4+2LRZVzBu5oKXa9k/P6tsIiZ6Y3kFp1ZZ66UI66Tf
	 17GYjUamqr9MZy/Ofm+cPFgtgAsIfNOQGahyFXhC/OGFqKDcy49tn1VXXlzmTTOzETbeV
	 vejZRwPM7uHTZMs/QkKnS8ONF8N7uia0YE3n7nXi4Bs9PGKBURdCAe6Z+UPocuVvEup8F
	 qze9N/vLHyB3NdRxk9TyIfyrDcTwuzNlr+foTF64Fb6mA9xoFfG5ofoDBcSmdEeBtog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378713;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gHzKSH2f487Sn3YH/tLOKdMqYAqLOYkdYB+M6KfqK4o=;
	b=Vi7VFY7E/8S/Zggbu4qV1Ipqdx+iBv76H+Q3SFUTkMW3hbA4zmJp0cCYGhJF0Laar3tf
	 QZ/nafNEbNl0zB2y3BxJlggzkR5RhE16/0jdUB+sJjv0Nsl1uCqQQtWu9Xvuib21tfKPC
	 A1adn01dpBV8v/iq/G4uOrEUZQN44/j3AoocksXJ/TcoVRMRaaj80dKEVR1ZviWoN/qy3
	 t2oh2Qqaf2+6ExTiBhwUmo80FkixWJA6an/uLI6xjwLgNRtUAvpc4pbIvNozFkEcAPvSW
	 jqxnpVKIbolacAVLF41lTxqZ04L9X+a89RbmcFwL8od3rNP/MbzJmNyPxfsj79LM6DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=BLDU61ax;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b="HNf8/S5f";
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8930C606A32D
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 10:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8930C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=BLDU61ax;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=HNf8/S5f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796378708; x=1796983508;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:references:in-reply-to:message-id:date:
	 subject:cc:to:from:from;
	bh=gHzKSH2f487Sn3YH/tLOKdMqYAqLOYkdYB+M6KfqK4o=;
	b=BLDU61axyaL/EI8MYbdIS7KfrswqSh4MQB5lAvLVDeZv8jOFaC3ozRMgm1KWcvTP4Jc7EgySCNxvZ
	 wZ9KzlWqsFs7CSxjWmZLsauaEQ7DrcoXV9cn8zKiYeM3ZLzj9HaLS3gAiesN7ud9+FFtbzx7KXRNST
	 hAEs+DAyQpMl49XeRCXRW4ZJNpCar9g/m6EYg0ADq4tv6vrqjhMIvRxYI1YIJjmgl2XmDiotB9w4Bn
	 ZwUX9egK+JTbiEpA9jtrSV1DJQTYZ+up2dEPHBSD5GWn8hqKcbJ9Us0HPdGBGRH9GAK4HlmoDhPE7S
	 nbVqiPHeUa34xIMJFldydxQR0DOGMfA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796378708; x=1796983508;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:references:in-reply-to:message-id:date:
	 subject:cc:to:from:from;
	bh=gHzKSH2f487Sn3YH/tLOKdMqYAqLOYkdYB+M6KfqK4o=;
	b=HNf8/S5fJAPXuuLS5HTOcUf52bc5papUr+Wl0KTVUxuGomW5biF99VMx8NdGscfigznkPzkOnyzDd
	 1sIdyyWBQ==
X-HalOne-ID: 2e162951-efca-11f1-8cd6-bf243b326965
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-114.cust.tele2.se [90.129.126.114])
	by mailrelay2.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id 2e162951-efca-11f1-8cd6-bf243b326965;
	Fri, 04 Dec 2026 10:05:07 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Yury Norov <yury.norov@gmail.com>
Cc: Burak Emir <burak.emir@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vitaly Wool <vitaly.wool@konsulko.se>,
	Igor Belousov <igor.b@beldev.am>,
	"Claude Opus 5 . 5" <noreply@anthropic.com>
Subject: [PATCH v2 1/2] rust: bitmap: add BitArray
Date: Fri,  4 Dec 2026 11:04:28 +0100
Message-ID: <20261204100429.228456-2-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204100429.228456-1-vitaly.wool@konsulko.se>
References: <20261204100429.228456-1-vitaly.wool@konsulko.se>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A `BitmapVec` keeps up to `usize::BITS` bits inline and allocates its
storage with `bitmap_zalloc()` beyond that. A bitmap embedded in a
structure that is allocated anyway, with a length known at compile
time, then needs a second allocation and a pointer to follow, or
`unsafe` code that wraps an array with `Bitmap::from_raw()`.

Add `BitArray`, an owned bitmap stored inline, which never allocates
and dereferences to `Bitmap` like `BitmapVec`. Like `DECLARE_BITMAP()`
in C, it is declared by its number of bits, with `bit_array!(nbits)`,
and the number of words that store them is computed with
`bits_to_longs()`, the equivalent of `BITS_TO_LONGS()`, so users don't
depend on the size of `usize`.

The type has the number of words as a second const parameter because
computing it from the first needs `generic_const_exprs`; `new()` checks
at compile time that it matches the number of bits.

Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>
Tested-by: Igor Belousov <igor.b@beldev.am>
Assisted-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 rust/kernel/bitmap.rs | 129 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 129 insertions(+)

diff --git a/rust/kernel/bitmap.rs b/rust/kernel/bitmap.rs
index 610d565535cc..35b1f542830d 100644
--- a/rust/kernel/bitmap.rs
+++ b/rust/kernel/bitmap.rs
@@ -320,6 +320,135 @@ pub fn fill_random(&mut self) {
     }
 }
 
+/// Returns the number of `usize` words needed to hold `nbits` bits.
+///
+/// This is the Rust equivalent of the C `BITS_TO_LONGS()` macro.
+#[inline]
+pub const fn bits_to_longs(nbits: usize) -> usize {
+    nbits.div_ceil(usize::BITS as usize)
+}
+
+/// Declares the type of a [`BitArray`] of `$nbits` bits.
+///
+/// This is the Rust equivalent of the C `DECLARE_BITMAP()` macro: the bitmap is declared by its
+/// number of bits, and the number of words that store them is computed with [`bits_to_longs`].
+///
+/// # Examples
+///
+/// ```
+/// use kernel::bitmap::{bit_array, BitArray};
+///
+/// struct Foo {
+///     map: bit_array!(100),
+/// }
+///
+/// let foo = Foo {
+///     map: BitArray::new(),
+/// };
+/// assert_eq!(100, foo.map.len());
+/// ```
+#[macro_export]
+macro_rules! bit_array {
+    ($nbits:expr) => {
+        $crate::bitmap::BitArray<{ $nbits }, { $crate::bitmap::bits_to_longs($nbits) }>
+    };
+}
+pub use crate::bit_array;
+
+/// An owned bitmap of `NBITS` bits, stored inline in `LONGS` words.
+///
+/// Unlike [`BitmapVec`], it never allocates, so it suits bitmaps whose length is known at compile
+/// time and that are embedded in other structures. See [`Bitmap`] for available methods.
+///
+/// Declare it with [`bit_array!`], which takes the number of bits only and computes `LONGS`,
+/// rather than by naming `LONGS`, which depends on the size of `usize`.
+///
+/// # Examples
+///
+/// ```
+/// use kernel::bitmap::{bit_array, BitArray};
+///
+/// let mut b: bit_array!(100) = BitArray::new();
+///
+/// assert_eq!(100, b.len());
+/// b.set_bit(3);
+/// b.set_bit(99);
+/// assert_eq!(Some(3), b.next_bit(0));
+/// assert_eq!(Some(99), b.next_bit(4));
+/// assert_eq!(Some(99), b.last_bit());
+///
+/// b.clear_all();
+/// assert_eq!(None, b.next_bit(0));
+/// ```
+///
+/// # Invariants
+///
+/// `LONGS` is `bits_to_longs(NBITS)` and `NBITS` is at most [`BitmapVec::MAX_LEN`]; both are
+/// checked at compile time by [`BitArray::new`].
+pub struct BitArray<const NBITS: usize, const LONGS: usize> {
+    /// Storage of the bitmap.
+    words: [usize; LONGS],
+}
+
+impl<const NBITS: usize, const LONGS: usize> BitArray<NBITS, LONGS> {
+    /// Constructs a new [`BitArray`] with all bits clear.
+    ///
+    /// Fails to build if `LONGS` is not `bits_to_longs(NBITS)`, or if `NBITS` is greater than
+    /// [`BitmapVec::MAX_LEN`].
+    #[inline]
+    pub const fn new() -> Self {
+        const {
+            assert!(
+                LONGS == bits_to_longs(NBITS),
+                "LONGS must be bits_to_longs(NBITS); use bit_array!()"
+            );
+            assert!(NBITS <= BitmapVec::MAX_LEN, "NBITS is greater than MAX_LEN");
+        }
+        // INVARIANT: Checked above.
+        Self { words: [0; LONGS] }
+    }
+
+    /// Returns length of this [`BitArray`].
+    #[allow(clippy::len_without_is_empty)]
+    #[inline]
+    pub const fn len(&self) -> usize {
+        NBITS
+    }
+
+    /// Clears all bits of this [`BitArray`].
+    #[inline]
+    pub fn clear_all(&mut self) {
+        self.words = [0; LONGS];
+    }
+}
+
+impl<const NBITS: usize, const LONGS: usize> Default for BitArray<NBITS, LONGS> {
+    #[inline]
+    fn default() -> Self {
+        Self::new()
+    }
+}
+
+impl<const NBITS: usize, const LONGS: usize> core::ops::Deref for BitArray<NBITS, LONGS> {
+    type Target = Bitmap;
+
+    #[inline]
+    fn deref(&self) -> &Bitmap {
+        // SAFETY: `self.words` is an initialized array of `bits_to_longs(NBITS)` words, so it
+        // holds `NBITS` bits, `NBITS <= MAX_LEN` by the type invariants, and the array lives as
+        // long as the returned shared borrow of `self`.
+        unsafe { Bitmap::from_raw(self.words.as_ptr(), NBITS) }
+    }
+}
+
+impl<const NBITS: usize, const LONGS: usize> core::ops::DerefMut for BitArray<NBITS, LONGS> {
+    #[inline]
+    fn deref_mut(&mut self) -> &mut Bitmap {
+        // SAFETY: As in `deref`, and the returned borrow of `self` is exclusive.
+        unsafe { Bitmap::from_raw_mut(self.words.as_mut_ptr(), NBITS) }
+    }
+}
+
 impl Bitmap {
     /// Set bit with index `index`.
     ///
-- 
2.39.5

