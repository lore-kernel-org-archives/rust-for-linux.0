Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798072181;
	b=vpMq1oR9ExWxe80EB/y7NPUyL6gRb+h1GT23eWC3UNndIhy8afJdZoMBysBOesaBxyXa
	 25BMBGTjOd55He6EtCmP3YQWRoNoqbuwXpEvnjhVJkIrZfZv0OByZF9+Cr7dXtSLvBRkR
	 rW5CoLy8wy7ErpdYfRMRLLPrwAVwqW9mTm1GeoLgN5PYZANeO3N4m1Da2TGMsJOFPvW1o
	 bx9DHSeIMI4RSkkScGnl2qmKz2AGZVOPicQsZAH2f65tmW9I++nynDL6snZ5kHxhNgUeh
	 UF5medJScleDx9Fhf10OmpfAqNzLy/ETCfCrZY93CRDnKz49Vx5Q7n7exqOWZmWLBIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072181;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6Yl9bodnNQW2VK0V5uBqcyl2p51y3vGRBiHAipnnjwY=;
	b=v1FVlWGHiakdxZpw1PyHMCi874hyK6h9o47oXkNzq5+VHqO6lFPygAtZRU2NpD7bPfZE
	 m3bcqOPng7WFC8D2my6BKmx1J88RpVgyavIRU0+wdJwR3qm9GD2LxS7fdeiZK++X+ZcLa
	 EZQnHc35hho1LJPxNy5rGkQKYf0xjBEv8E/yfZ7UrscCbsehyFCy2zzeSijbhN7xBcu0A
	 TDTiZP1JwQiRABsd0npL3P3MuUoZO6rGCCh1fpdaVeXacGVB8RAQBFChrqwW/jOpcFLKv
	 h6uCmIgiA70vL055T364pNYndT7j/bYUNwgcxAnvmnfE8RuUqRYF3jwrveOD+965MKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=AH9e8WRV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.13
Received: from sender5-op-o13.zoho.com (sender5-op-o13.zoho.com [165.173.182.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976F7606A31A;
	Thu, 24 Dec 2026 00:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 976F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=AH9e8WRV
ARC-Seal: i=1; a=rsa-sha256; t=1798072142; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=KrLAcB8lD1new1Qcvg+90V4t07+pCJouxJ5mr4RoDn2phucKZCpWMMCLWLmgsyw76CVCaPxjneZkOSvpQ7razw0Je22WAo6r/XNzMEdigYI679+6GMV+1RdqVoGjQPKsSK5Bdx3diV+eQMyY24180HAMmqKrbGWGlhWaQYMEZiM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798072142; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=6Yl9bodnNQW2VK0V5uBqcyl2p51y3vGRBiHAipnnjwY=; 
	b=LXWJ3p1cceUaIpIB8HEQB7J+dl026IN0O4QYaPZO5vxX8F8E5pewZlHzgxwe51X1uBvJQNjinlt1dagzUc+Cpmb1m9L6/BPLvtquHukA4SS+3hH31aUHTHtZLzkJSAPJZ+GLJCKDzCgMBOJaMcxWMeD3k+wH2L8ZwTl4a1r8eNk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
	dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256; b=AH9e8WRV0qJrmiMQpD555TAP8e8tNgpu0azj2nAtLetzY7XVG9ptKBOD1pWxZdHHDN6cTHMscbveZ8P/nXq8G1OMlKttzViXiHiBiDXE0ebkPwPw7C3HraHeAMVK73K8i6aw1sQwpJs3i+YsqeMmTGkEoCbdpnvkrEBZ99VCQfA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=6Yl9bodnNQW2VK0V5uBqcyl2p51y3vGRBiHAipnnjwY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179807214104049.71807997119288;
	Wed, 23 Dec 2026 16:29:01 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Subject: [PATCH 0/3] rust: drm: gem: add mmap() hook
Date: Wed, 23 Dec 2026 17:28:47 -0700
Message-Id: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3M3QpAQBBA4VfRXNuyQ8KrSJodg8lvuyUl725z+
 V2c80AQrxKgSR7wcmnQY4+waQI80z6J0SEaMMPSIubGFWbb6OyZ1tURL4ZHYotDXTmxELPTy6j
 3v2y79/0Aq65I+WIAAAA=
X-Change-ID: 20261223-b4-mmap_callback-cfac12d98be1
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>, Sami Tolvanen <samitolvanen@google.com>, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1062;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=OvtVPcpu52mUnfWmf2doH+2klfuv7aLYrQ76bZETpRU=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNk66d5xvtvW+j+adl76+4kZKcp2V9gCtSxWSImu/X6O9
 0hxUUttRykLgxgXg6yYIstZe6Me8ar3Rrrz/zfDzGFlAhnCwMUpABPx9WBk+CJgdeeJM/PqjM74
 Cx9dm1u+/Tn174KkjEu6ReJBk32M1gx/ZThOX+MQvLbn1LGAhGWOKcutFnAvCmLsvFJpHZsdfXs
 mAwA=
X-Developer-Key: i=deborah.brouwer@collabora.com; a=openpgp;
 fpr=CD3F328C177AEF322D9FFF8379A829E70C5E7DEB

Tyr needs an mmap() hook to prevent userspace from bypassing a buffer
object's DRM_PANTHOR_BO_NO_MMAP flag. So add support for an mmap
callback and hook.

This issue was identified by sashiko [1] while reviewing Tyr's ioctl
series [2].
[1] https://sashiko.dev/#/patchset/20261215-tyr-ioctls-v8-0-d37cfdea70e6%40linux.dev?part=6
[2] https://lore.kernel.org/rust-for-linux/20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev

Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
Deborah Brouwer (3):
      rust: drm: gem: add mmap() to DriverObject
      rust: drm: gem: shmem: add mmap_callback()
      drm/tyr: implement DriverObject mmap() function

 drivers/gpu/drm/tyr/gem.rs   | 11 ++++++++++-
 rust/kernel/drm/gem/mod.rs   |  5 +++++
 rust/kernel/drm/gem/shmem.rs | 24 +++++++++++++++++++++++-
 3 files changed, 38 insertions(+), 2 deletions(-)
---
base-commit: 4c6c8016103647fb3e65f99e79c089ada317940a
change-id: 20261223-b4-mmap_callback-cfac12d98be1

Best regards,
-- 
Deborah Brouwer <deborah.brouwer@collabora.com>

