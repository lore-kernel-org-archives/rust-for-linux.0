Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795882048;
	b=CUph6PmnBcZdhRznMldzlxiE/xOy0s3OAWeOccQl2hIJa5V2AppbInmocVXQjF6hRuqy
	 O+USBgB1FXdcmWDBxYDJaniaoewRQVoOuc9iWTH7Eh8jmW9OBE2sLpr0bGX//R5geBbVj
	 BdkaiWXNJynnE+43BfcvjJ5uVkf2SgwcyRbu1THvUVIDPBDJaQC2GLdahV3PrQ9bxe2qW
	 Qrx6kIs7Lu9Q2okOVZ4IxVBu/Hug/I8NzlChZEHFZPkBCFCNgHYqF1VplqFE0tBpqg7Rt
	 ixfjIyzKfZ4ndliPYRJb/uLm5hvr3mHTNRiOLnNEJNnd3txHl7T8qc7AN1ERbVw4OdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795882048;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JS/U58W1xVUc56OwaIJwPOkXGJzQ9MzU/+y4CfYMxr4=;
	b=Gx9uLkKNaKx8xVtN7vHqc2UYcGc5SITNjd4dmL5GeX4dqODsRDWWW1OlTqAhpMP2nf7p
	 P9eIoHTAg6as+tt7BUXBX39x/YApi7pu+OWTCitzT0yVjW1l05BtjPq5FGElzPC6+a+Lu
	 8p8APkQ7YdtwryuRpr6qIOm9qF475lomCXJ5rDOm1pydaGJJuw27uoWLigz8LEi16UCHL
	 tnfLIImX4ZDNrcfnoNaU+TEMTEbtOIYYZsRKFFII+bDYRrPwqZrb8T3tyL3eAUsAGcOBx
	 R/zXTzaxiO/RcibwtPzR3umhzk3x+QclDMbKLDPRsAG//7PffdjxPplkU4Mnl8EeNOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGg8OdfA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78654606A31C
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 16:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGg8OdfA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF47F1F00898;
	Sat, 28 Nov 2026 16:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795882047;
	bh=JS/U58W1xVUc56OwaIJwPOkXGJzQ9MzU/+y4CfYMxr4=;
	h=From:Date:Subject:To:Cc;
	b=LGg8OdfAAPvO5IdbYhH4D3ZGoX8QWX0+bUXsrRtPpytnUlNAhxf/tNMeeC31PJ/LP
	 b37+HTTq+0VzwHTZEtXLv/+oDkQA4Baho+FoPLNODVgInfqJ4kBFNb5G/xoBovXWsw
	 Js8SLCWws3X1DQBxDR2EIz/WfU8fgI8m7IAs7hA3egc2zVch4LQ1iO0mNJzaxmWzDt
	 DCt96Kaf3eJFScKwt1So2WRBT0zRus9JvhvBYvPZ0j9bOGTi5BJh03Y7XON1F+9anm
	 pdJWCa6hnO6KOuAgeyuIisGf32IOqkSLqvCqV7HlZIsrFxjcbfgUxTEGM0qDgL/shH
	 a8b9k9e1vdXrQ==
From: Gary Guo <gary@kernel.org>
Date: Sat, 28 Nov 2026 16:07:22 +0000
Subject: [PATCH] rust: prelude: remove `size_of` and friends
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
Message-Id: <20261128-dev-prelude-v1-1-c93babe3c9d6@garyguo.net>
X-B4-Tracking: v=1; b=H4sIADn8CmsC/yWMywrCMBBFf6XM2sEmUFP8FXGRx2hHapRMUgql/
 95El+dw79lAKDEJXLsNEi0s/IkV1KkDP9n4JORQGXSvL0rpEQMt+E00l0CovAl6MMMYegP1Uf2
 D11/tdv+zFPcin1uiLZwVQpds9FNTM8eyYqQ1n99WMiXY9wMwDkmgkwAAAA==
X-Change-ID: 20261128-dev-prelude-1c7d25758d07
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: rust-for-linux@vger.kernel.org, Gary Guo <gary@garyguo.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795882044; l=884;
 i=gary@garyguo.net; s=20221204; h=from:subject:message-id;
 bh=d3f1ELz2BFWe4nu/k/Ss8CuiVdcEBW1St9s635iQ6bw=;
 b=h5NIk3A8NVPc8g7w/R4+JuRlqCVLPb5BkSya8XTTdLolnd6aoqs70iR1wlinNcsfJ5HdMZdZi
 Re3g9No+xIpDF10bYcQ4SQyKL9vBjwfJv3FTrlT3IWinZ4JARl37vgd
X-Developer-Key: i=gary@garyguo.net; a=ed25519;
 pk=vB3uIX95SM4eVrIqo1DWNWKDKD2xzB+yLLLr0yOPYMo=

From: Gary Guo <gary@garyguo.net>

`align_of`, `align_of_val`, `size_of` and `size_of_val` has been in the
core prelude since Rust 1.80. As kernel's minimum Rust version is 1.85, the
manual inclusion of these in the kernel prelude is no longer necessary,
thus remove it.

Signed-off-by: Gary Guo <gary@garyguo.net>
---
 rust/kernel/prelude.rs | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/rust/kernel/prelude.rs b/rust/kernel/prelude.rs
index edaf1e4c174b..10d322071c75 100644
--- a/rust/kernel/prelude.rs
+++ b/rust/kernel/prelude.rs
@@ -13,12 +13,6 @@
 
 #[doc(no_inline)]
 pub use core::{
-    mem::{
-        align_of,
-        align_of_val,
-        size_of,
-        size_of_val, //
-    },
     pin::Pin, //
 };
 

---
base-commit: 7cfbf79c66c63e807ea452abf0546e6f6d6833a6
change-id: 20261128-dev-prelude-1c7d25758d07

Best regards,
--  
Gary Guo <gary@garyguo.net>

