Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593190;
	b=OlM9AUseCbPQFv3bbsJTdxhdMEblvKqpY0UQeUOL3ryX//EC+cwcVpdLM0fykDr2kMQz
	 nPxo9cBVRcSYmhmPk02SMlou/CuxyGxb/puGOXBbMKCS0Rg1tlkwFS/iqjrfiS/m2A5qZ
	 CARuHz2ku1HXrl4gx3lKp7G4A+FIO8y7wSEj1X+NMVg5DbEwBydFZO8ZG5dqyf+zUdcep
	 /5+AM+dz4BiTKKfDf+GWqqC1ZLHrA+CxnfV/d5ui/sLJ27oOqGuxHdApCfQEoIajeRsHw
	 iW0av2VfD7H8uhs6NVeDZn1IOwsCT5loB4f46I/nSw5pvW+aAGF74ZWwv8kkOb83i7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ijRDiaFLtPJBccNVv0mb0GoC648RN2d006RP5CZnzPA=;
	b=QvQ93jfswqMfygMbWSToxEazm1ox4mTkIedoSeuooDKnbn4BzC0FgVVZo22fYHpQjpJ0
	 7UCWInIj3O32PVEb8EPXKUuCu16N1UMiSHxfxBQOBjnLa9U+JnBfjZNeZk0dialeRVOnA
	 5P3REjUuwPRI90T7GLDzPOAVN5XOliFDx4SnX0FtAt8oomdQNl22sMWHcfh5FZv3NdijN
	 zuhrYzXMB7bo3jXnqqtIM72sgKgpjJqI6svRCdkZl/yJuErznY4EMBLIzzVIglkFL9tau
	 2FLbWjRjoev26pHKElfpknuHJ+u6thPNhBykb2lsikkq/W4qTngCr0A+RZYR8s29HnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQTChI7B;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99442606A32D
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 11:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99442606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQTChI7B
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so2327779eec.1
        for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 03:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593189; x=1798197989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ijRDiaFLtPJBccNVv0mb0GoC648RN2d006RP5CZnzPA=;
        b=KQTChI7BqqYdvZXEBTrhSO4g38GSVEM0yJNJDQLIKX3ozFFN4YOb3cjQAMDZTbjzOR
         tDZFcaUkKEAHT8NrN2xp1SBNCDZ5BSvvCPD4o1XlRQI3dkwsRe1IRPnLzSRcLB4RmJfY
         tIwN5TFzuFVtY/S8vTN8Czci37xdnCWLMktoM35O4JsIWngRCjPG9ZBO4Bxl5icY/l0q
         mPH2QBPkEYo2E1aIDD1eFE7d4zUP/RBAI6ZHxdYD6M/lS74WhL68pcoInJ3jGFfrBfxx
         2fScxXtrlgejDXtS2AGee2ikjAWmSdeAnONePxMp8HemReZbaxQOLIlOeLaTrk+On0Re
         lKKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593189; x=1798197989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ijRDiaFLtPJBccNVv0mb0GoC648RN2d006RP5CZnzPA=;
        b=KNYYURA7rcLmlibH7Zfdc94BUnpS+Xb0iByPL6Boz/Eg0pnCESn0rs8aS997jJ5H/a
         AH05AJUxIaT3+swQZgwyAJ0GX/moiXIK5JKCrFutcl36gryW0leG0EXt+vTPljzPpyww
         3warEUecjQJseBqJhO/lrOEi4KlAapRccIn0hJfaS6HRmp417Nf+S4Qvo/5sclF9GZaj
         egE4UnuNo/XzcKrP67pb6j15HLZsxiiRN+xFDQbV44FqmpwhzyKZMpOcVmc1RCVlVZ+f
         hDeUsQqbbTsZpC7LUsxg8q9PRHlLWxd6cf1bBWnPUCyOqaGDqGim2K5C2pui5KG/NAAM
         aLyA==
X-Forwarded-Encrypted: i=1; AL+hErFmbJmJib6bXlAIXcAn1W2EdenMHN/o9GgWMulFjJpWj5Myvb5b/6B0i9Lpavr7u3vRLL+KVf8Lv8HyDjORUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7dbzG9JcP0xOAfj0gsZJiHNUz/3UHt4w5p5vAb8bcwjytQ/sy
	zyVgM6c/9dJYHSHxqkNSd2mmZv/nDeSPKUYpoj9dwMUpStoY8IxKm5KB
X-Gm-Gg: AZFdTZdpYJKhd/M2Kg5+FZg8G/sb1RlTY5PRQ150In4lSryBUgL+zn0HhfcD/1VWHpA
	+MmZSQt4BaJMNts/veCUbel9oUNQuaBe2qoFnlGMXB9dM20yBQE+NNgjuZCknr3V31vs4LiPtcL
	wosx0Yfxq45UBwvUHTNyC5PPDcDf1VtfDiKlx4hBzzLsTt7UqStUqEaTeD5wp+uIfG3sqHZwgRE
	a4HCnxRkJieigULrJ37wIJ+WYqz1j9JRbkQeSJnwZD48vyHjzlu1nSLbtBR1q9p9nLbTwaaF3IF
	0xj1Zy5QCin45wASU8cZvSKSZo6c+zxnpKjTXFzGvx3WFjmU4D4t1pL4hYu9WIW2iQxqC6XDb5E
	Xo0CQ4WY/xISRzC0sbnqXt09k6BJHjEmhrbdlN/IPhyvgMfZWX0h/D/GHT3qbVSqeX6hAHriuB6
	jzvZoPyZjhaAWIILP3eTxqLOMVDp9nUdfWXRKUlHAWsPAu3LtfbnqjgdJa99lTMfQB+V+heyJdB
	yTauZLEH0jV3Xxy3r5UhZSl0b0kraz5aX2kMd215JABPIhL1XrFcubihbEtSjVU5WrFNLZ1pm6J
	Xh1C0EgR49CoiUWVJnIVm5APADDpBul5oYJ4FWCCCM3JC2j0R9TwPe4udZyRyYVSJF5GoU5gNvk
	1+dT/Hg8Qaxk=
X-Received: by 2002:a05:7300:6d15:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a726168f2mr6433130eec.22.1797593188453;
        Fri, 18 Dec 2026 03:26:28 -0800 (PST)
Received: from localhost.localdomain ([2001:5a8:68e:7200:f589:bf99:10c:9259])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5e9da03bsm19326499eec.3.2026.12.18.03.26.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 03:26:27 -0800 (PST)
From: Kyle Stanfield <kylesonfon@gmail.com>
To: Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	rust-for-linux@vger.kernel.org
Cc: Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	Lyude Paul <lyude@redhat.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Kyle Stanfield <kylesonfon@gmail.com>
Subject: [PATCH] rust: sync: refcount: add documentation examples
Date: Fri, 18 Dec 2026 03:26:04 -0800
Message-ID: <20261218112604.73974-1-kylesonfon@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Refcount had no examples; add doctests covering all 6 public
methods: new, inc, dec, dec_and_test, as_atomic, and set.

Verified all 3 doctests pass with CONFIG_RUST_KERNEL_DOCTESTS=y,
CLIPPY=1, and rustdoc.

Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>
---
 rust/kernel/sync/refcount.rs | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/rust/kernel/sync/refcount.rs b/rust/kernel/sync/refcount.rs
index 23a5d201f..f059b07e0 100644
--- a/rust/kernel/sync/refcount.rs
+++ b/rust/kernel/sync/refcount.rs
@@ -18,6 +18,20 @@
 /// [`include/linux/refcount.h`](srctree/include/linux/refcount.h).
 ///
 /// Wraps the kernel's C `refcount_t`.
+///
+/// # Examples
+///
+/// ```
+/// use kernel::sync::Refcount;
+///
+/// let value = Refcount::new(1);
+/// value.inc();
+/// value.inc();
+///
+/// value.dec();
+/// assert!(!value.dec_and_test());
+/// assert!(value.dec_and_test());
+/// ```
 #[repr(transparent)]
 pub struct Refcount(Opaque<bindings::refcount_t>);
 
@@ -43,6 +57,16 @@ fn as_ptr(&self) -> *mut bindings::refcount_t {
     /// NOTE: Usage of this function is discouraged as it can circumvent the protections offered by
     /// `refcount.h`. If there is no way to achieve the result using APIs in `refcount.h`, then
     /// this function can be used. Otherwise consider adding a binding for the required API.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::sync::{atomic::Relaxed, Refcount};
+    ///
+    /// let value = Refcount::new(1);
+    /// value.inc();
+    /// assert_eq!(value.as_atomic().load(Relaxed), 2);
+    /// ```
     #[inline]
     pub fn as_atomic(&self) -> &Atomic<i32> {
         let ptr = self.0.get().cast();
@@ -53,6 +77,16 @@ pub fn as_atomic(&self) -> &Atomic<i32> {
     }
 
     /// Set a refcount's value.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::sync::Refcount;
+    ///
+    /// let value = Refcount::new(0);
+    /// value.set(1);
+    /// assert!(value.dec_and_test());
+    /// ```
     #[inline]
     pub fn set(&self, value: i32) {
         // SAFETY: `self.as_ptr()` is valid.
-- 
2.54.0 (Apple Git-157)

