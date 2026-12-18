Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554414;
	b=ftY3hkiQWz+/o/KYu8rIOohRVXRUB8kHJCZG/z7b/xQ3cJxwJEqk4q2UrZHkzysov1Y9
	 ofDR/BJ63nJtLM0QqKR0CesJxKzIVVTvSRotCSpZSrRh/umbEksyTViar0hHfoEtSIokc
	 taV9IGx0CEwOCkCtJA5e1AyCMM5rmQFNH5nxSl952lAGPo1kyFhqBurY+19QkXuh7JSyM
	 I/AWaKYH+7TYFjyqePA8Ytoavxep1uE5y1UJxd2Kgw0ZaE3QG7ktqGU+XycRVGFgsLfk8
	 riSCcTd0w+81QTh8zFqTUD5jvD/3xEi+AiWI7U0pueu3EvxJLbbLDzusJj81IpsQ72g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xDcQfO+CSziT+/BFh8DxHKElvmYeQJF1DH0J3x7lYTA=;
	b=CsXCBzDdXt7FlJSgogdRoGriyC+K01aEmUsmpgBVxEXTU5sHSSEhL7L0YZrYe04rbNcM
	 tBhLIyeTz1ApYBotCuQ9360XQ41SNKd1klhskKVpphhnxJze3G2cWq4GCY917zEppvfxN
	 Pmo8Su0JIqir64iOMEHq4thCUvql90ep8HW9McKRbKaNW8ril7xeh+zuZps/tvZakT0T7
	 G/caLI2FDOhDDY2+gk6UdXriLKVBKHfKTy4F6I/qrELWRwj3FOrD+JB0L2goi0MZMmxBU
	 Puf/EdSlf+q/MbKPuixfmO5N1erTEYFCaVNY4A3lDeiYi7OQ04SS3jdjzXwv9S4qDSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFPL4JGR;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D855606A329
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 00:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D855606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFPL4JGR
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1829629c88.1
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 16:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554412; x=1798159212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xDcQfO+CSziT+/BFh8DxHKElvmYeQJF1DH0J3x7lYTA=;
        b=wFPL4JGRV//kSGtN0Ef5PqTvUNwkB6CgeP6a9m48Wg5X4Rq+AXpTXiFCMcqpgGF4uL
         oRg8BRLd4Z7dhnBNH14d/a08RCRR2gOh1rc2nSrIZZ/UMCE7qr/4JjniIb64qkuwiY6a
         MbWkl0GulQgPrY6Ef9gkMhAbUeR6NnQlr2ig/yqbd5MDj8N+KoPnXMPn6vPuOk7SwgCM
         HwRJHOMbTT3bqTQMKOldxpp/kqVsVbH83Afp2yqX3JmBUy/yw8ZjkOwdiXApmv1OwiE4
         4awjBgW7zuTe8b5VakCUerOLlb8FIZPO2tRNE6kac3kzhKMUft+A3p3mGZaY/22XUdp0
         f9dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554412; x=1798159212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDcQfO+CSziT+/BFh8DxHKElvmYeQJF1DH0J3x7lYTA=;
        b=lz80vqwnMMl1x/8UhDEJIWKSQtGEIZMxMj3CC8bg3FzRyCleTjDnnPJKsTA7MdPUNh
         mw/T3TyWv09JWnZuxt7eRbjYi2GXYkbFbfQh1obNZX0hmjN5Qwox2T2m8nTgGodOCQ+O
         La/6/zjY2MGgU0/A9MHXW8BkjrWmQYbgUWlGnq8pooc1dtN3rZYYzg8YegQJrTkgHBqb
         r4sdN5mHOfrgQSqLxbATvLT2tHiJnvZOiMNrsFxYEWIxQBcz7xwNNoZZl3oMJoLIO5rx
         PVRt9hyBZLSST6fJiPjbZ/z4wpo9wg42/f7YQcedp3wAFUPGHgt0dnisIq2pWoJm+hdY
         shqw==
X-Forwarded-Encrypted: i=1; AL+hErHhVUhRBkLKXGKgtv9EDZ3NxJXcwBa0Yk2Av4nqmmYdauLBq6ZZbAMBjqwRMJlGybrU+yd23oiLdC2MEEqnFg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG1MVMaddKrYV2G0AUoRGyCa/S5nol6qY0e0fQj0/GE8/kuTYj9
	u89WmOvgC3MUw/qRguLtLPNGhfTCNcWjbdutdPHQaElGUAE13Dhr4KDN
X-Gm-Gg: AZFdTZd9TaiOsyRpDF9eO5MAk+pLEUiDAeUHaMVPAeP/HyNytbhxq7l01h/Zf4I9DbS
	vHDrkvtSNvjdTdiKnxw6Qopnmi1qo3ItW28o6wRYs7/zB7+DbCJSVw7coXYBLu7VCbJs0S4xZ5U
	0ivg4ipIk4myUzjlPOxUleEJj4cAKGJ6eXNDm+KMLVCKwItyeTRY75kads7bXteSjzNR/lQiOvE
	J91gtt5mxyycO4kQGv7dBriBrUlL9WXs6hhndkg3BVQJJeoY/05pP9AwILOk5R8197GahQb4FC/
	NzoEknanxGw7jSqqgRE/YjSSnivxX2lvo5A3XsrYTLWoqg3CWb4z4rMg/9CATjDdpQQ6AN/V6iw
	/PCtUYoZ6rbd5Wf03bOB8KWeCDPuyXvN8xauTMJN11rhTfgG+Ju1lQzbEXh3T5mnYs0AAbnn9vu
	GxpYbWq3eWoJdGB4HnSBpvk9KYRMYkj9rvGZt46EOqyedCivnElU6aDHkzOBU+9cxwr8gmFCvhc
	mr/+hEpYd9sMbGo/hMx8Y2y8Oi/Grt7A362YPVgL1iv5lOF2Cnmo41E36IYjxinmu7ofTpIATP9
	ly8VMN4PJ7dt+Ft0nhXne3Z3ak/zJ4OIVa7mjtV2wvMvrqUJ/moZ47PmSzBXEEuxoO0ae/RyIre
	huddEftjez2dm
X-Received: by 2002:a05:701a:cbc5:20b0:1b7:721e:ebd0 with SMTP id a92af1059eb24-1be982da6d3mr350964c88.16.1797554412099;
        Thu, 17 Dec 2026 16:40:12 -0800 (PST)
Received: from localhost.localdomain ([2001:5a8:68e:7200:d0a3:fed2:3d8c:ad82])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bc19604856sm7058506c88.15.2026.12.17.16.40.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 16:40:11 -0800 (PST)
From: Kyle Stanfield <kylesonfon@gmail.com>
To: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	netdev@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>,
	Trevor Gross <tmgross@umich.edu>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-kernel@vger.kernel.org,
	Kyle Stanfield <kylesonfon@gmail.com>
Subject: [PATCH net-next v2] rust: net: phy: mark trivial C wrappers as inline
Date: Thu, 17 Dec 2026 16:38:16 -0800
Message-ID: <20261218003816.72696-1-kylesonfon@gmail.com>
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

When building with CONFIG_RUST_PHYLIB_ABSTRACTIONS=y, the following
trivial C wrapper functions in phy.rs and phy/reg.rs are emitted in
vmlinux:

  T <kernel::net::phy::Device>::read_paged
  T <kernel::net::phy::Device>::resolve_aneg_linkmode
  T <kernel::net::phy::Device>::genphy_soft_reset
  T <kernel::net::phy::Device>::init_hw
  T <kernel::net::phy::Device>::start_aneg
  T <kernel::net::phy::Device>::genphy_resume
  T <kernel::net::phy::Device>::genphy_suspend
  T <kernel::net::phy::Device>::genphy_update_link
  T <kernel::net::phy::Device>::genphy_read_lpa
  T <kernel::net::phy::Device>::genphy_read_abilities
  T <kernel::net::phy::Registration as core::ops::drop::Drop>::drop
  T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::read
  T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::write
  T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::read_status
  T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::read
  T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::write
  T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::read_status

These methods are simple wrappers around C phylib / mdiobus functions.
Mark them #[inline] so callers invoke the C function directly.

In Rust, each crate is a separate compilation unit. When compiling
a crate, rustc generates metadata (`.rmeta` files) describing
the crate's public interface for downstream crates.

Without `#[inline]`, non-generic functions are compiled into
standalone symbols in vmlinux in case a downstream crate
calls them without inlining. Marking them `#[inline]` places
their function bodies in the crate metadata, so callers in
other crates can inline them directly during compilation,
without involving the linker or emitting wrapper symbols in
vmlinux.

For C readers, Rust's `#[inline]` here is analogous to
defining a `static inline` wrapper in a header file instead
of a `.c` file with a forward declaration.

After this change, none of these symbols are emitted when running
`nm vmlinux | grep ' _R' | rustfilt | grep 'net::phy'`.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>
---
Changes in v2:
- Clarify in the commit message how Rust's `#[inline]` compares to a
  C `static inline` header definition, as suggested by Andrew Lunn.
  Thanks to Andrew, Alice, and Miguel for the review and explanation.
- Link to v1: https://lore.kernel.org/netdev/20261213001621.353-1-kylesonfon@gmail.com/

 rust/kernel/net/phy.rs     | 11 +++++++++++
 rust/kernel/net/phy/reg.rs |  6 ++++++
 2 files changed, 17 insertions(+)

diff --git a/rust/kernel/net/phy.rs b/rust/kernel/net/phy.rs
index c4e7b1d6c..fd795a0b0 100644
--- a/rust/kernel/net/phy.rs
+++ b/rust/kernel/net/phy.rs
@@ -189,6 +189,7 @@ pub fn write<R: reg::Register>(&mut self, reg: R, val: u16) -> Result {
     }
 
     /// Reads a paged register.
+    #[inline]
     pub fn read_paged(&mut self, page: u16, regnum: u16) -> Result<u16> {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -199,6 +200,7 @@ pub fn read_paged(&mut self, page: u16, regnum: u16) -> Result<u16> {
     }
 
     /// Resolves the advertisements into PHY settings.
+    #[inline]
     pub fn resolve_aneg_linkmode(&mut self) {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -207,6 +209,7 @@ pub fn resolve_aneg_linkmode(&mut self) {
     }
 
     /// Executes software reset the PHY via `BMCR_RESET` bit.
+    #[inline]
     pub fn genphy_soft_reset(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -215,6 +218,7 @@ pub fn genphy_soft_reset(&mut self) -> Result {
     }
 
     /// Initializes the PHY.
+    #[inline]
     pub fn init_hw(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -223,6 +227,7 @@ pub fn init_hw(&mut self) -> Result {
     }
 
     /// Starts auto-negotiation.
+    #[inline]
     pub fn start_aneg(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -231,6 +236,7 @@ pub fn start_aneg(&mut self) -> Result {
     }
 
     /// Resumes the PHY via `BMCR_PDOWN` bit.
+    #[inline]
     pub fn genphy_resume(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -239,6 +245,7 @@ pub fn genphy_resume(&mut self) -> Result {
     }
 
     /// Suspends the PHY via `BMCR_PDOWN` bit.
+    #[inline]
     pub fn genphy_suspend(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -252,6 +259,7 @@ pub fn genphy_read_status<R: reg::Register>(&mut self) -> Result<u16> {
     }
 
     /// Updates the link status.
+    #[inline]
     pub fn genphy_update_link(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -260,6 +268,7 @@ pub fn genphy_update_link(&mut self) -> Result {
     }
 
     /// Reads link partner ability.
+    #[inline]
     pub fn genphy_read_lpa(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -268,6 +277,7 @@ pub fn genphy_read_lpa(&mut self) -> Result {
     }
 
     /// Reads PHY abilities.
+    #[inline]
     pub fn genphy_read_abilities(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -669,6 +679,7 @@ pub fn register(
 }
 
 impl Drop for Registration {
+    #[inline]
     fn drop(&mut self) {
         // SAFETY: The type invariants guarantee that `self.drivers` is valid.
         // So it's just an FFI call.
diff --git a/rust/kernel/net/phy/reg.rs b/rust/kernel/net/phy/reg.rs
index 80e22c264..2469e05a8 100644
--- a/rust/kernel/net/phy/reg.rs
+++ b/rust/kernel/net/phy/reg.rs
@@ -104,6 +104,7 @@ pub const fn vendor_specific<const N: u8>() -> Self {
 impl private::Sealed for C22 {}
 
 impl Register for C22 {
+    #[inline]
     fn read(&self, dev: &mut Device) -> Result<u16> {
         let phydev = dev.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Device`.
@@ -116,6 +117,7 @@ fn read(&self, dev: &mut Device) -> Result<u16> {
         Ok(ret as u16)
     }
 
+    #[inline]
     fn write(&self, dev: &mut Device, val: u16) -> Result {
         let phydev = dev.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Device`.
@@ -126,6 +128,7 @@ fn write(&self, dev: &mut Device, val: u16) -> Result {
         })
     }
 
+    #[inline]
     fn read_status(dev: &mut Device) -> Result<u16> {
         let phydev = dev.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -196,6 +199,7 @@ pub fn new(devad: Mmd, regnum: u16) -> Self {
 impl private::Sealed for C45 {}
 
 impl Register for C45 {
+    #[inline]
     fn read(&self, dev: &mut Device) -> Result<u16> {
         let phydev = dev.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Device`.
@@ -206,6 +210,7 @@ fn read(&self, dev: &mut Device) -> Result<u16> {
         Ok(ret as u16)
     }
 
+    #[inline]
     fn write(&self, dev: &mut Device, val: u16) -> Result {
         let phydev = dev.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Device`.
@@ -215,6 +220,7 @@ fn write(&self, dev: &mut Device, val: u16) -> Result {
         })
     }
 
+    #[inline]
     fn read_status(dev: &mut Device) -> Result<u16> {
         let phydev = dev.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
-- 
2.54.0 (Apple Git-157)

