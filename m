Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033878;
	b=kScb+vSeBWDT1HGlmgYNXi/V/msYgyYTUOfy0xwxDH5LLMz69N6c7XB3pMMJYMhMcGPL
	 h1H8Q/HNQyq/YtHe+13YT04Ltw+85mlUpFiDo5pwpKcesYpnAnMbedTXWAQUrnip7MRFt
	 AhmXQbtw/qlXkAEL2zB7MzNZ0oKcM9sjZQC5JSWRlqvx4+yhmccGKsKoQv1gSvn34NdLP
	 YlxbXXinJCUU5FdVFZ0A+/dtrnGIK1ChLS20IFQLxmicNi+l8Y/nP0Z6LfAStnCJqyNHq
	 2Nm+uolWdk/o1mboLbGpAo5RGzkm6Llvwt76iBGgL4RvG7AZr8zMorY6KIZOtoQyXag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=h0OiR11dYFQOB/WpsN0w7IvYSqdSwf8KJHuB5UZ5IxY=;
	b=Vga67Ad4QeaDQROzpk3ax5DfQhhWoD3dYigajk3rqCbMtDf0TQ6lhPmMN7v/lu76cybh
	 jkYLF3Lzu4CSERi9ACMJfb0t+xUIoQrB5eu641E/blys9c4s+X8Y9SfNXrAPXyzarf/E4
	 QOUvidRwUojTstcc/aiej20VMs7dL6eVBiZqYzLVp2vWEGY4F3gsOMeQvlROgos0I/2TU
	 wvewIMH9+rdFQAgRQP6v5vf7OQ1+OnQ7BlviPpBWx1rJ+GrEStOlX/zq5+pOPtB6oCnaO
	 U6gijFsPo7SuwcSqP8AfwezWZmb28XbBJ+LxL3DPaOOAB0AjPR5ax2Nf15/zpHVv5KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJ4cwhZZ;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C0D606A696
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 10:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C0D606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJ4cwhZZ
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so6179150f8f.1
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 02:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796033876; x=1796638676; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h0OiR11dYFQOB/WpsN0w7IvYSqdSwf8KJHuB5UZ5IxY=;
        b=PJ4cwhZZLQ3POqO9rFLL/PwSPYc6rfeEwQfRej32jHVLoY1WKxNbp1cCbZcrBKFyWK
         X5r85jmVzXGRR1Y43FJWisVzdZ/2frZQadTo1Nc0vxuymP/rk3qkrt4GwC4C1gTlkEvM
         yMiqObgZMCbxSXk7auv+ArI65rge0vCfb4j61r/rmY5t4bsaIbSglgEkicQijaC03o5c
         DSm0cPrPgG0Ld/v7DGhZBGpl5FBe17omqqQI7ZQhWH/PMb3ZRQESe1MR/Aby1k8T7DSl
         b0iCf6lP05C/gxlHcPixem3dbU1h238A+lqDi/JGCJ8tQ4JGcSWiGNEKuBCJ1wdBs3ZJ
         O8og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033876; x=1796638676;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h0OiR11dYFQOB/WpsN0w7IvYSqdSwf8KJHuB5UZ5IxY=;
        b=YOlkTAsnNQ/dPxkpSzkylv4WA/i4OWKnXOl0PNGsVZ07FniX+s2nabeNIyMz5WApxK
         9R1XEa65pw6ocLjkC9nfB/zHRcuXfLSBHVgFnhg6UZmBnqQAjXzN665YusCmsTI9e8iL
         mB5kl/pvKDR9o417CG25nlyFUrWNThor2mxkqs5zTW28hOPbISTxm8egw2jXL3Oqir2K
         veD+OaeBf6HLmpj7xDokaexHFhrY8Ssf58Ti7ZKszpVozlnlMDPGT8+e4ZeUKl7z2B9p
         1ZQqadZVbVxNZlp1LUHp+GEn8Vd+UqN6hxUz0PFbmkd/RCQKU/slqUXeKpwx0XBUPbl+
         jkTA==
X-Forwarded-Encrypted: i=1; AL+hErGG0SF8L2Fm/gON/kfgJoVji2xt4FSayZB0AduwjLrTC/26BYCURV3UhMAQ/YU/agen71vBZxbbae7xoTzDEg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/k7t67rUPQ40jMzXqH23RkxIk7Y4J4rNf/W9+Cc7QoIEg+u/s/
	unpGABMloo8+csS4MefKbmZUj+zDeef1nVvaqkHQvX8mMO+ibVOdU4TvcH/Sdg+Nxvp+dI+5ZF+
	4HFXkfDv5RSUypatKAQ==
X-Received: from wrup12.prod.google.com ([2002:a5d:638c:0:b0:4b8:ac9c:7ce7])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e00f:0:20b0:48e:932:aefa with SMTP id ffacd0b85a97d-4abb27268e7mr45609103f8f.26.1796033875788;
 Mon, 30 Nov 2026 02:17:55 -0800 (PST)
Date: Mon, 30 Nov 2026 10:17:43 +0000
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAEhNDWsC/x3MTQ5AQAxA4atI15qYIYqriIWfoglDOohE3N3E8
 lu894BnFfZQRQ8oX+JlcwEmjqCfWzcxyhAMNrG5MZZw0BVl648FlY9THUpqMaOioC4lyssRQro rj3L/27p53w+2aa5pZgAAAA==
X-Change-Id: 20261127-drm-ioctl-return-i32-47887b37769f
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=732; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=5YO3Hmn7yp44keQzosdPN9wwDPvLioxy7aEJaJF5sUQ=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrDU1OaP2QTx2P+EpReErd3K2NMr/XqbC5XlRSQ
 SDOQsZle9KJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaw1NTgAKCRAEWL7uWMY5
 Rue8D/9DlK8EyFjCtBXZ5yhhhKqbXxtXfVL7ZtEt6zDM6y643lsTssJyRgvgLKyFdBn5eusmxrH
 hsWWu7oLonC16826xTC7YJgd3Tz0Li/wJLVcJpN26Yc99wMpslsKUUlS7pz58uzy4REfdqSpaw4
 M16jXuxRKIpZ26EBSWk1tBkJWYx5eo/55WREDVYXFgG7l24/DyPBTO2CUgcCsZuwhMPlXCFBwnh
 /2IdUEph3gWoR5mUtDxZ2ckZo0jthnEk7P2iDxaAkwMDwu0Z4y06rZH7BH+2H8mh0ldQk+IURl/
 nJJZq9grlJQ0fThtwIEv5PEmWt3ANVpPhohkY3Hjqgsv2jb7n5HSi/46DEmYIMPQwiTHtCVSFcy
 Vv39bD5DAZ38B7yRVTEqddFoolTQ+OF3/T9+DXb7fel2vz+Wihb6lo4W2re2HewTH6RVUWnG2Ng
 shc/4DF4kIOB1iRs9sJSl7fH14kNRQhBDspHxmlnDY1RdGfGDlef01ZBJJhtElQhKJd9qZww6TF
 tou6CPsKq2Li1C6gu/hjYbnx0XC2KU87FHISRw8VvpKqcxBKd2mkTRxew7NATqvKddOa92SvuDX
 AzvpPxwhsi+hWaUoKO/M8RCn+WKQ0pCQgk6h6rnuqikwNlighmwpy7KMmuvbWRZCAMwazDeEFpm bNqk9zRKrrH/bEw==
X-Mailer: b4 0.14.3
Message-ID: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
Subject: [PATCH 0/2] rust: drm: ioctl: make DRM ioctls easier to understand
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, nova-gpu@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"

Two small improvements to `declare_drm_ioctls!` motivated by questions
and feedback from teaching my Rust for Linux course.

Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
Alice Ryhl (2):
      rust: drm: ioctl: return Result<i32> from ioctl handlers
      rust: drm: ioctl: document declare_drm_ioctls! arguments and assertions

 drivers/gpu/drm/nova/file.rs |  6 ++---
 drivers/gpu/drm/tyr/file.rs  |  2 +-
 rust/kernel/drm/ioctl.rs     | 57 ++++++++++++++++++++++++++++++++++----------
 3 files changed, 48 insertions(+), 17 deletions(-)
---
base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
change-id: 20261127-drm-ioctl-return-i32-47887b37769f

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

