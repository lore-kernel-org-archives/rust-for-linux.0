Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144881;
	b=YVsA+ZGGW3hehKFavP68v2IyEjod+FQjNVrK42psi4dMQzoYFshogOS5V+KNYwmki21b
	 Vi4GHa+XMdzCn7rD06VoPk7BLPV8ZxoPVmxbv4tHVGl7uK/hW62T9wmY9l75CIZjEbeZ5
	 oXmuJUOWGi0c2QmrLpalK1LBdnVcFmRYpglWQWPB/vRZxUdoLDCPp4FjORigroL8eZSMM
	 Awbmlyxway3T7+N5ZflFvpkFDXaCk5fNnmj4wnc7seNSaf+fJA0fXhhTXhibKWCYZyyZm
	 RWFaUHZaHA1tEj/satmRC30uYp2rX0D+jACVLTMTY8B6c7NiX/FVOcCFEpuTF9DnOFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144881;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nncBOF6p9H7kwsBSp2Dwjb5YkxRSNlaWb7GHQRa75tk=;
	b=AbTF8QPnnM156kVRS8okUP06D3kw7223IYPKxMWB6hui708IClnwXh32yoaP6kxo8Ej7
	 eftyeUddjKvJM4hOwhuFX7atLWg90fQovWRTX81q1y+CG2LuS3JlSicicPlue+Mtmxe3s
	 G4+RelhN6EPcsMLoef3u1ucG1ZZWjGouYO4DQLM5GiV+StCXtrNGxvBwl7cnLsvUZPaG/
	 WLyeUG9R0SjOPV9t8n5JUhoIlAgtDIjNVdeRLtmc3GdRGY2THDDXSgmn93i36GX75UtJh
	 H8B8czhCGHbD0uCBoCx3YJVYls4KZcHt1OBdzNV5L2Ke+XQqp4nWczmpxU6JESptOxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onurozkan.dev;
	spf=pass smtp.mailfrom=onurozkan.dev;
	dkim=pass header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b=AXYwcW7d;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4C5606A327
	for <rust-for-linux@vger.kernel.org>; Sun, 13 Dec 2026 06:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4C5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=onurozkan.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onurozkan.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b=AXYwcW7d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onurozkan.dev;
	s=protonmail2; t=1797144874; x=1797404074;
	bh=nncBOF6p9H7kwsBSp2Dwjb5YkxRSNlaWb7GHQRa75tk=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=AXYwcW7dMsORBm6AypwSvcpcUCuzxGJkGe59Q7+AIGERT5VNY0msTKO9mRDohY90z
	 qyJ/60BtqVeCdUrOA/5k7EE5jTQKnrrUl80ofrYr8dUiQHXVisnuw7LQaWE0NHVMyt
	 fR3W3Skx2vohc0BNgx9duqsN1baMe19VGcWA0PXWD+JMRSzQF3OPP8VYdZaEdadlYq
	 J5ffu8FMu/JpwpaBEkeIuVx6M/4OMM6juTDJ+N1HP2/EE7N22Z1r3JqPLQ7T4zRN8W
	 gqjHkEHWgdBcBT02LPQvPXSYo73u4M6cjFeFVmZFs1CF8ac171tLu6tLMWKeEA5/Te
	 CS7rXUMjAB0lg==
X-Pm-Submission-Id: 4jnDZC0wfSz2SchF
From: =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
To: linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Cc: dakr@kernel.org,
	aliceryhl@google.com,
	daniel.almeida@collabora.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	boris.brezillon@collabora.com,
	Onur =?utf-8?q?=C3=96zkan?= <work@onurozkan.dev>
Subject: [PATCH v11 0/2] drm/tyr: GPU reset infrastructure
Date: Sun, 13 Dec 2026 09:54:00 +0300
Message-ID: <20260813-tyr-reset-impl-v11-0-5531806bcb64@onurozkan.dev>
X-Mailer: git-send-email 2.51.2
Content-Type: text/plain; charset="utf-8"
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

Add support for scheduling GPU resets on a dedicated workqueue. Track
the reset state to avoid queueing another reset while one is already
pending or in progress.

Use an SRCU based gate with mutex-protected reader admission to block
hardware accesses while reset work runs and wait for current users
before resetting.

Stop new reset requests during teardown and drain any queued or running
reset work before releasing the device resources.

This is the initial reset infrastructure only. It is not wired to a reset
source yet as those will follow in separate work.

Based on drm-rust-next commit dafa9218c3bf ("drm/tyr: reject firmware
sections with oversized data"), with workqueue v5 [1] and clock
typestate v7 [2] applied.

Changes since v10:
- Borrow IoMem and HwGate instead of using Arc.

v10: https://lore.kernel.org/r/cover.1797054767.git.work@onurozkan.dev/
[1] https://lore.kernel.org/r/20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com/
[2] https://lore.kernel.org/r/20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com/

Onur Özkan (2):
  drm/tyr: add GPU reset infrastructure
  drm/tyr: put iomem behind the hardware gate

 drivers/gpu/drm/tyr/driver.rs            |  65 ++++-----
 drivers/gpu/drm/tyr/fw.rs                |  20 +--
 drivers/gpu/drm/tyr/mmu.rs               |   6 +-
 drivers/gpu/drm/tyr/mmu/address_space.rs |  93 +++++++-----
 drivers/gpu/drm/tyr/reset.rs             | 241 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/tyr/reset/hw_gate.rs     | 106 ++++++++++++++
 drivers/gpu/drm/tyr/tyr.rs               |   1 +
 7 files changed, 445 insertions(+), 87 deletions(-)
 create mode 100644 drivers/gpu/drm/tyr/reset.rs
 create mode 100644 drivers/gpu/drm/tyr/reset/hw_gate.rs

base-commit: 3eaaee951e45f1d0c3027c59393a9e44748bba6b
base-tree: https://github.com/onur-ozkan/linux.git tyr/reset-impl
change-id: 20260813-tyr-reset-impl-93e951f996b4
-- 
2.51.2
