Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798580417;
	b=UQIO37q++gT0vl4bA4SF7Tgj37H6cZOQMLW1jQEOhP0IBVb/QKsHe2aOiAUYMtBtqwsG
	 qTucC3OeIsokZDr5DYJl+l8vd+3aiZSeNt2HSJ2xefBHd7Gj7nxPCy7ilDH4ZVYB9T+zi
	 BHTfH878iKTziwRUP4MD0ZetbtIa8OX8ZJvyQUAA6bn3O63MSahsOG13VhwRDUfjLAUBD
	 jOkQ2XJkauzW7AK7xfS3ove9wUNVmTPWNYIv3wLdrKEXBUwCF2wno1KGd3ziy2mH9OnUW
	 EuvYOHHXhL6OQqtaWIAQjD7lX9J8w1xg85itkjut+WhB83qzoVb2shFZbz9G/dSzcKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580417;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BJqlHC56atFaFFx5Xn+Act3yK8e78tOS7k4EAfHoiUk=;
	b=QRHowIC362O2/NXTP1noMr6MUoupw5gBIyjMuhU7Q8WrPVnxBNzexSgUmdqzphbeZIq4
	 jCIIEMDIUyxt38dzQ+Isb7gYx6UBibNXM6V1pW+y5BXNE1XXJtO+p5gfrFgbCHH3lsHyI
	 zDt6kQtJI2dVyPTqyC9F6chl805llkCb+bVH5uXBsHuJOcbQsAPGw/bz98Xv0E/OsOyFV
	 S4zMR89RbiZYrVVYEYpXejbIp7We+sFeDQsnBX7X88TVs+E18JRopJV2IlTI6+M4B/4Rx
	 z+NM5zBnQrTRgXvP/80LCFIYtDyPKwLtjACnpBKJGCHDsLRke9tTnGG0LhpZf5B8jmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=EEBdeREE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AAF606A31F;
	Tue, 29 Dec 2026 21:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22AAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=EEBdeREE
ARC-Seal: i=1; a=rsa-sha256; t=1798580377; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=E19N4f63Z+jiYKI9fU5CQ2i1RCPWr9UpRq4d+TxuSLYdL5W7uWF5DTG2Mna4s4Vagb+D5kas5lLM5yzxGJGw5uJ7hIeCP6R/vqgS4MvW/AgcvBwYh4Oo4O55HEV8rPwDQ5+iQ3ZQyu+KsUOH4Bp82eiGBYBha21UERj1ffph4kw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798580377; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=BJqlHC56atFaFFx5Xn+Act3yK8e78tOS7k4EAfHoiUk=; 
	b=Us5KkjDef1l2Kgc4sy8v3wuRVKDpD3FmFLCTk60CydHtJZjbXFIaK/oOQfMtv2nP2u/W3wRMhb6T8ROGU9xGJiHHpJocquNcOiopOPn16x8BTs6iG5PdJeGEFhtdCRpv6xAL9Le8TKRu67hKbIwNLvxaSHucmoU6sUmH3tHzKOo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
	dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256; b=EEBdeREExIN/tUPwQc0IZYNLQvYTCHouXFVY9VY5KkYXv9NZ8vv51vOoBqJOBUL+1teJqXvCxZ2gBrbicobYZuE72Pc5cm8roCler6qAxWB5Hj++1w6jsfU1pTpMT6McFzWnMW1Sf0uNw1Oc3ldopznIpr5YlNO/fpYdpPz97z4=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=BJqlHC56atFaFFx5Xn+Act3yK8e78tOS7k4EAfHoiUk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798580374929991.3798411089655;
	Tue, 29 Dec 2026 13:39:34 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Subject: [PATCH v2 0/3] rust: drm: gem: add mmap() hook
Date: Tue, 29 Dec 2026 14:39:26 -0700
Message-Id: <20261229-b4-mmap_callback-v2-0-cd95df2112e7@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0JmbQ0dkIgr72GImQ6DNBZKWkM0p
 He3cgCX7yX//Q2iBCsRLsUGQVYbrZ8z4KEAHml+iLJ9ZsASG41YKVOraaLlzuScIX4qHog19u3
 ZiIY8W4IM9r0nb13m0caXD5/9YdU/+ye2alUqg6U03Mqprasre+fI+EBH9hN0KaUvXfQR97QAA
 AA=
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
 Deborah Brouwer <deborah.brouwer@collabora.com>, 
 Daniel Almeida <daniel.almeida@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1298;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=D54EfiEHl2wKuXkWj1Vt8/WXo0Eqgte5CEe4jru0s3g=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNkmGlNll/f2ppxQfiXkvve0WUZ+1P7FLV94/mtW7Nx0m
 cvsSE95RykLgxgXg6yYIstZe6Me8ar3Rrrz/zfDzGFlAhnCwMUpABMJ8mNkuHYgIzL1oJjAPcat
 Nox9W5r/iSiFst2y/bGvVaWmXFxOm5HhZMn37dYOizTWLco9ef6NttWOl4Wzmoue3fBfUeGTJ9j
 KDwA=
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
Changes in v2:
- Document error propagation from DriverObject::mmap().
- Use c_int from the kernel prelude.
- Pick up tags.
- Link to v1: https://lore.kernel.org/r/20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com

---
Deborah Brouwer (3):
      rust: drm: gem: add mmap() to DriverObject
      rust: drm: gem: shmem: add mmap_callback()
      drm/tyr: implement DriverObject mmap() function

 drivers/gpu/drm/tyr/gem.rs   | 11 ++++++++++-
 rust/kernel/drm/gem/mod.rs   |  7 +++++++
 rust/kernel/drm/gem/shmem.rs | 24 +++++++++++++++++++++++-
 3 files changed, 40 insertions(+), 2 deletions(-)
---
base-commit: a46b451f01976c7ad7c32213ffd749511b4eeb14
change-id: 20261223-b4-mmap_callback-cfac12d98be1

Best regards,
-- 
Deborah Brouwer <deborah.brouwer@collabora.com>

