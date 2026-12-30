Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615071;
	b=TYDgP92PjWhVYlCb4vEO7uqupU7mzO447qOJyoBwJ9gThyvA/pll54wiKFONpi+H3dgr
	 t5iQyxIh84mTd3Uhjm4qEEoxM/JJHIug9p6+WeLairGLmeb2WX3893VpveaikUwquckG9
	 amUmwJWmSjom6mOQZ1n5efavpXarbQXZNcVUZ22BHAqZHE+TW4v+UpoyMx/pX7wOK3nwo
	 uljqj0fiJrOcWU8GagBahrz8DlWZjYWHvBNEl1HUmEa8L93bEII5d6aNa+n473mYd6eZL
	 +zhYQNMLCqFS8ytSTzneO6KBud++kRAd3gpETdoHUxdD92LyNFlgOMnBHtUDxV3fNRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615071;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1ss1daP4NDJiYtUwgGqfJyY+gSFy8SLmjGIkWZvYgZA=;
	b=cQ59Oz+J+Z9yGQGZUBVfuSrsXh8PLco2CZGCh3lPBQwurXGHw/HNCAlyNBQktqtq1ztD
	 OzhSgQ40b+egb8kMXyuFs5QtZ8jVUteW4pOiglAMxTveYi4xQ8/H8/IsTJFdaHcAie8s2
	 IDfnWXqoLoqAFHXEnt3Pw/treiJgtP7NKmliKxzaeOPmREqn2qvGzSjHqiZbRPqX2WzAQ
	 cYPIOXQZDhoFwXH2c8UixkFmguo+vXsDCo2sRtTQyInfwfGzbETRoq6GNK+g2O4hZfP+2
	 h65h7GZsGYoZYXe2io8zvMSjHyf0Bv+iYz4LCltKDn6+NS3ZbxiQ3kjHS3HuijO7WFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=Q0LqvQAi;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mx3DCtBm;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0816606A31F
	for <rust-for-linux@vger.kernel.org>; Wed, 30 Dec 2026 07:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0816606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=Q0LqvQAi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mx3DCtBm
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D0F7E7A010D
	for <rust-for-linux@vger.kernel.org>; Wed, 30 Dec 2026 02:17:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Wed, 30 Dec 2026 02:17:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1798615067; x=1798701467; bh=1ss1daP4NDJiYtUwgGqfJ
	yY+gSFy8SLmjGIkWZvYgZA=; b=Q0LqvQAiGJFPPmv3ztoV7+WPDfNRUObjWv/tt
	KFeYqZx95VlhPAVOd8k1x+qZM3z6395fJaPju4a1RB4X9HcCetwhK2T7OIGnGw4q
	UIQttMpt65odDk0bhybFkvjgPtpC2oOPp/aSSfSPFCzS5nqNzl2P/J4r9MH8nzQS
	oydnAvvSq795qobtsuhHMTUQDu6Bo7cwpIDgFwPKDY9rwB4lP5+6lwyYAMCnQZBi
	veQ5RS1OLOVYgiDsdA4iqLdav5nfO7zoUFhg+ZXvAriOdzy5K/wmAZIef/CQxkF+
	np6dQBjWRMbRiR27oakqiXsGMoWnG5UyHgreP1z5ui3G+ecDA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798615067; x=1798701467; bh=1ss1daP4NDJiYtUwgGqfJyY+gSFy8SLmjGI
	kWZvYgZA=; b=mx3DCtBmwuQteiwV2KNHID2M/5QmE6194TLOoAY+1OejBHame5z
	ES7XsGRZAMmQ6ikM67wEwBSE+A4IFs9LXuZA5ZVulPalejULNY6xgEYRIzx6+L/H
	I1baehLKfzE1/cDjtursX7f/kVjFFDGA/vMc506p2W1+pAaJwCKc5c7sklkCdNFb
	lnoKk4COSibF7VUuXDxlTXNGcavw0rQOhhmuV/esknd1uI/Wk3oiTXBG5wAJyDWw
	yakgYuwB5CYIp8eA7L2VxqyusPUSaYGBo0ETh8HzEovXDyVoroyXYMucIjvRq4PY
	+GICiZ21d9a3lAsD9/9Q/kLGezGmVTml/8w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798615067; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:WWz547n9YQpXGcxqmv6uX6K6Bk/iwJ9jogZkfeb+tvtio63
	0qULGC6vl/9KxGI5Ky8oyR+9SdVlc+F4x1vyJ2nHo+RPearen+325IU74ihOR5sv
	L0wa/MuUkfzvqCC9GiT/de1faqISuAiMoAxjf/yfquvFW25kaM2r1bh7hNz9t089
	3fFIXd12GcpVnw+xH4JfYrEFHslWPMTUFnviHmfhlJbjBXz2scjXsRARxodDnxSL
	olovrZYSpcf3L5B95vxWMj/Nq0xB1GiJMzdUbe9IUxtOBN8dC/7sZbcEVQh0wmbm
	OqCxrR46sypB5oAAqM7S47fnsXtI7WTYLssvm0Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:VyNx/14APZsRw6T1Y2WrixCehx2cSoVCdXxA6F/qN14=:aRG8qmJtNQMwle+8WMuvDKP2JBbZzCbqma2PJrvyXKw=;
X-ME-Sender: <xms:GrA0a59HmR2ySefR-dVgzPV5kiBniN9wR_Ec52qSAV2u7uqW_dJ6Pg>
    <xme:GrA0axoY59QpOh-v8tswIuD5HYxsD9nbQ1W88O8Ti2WmzK0mUGEO960vIdVrfdw8_
    amNoeb51xYiNTA0np2YVVS3T01E3O3-6h2hdfWdZzzbek8EPWWFzgpV>
X-ME-Received: <xmr:GrA0a7lV-w0SCxsw7A83rKsBv2NpQRrPjwO-j5YpJ1AnFA0DR-7vF_tzq3A6pZPPgzIbk1DmT5hNh28T7lZ4vQ3fjn7hQrxv>
X-ME-Proxy-Cause: dmFkZTETWyvGzYHEC5bnApE9PDG0ulGeaYjNLzovcLbMepCynZ7hNNjdttQwa86SQ81nXV
    Ht4DyF4k5kfHQRrHpK4QkMoPXHt+DZQ14gybi/jMOgliUMN2y5LMIlcBFPGbT41Cz79ESC
    CM7qwq3Nta0KjnagydQ5IMRM8ewxz1S7VByOxHR2t20oV05UjTNhfpIxRkD5FAxzg//jEX
    YCvuaTLjuxToABZgbxOz5HcoCD2iKJumHklNuYgQaPSDWN8sGoJGpZjtGskmROTlVYrCRC
    X413yggs2b4fzKD5GEnelspSgb2UyKm3SaaeQwUodXddAq/FWOyrcRXLoOLoNHwT4OqRqU
    iucZFjoeYYUPKPnv8ZqtaycTLxM8broqKpwtz48lupMianVMkOzzVSpnnLO+7grPXfq+dP
    RQEo9gMXtukItOQp9inrUmGy1F+1/YBDvwbSdZXZfnyrx8lAQZF4HpiNn9lO+9/PPoAZnm
    EueMYh5eQyVYkvsgPvF+0DJJeLo2SMEX4T4q/S1py9ivQ1nnx3MLcKfAcaNYpx0l5pYmVs
    LC4CwHQlh8VaQr6R35bW+5s3kAjOqwOClEhE07jPZhQXF7mP32BRTc+6xAD236DHrGwZZS
    pYqsyqtcbrtMHIqw8RfrDKd77bXJ9/MkszEAhaUIqQGyCjKgts3vkpJnOeUg
X-ME-Proxy: <xmx:GrA0a1a_OU2GWIhZ52BAi-ayHNqS70s3dDVGqkDY6vDZNHgpF0jS1Q>
    <xmx:GrA0azUZqc-Kuc1B3m8bRj2JOPW58ZUUTV_bZbEho2TC7Bom1cMhVw>
    <xmx:GrA0a9CrcDzovSUYup0WN9bqTF26ruYgsY_7Lx8ujKEz0DEW0eiRHQ>
    <xmx:GrA0a6w_zN57nRyDGMYq6zGfumn1_d5A4hTmKFsNScgDPdhr7nnD3g>
    <xmx:G7A0a10_k4GvsrKLQsJR1D3dPsK7bA9fQlPNML_utJRaSQTCqqO8cPq3>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 02:17:41 -0500 (EST)
From: FUJITA Tomonori <tomo@flapping.org>
To: airlied@gmail.com,
	aliceryhl@google.com,
	dakr@kernel.org,
	ojeda@kernel.org,
	simona@ffwll.ch
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	daniel.almeida@collabora.com,
	dri-devel@lists.freedesktop.org,
	gary@garyguo.net,
	lossin@kernel.org,
	lyude.paul@maintainer.cc,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Subject: [PATCH] rust: drm: gem: shmem: fix function name in vmap SAFETY comment
Date: Wed, 30 Dec 2026 16:16:46 +0900
Message-ID: <20261230071646.460677-1-tomo@flapping.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

From: FUJITA Tomonori <fujita.tomonori@gmail.com>

make_vmap() calls drm_gem_shmem_vmap_locked() with the DMA reservation
lock held, but the SAFETY comment says drm_gem_shmem_vmap(). That is a
different function, which takes the lock itself and must not be called
with the lock held.

Use the correct function name in the comment.

Fixes: d055768429b3 ("rust: drm: gem: shmem: Add vmap functions")
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
 rust/kernel/drm/gem/shmem.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 2a07990ef366..2524554107aa 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -196,7 +196,7 @@ fn make_vmap<'a, R, const SIZE: usize>(&'a self) -> Result<VMap<T, R, SIZE>>
         let mut map: MaybeUninit<bindings::iosys_map> = MaybeUninit::uninit();
         let guard = DmaResvGuard::new(self);
 
-        // SAFETY: `drm_gem_shmem_vmap()` can be called with the DMA reservation lock held.
+        // SAFETY: `drm_gem_shmem_vmap_locked()` can be called with the DMA reservation lock held.
         to_result(unsafe {
             bindings::drm_gem_shmem_vmap_locked(self.as_raw_shmem(), map.as_mut_ptr())
         })?;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

