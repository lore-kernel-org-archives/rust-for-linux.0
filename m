Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797718436;
	b=IA34cARbD92eNspMF8EWcYpQnmafU+5q659Ad3AxVWI6/fLBGfFD+HooyF7yQhEsz3ag
	 X5Nt3KT30ood9ps+oTyKva9LdvRe32vr1T2XGoflOVIquil4urlYrbNOtSATKIO89lBnP
	 zK/FveNQpzzdyarRkQNWwPuGSG9P5DoZzTr2i6Heccc27wEe/L8w3jBFCgAIw36W/8wXr
	 /13ZrO03RePgwjSQWo/YcS7oXPuN0ESctXF9ytP3yEqfapp+J2XWpWswwnimtwM/Wsuv+
	 ovHfMRU4J3BJumNuFoQzEFBrQKOoRloh/3KapClFTlhoi1SqzuXmj8DAuWMqaEwwb3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sbMt071qnEX9408X0shV1ZtsjPfx6eU2RTDdS6fQbJI=;
	b=tpWZvKpK6FY+IeQlAid+g1rYD6wx4GZpMYqgDcvX1hznkld8/ryWcowOTZJ3MOpDeDcr
	 eh6ZGJVjGSBVRcH7AT54tp2TJg2HeTqu+bygyb10Xbp6BWzWBee8piwpu7YI6uMaLB5vd
	 OdBw7jVHF6alopRO6E4W18rEmeYZMxjx8ikrjwEbfzvn4KGavfSAzBHKn2d5d8IbBBgwu
	 NrKi3NGcmdxJua27T2FRkswcYiCnxaFY51vRkqMJ00fPm1U31kXZxcVMUeo4lpj2Olg1Y
	 4fAQMyg1XWbI/jW2s3A5SVDwpOhQwre+T9t6Y0u63Wp4/B6+3yI1DjxdGmMkOU7fJ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzwzBbaz;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCF6606A332
	for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 22:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCF6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzwzBbaz
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a43c0b706so5047736eec.0
        for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 14:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797718435; x=1798323235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sbMt071qnEX9408X0shV1ZtsjPfx6eU2RTDdS6fQbJI=;
        b=CzwzBbazzuShacuLmc4IWCDsW7BKfal/pdIqrEOqmkvRHMwRgKYFCaCYWUC1OEHsb7
         OMDnSF7P/gzilfAiIoK018UTmQ1LK0FIbObCQiE95wNKIV1oP+5JQGnS+NiD/qC4rk1I
         Az1+IEpNoc0V4P/KsUhuEfm5TUAFxucavcKnAd1BcZK+uzNwp6/zEwCMbVfSpGMI76Pr
         z7BnKEGFDYQ14nnBsee+KJKjXWg2ur5AYT+Tt5rIvnVuFbsWEiKTfUqq1shkM47fkguW
         DLzh6SnOm1iZi3xq+WtaG7P7rIBXRfjSi0t3aM51QB2dgIuOkCU4qhpc3BU/fxVOkZDn
         US4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797718435; x=1798323235;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sbMt071qnEX9408X0shV1ZtsjPfx6eU2RTDdS6fQbJI=;
        b=JsCn6GOhpvGZtlGp4D3lhy/tUoqpQJL0lnA2l3t68jQDYUz97G2lkJY/p8+BJIJgIY
         yVqU0ZQ7hPCrwhQLjXYtt29/Q219R56/QcLTyMKCrqVGAzfnpm3tdqEezvWMIOYUcgvs
         sT62AspSFHsV7QQfdTnMRqfbiHLnqQdB7bCI8pciMDDMovr91OlRt4jCM5V685m5yVe+
         GnAGlYKIZaE/7Ra+R9cEwdlvvpeov5bvXAV5s/ktZzaxrFeKK3cgkUmVqIUr7dXg4nDX
         xn5qvrBqlb6rMSsaUudrhvdMMuodCbJk83iUbzmailrnKTSOgAYoe04u+Hc+1OaAxab5
         PL2Q==
X-Forwarded-Encrypted: i=1; AL+hErEfEYZOXtA39deRpR4+w3q2JWKMYVo7B5tYnTbsItEHjrfeR1hvJ9uO05TCMlSQjisu8klxI93/qQEvmLepcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDSdaXCO+wnSl5tJdEr1luIU0N70ki61YHLjTYwxWLtQKouXLt
	usirfgLUJ277dHzlH8Ns4o0LmEW/pL0xD6/CsSbWEGfxpLM97JVZXSiL
X-Gm-Gg: AZFdTZcRxDiycAk4biACaMQSN5jXiBXE1M40hR7MdN06ppStpU/VMwqxiClka5GN6rM
	lu9uyAS4N0Ege14p5rnfEMjV/w2uFrtZCVK795pod1HLgw8HLwmOV/TKmhT+kEQPPfyODdg2SdB
	EROdsrhjmQB8hbujDQIxzsL5xv5mQTxXFF1SuvQE+RkRy9+2hPOCRyinMJvMxJPOhiNg/CPB4yr
	1TXs3SGhxaSGfJ2yUVdBQIXXpXaEiHeLwUj/WPrrdtePJhltN6dp338KY2VQ8JsNEz+tT2LdanY
	bG53mbWct4zMi7OcVqVWXDnZoDJLriCue1FTa5/eWt3gWX72JIATvGDrmJ0yoqkPTBG+iw2jfRj
	iixb7zEWhrJ9VYK84E2hBdDSeNhNBlqOZwLTsZa/sG9vqCS5qL6dRPQrchekBVgbi/1aYronk1l
	yh+0Dfar1ttMbfuCOzAcYpYGtupwloDvxs4cIvYRkBJotub6dnLG9xVbmoYH2RBnIQ098/UZDPZ
	04IV7K+zJCh98LYkpfj9b5idacEAa1FSC0CQVrJGfXrqkXOPMHXvdFzeEGA0OlfYojaNw+EPOzq
	YAD/BjzT7fdgQKTtb8ZDgehkvZx8mXLzQXeBoXeVslIS2uyZuBLAgLdoSObYYYN4CwUhYfLSEMt
	b2mC72gBntcg9eg==
X-Received: by 2002:a05:7300:5410:b0:387:4952:474c with SMTP id 5a478bee46e88-38a9a330797mr4107779eec.21.1797718434501;
        Sat, 19 Dec 2026 14:13:54 -0800 (PST)
Received: from localhost.localdomain ([2601:645:4500:6ea:f966:5e20:bdec:729b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm9763527eec.13.2026.12.19.14.13.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:13:54 -0800 (PST)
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
Subject: [PATCH net-next v3] rust: net: phy: mark trivial C wrappers as inline
Date: Sat, 19 Dec 2026 14:13:29 -0800
Message-ID: <20261219221329.9943-1-kylesonfon@gmail.com>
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
Reviewed-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Reviewed-by: Andreas Hindborg <a.hindborg@kernel.org>
---
Changes in v3:
- Rebase onto net-next/main (resolve conflict with `genphy_suspend` and
  `read_paged` safety updates).
- Add Reviewed-by tags from FUJITA Tomonori, Andrew Lunn, and Andreas Hindborg.
- Link to v2: https://lore.kernel.org/netdev/20261218003816.72696-1-kylesonfon@gmail.com/

Changes in v2:
- Clarify in the commit message how Rust's `#[inline]` compares to a
  C `static inline` header definition, as suggested by Andrew Lunn.
  Thanks to Andrew, Alice, and Miguel for the review and explanation.
- Link to v1: https://lore.kernel.org/netdev/20261213001621.353-1-kylesonfon@gmail.com/

 rust/kernel/net/phy.rs     | 11 +++++++++++
 rust/kernel/net/phy/reg.rs |  6 ++++++
 2 files changed, 17 insertions(+)

diff --git a/rust/kernel/net/phy.rs b/rust/kernel/net/phy.rs
index 445321a04..428686fc0 100644
--- a/rust/kernel/net/phy.rs
+++ b/rust/kernel/net/phy.rs
@@ -214,6 +214,7 @@ pub fn write<R: reg::Register>(&mut self, reg: R, val: u16) -> Result {
     }
 
     /// Reads a paged register.
+    #[inline]
     pub fn read_paged(&mut self, page: u16, regnum: u16) -> Result<u16> {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object, and `phydev->drv` to a valid
@@ -224,6 +225,7 @@ pub fn read_paged(&mut self, page: u16, regnum: u16) -> Result<u16> {
     }
 
     /// Resolves the advertisements into PHY settings.
+    #[inline]
     pub fn resolve_aneg_linkmode(&mut self) {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -232,6 +234,7 @@ pub fn resolve_aneg_linkmode(&mut self) {
     }
 
     /// Executes software reset the PHY via `BMCR_RESET` bit.
+    #[inline]
     pub fn genphy_soft_reset(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -240,6 +243,7 @@ pub fn genphy_soft_reset(&mut self) -> Result {
     }
 
     /// Initializes the PHY.
+    #[inline]
     pub fn init_hw(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -248,6 +252,7 @@ pub fn init_hw(&mut self) -> Result {
     }
 
     /// Starts auto-negotiation.
+    #[inline]
     pub fn start_aneg(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -256,6 +261,7 @@ pub fn start_aneg(&mut self) -> Result {
     }
 
     /// Resumes the PHY via `BMCR_PDOWN` bit.
+    #[inline]
     pub fn genphy_resume(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -264,6 +270,7 @@ pub fn genphy_resume(&mut self) -> Result {
     }
 
     /// Suspends the PHY via `BMCR_PDOWN` bit.
+    #[inline]
     pub fn genphy_suspend(&self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`. The C
@@ -277,6 +284,7 @@ pub fn genphy_read_status<R: reg::Register>(&mut self) -> Result<u16> {
     }
 
     /// Updates the link status.
+    #[inline]
     pub fn genphy_update_link(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -285,6 +293,7 @@ pub fn genphy_update_link(&mut self) -> Result {
     }
 
     /// Reads link partner ability.
+    #[inline]
     pub fn genphy_read_lpa(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -293,6 +302,7 @@ pub fn genphy_read_lpa(&mut self) -> Result {
     }
 
     /// Reads PHY abilities.
+    #[inline]
     pub fn genphy_read_abilities(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -695,6 +705,7 @@ pub fn register(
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

