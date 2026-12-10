Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886631;
	b=SZ51dyrOU1c4fV0738ZMcCMnt8dgntu8Q9s/DzsJchf/LmYAxCOfVsVYJsq0R7FgSDlV
	 QnJlMppzpN4b0OArmD3Awb3AM2AWShHsZopDTIcSXAKVEY7SGCfwb31mRdIRcwN8W5m4I
	 tuFrzoe+sUoSE9xoKPNC4RHOqRJ/5iydiNCKxE9q6GcnM6VZJN5p2+1KZwRyJvsGbWFyo
	 hD9HZZaVxmWtf68Uuo4/QU/Kn20fj8BmLXU1BJQPhrWxIu+tJRCT7Hv1QIauHxKIWvoxO
	 HcXc5cGk1IV3cq8b4gwIBBYal5cpOuns49eFMX7kRvuk/LqNPQGdTtXYmCV5FT2AXgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=rA/9ZW6tYf8CFX0u7qXOPgtYlzJw+l/Kq4b69ounW8s=;
	b=u//e0U2Alswj7lDGZbNRDPMnUmMrXE5dLz8PxdlZM3L/NUPRuvd7Ol9SgJPFZDZdz8IR
	 RDHJlwy9E8J/U3LkVSsGtiHSsTQKM64eYy2eSnYdI9TA9SLvnyUq2GEJwOIWM6Cpk08pt
	 4Z64Jizns07ZBbz0x2YZj4BGpzu8dKr3r6p/vClezZRwcYqUiDzTPedXOIsVNGFvNCgog
	 2l72r9mA+buHxFGqpOpzXuIHzuyf/4v/f+aKLQQej0Q9e/VuuqN+B8t3FvDviaOdCuFVj
	 +l76UwPpeo363+ivycMQAWKwpExlfQG5kKPoeuwqEHhRCRBKBqXmmKKY7+nN2ZChRDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4SeqJfm;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06264606A33A
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 07:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06264606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4SeqJfm
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso679115a12.2
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 23:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886630; x=1797491430; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rA/9ZW6tYf8CFX0u7qXOPgtYlzJw+l/Kq4b69ounW8s=;
        b=s4SeqJfm66SKxAK5cLuhPEZKE0msEkOHtb/vfBv6oyzc5S6lmlgEIQw1NNFjO6eDlV
         D+RcjE9iJ2US4gU79bn76sxZIQu7QUE60xslxKXtThYmeoym4hHtS4Je1H21bhnY9LA1
         S+682rKP/+H0Wb9p2vAl4m/uxlYarHfs3vC4pryXXemkrLhM+TX7QnLhVHV0QcUXB9FS
         4WYZKBAtinWUpTG0lDdjryem/LlV4t876gTW94hxky1lcm/6fTkJFUzhKv3QU5KcBVJR
         DuZALi78W2P6VRSySbfePMqQ1M29xi6BA3mYWeZfSOWQa1ObfESpyR5HVimQc4TsCYcP
         7Tvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886630; x=1797491430;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rA/9ZW6tYf8CFX0u7qXOPgtYlzJw+l/Kq4b69ounW8s=;
        b=Xdyp2SbsgpZ15Io103m1uSDPoSamRM3sTo1EzWITmBcLDp8wkbQrL1aXPgkK+eRp6G
         zjAgzc2JJ6es1XxJgBdr7aEZHgtFhdSyw+mYVxoxEyqUu++ECq7wCmJn0azhWQifC1Pu
         8TmDLxnYSrOtDTYEX+LZDDedVR1W7wbQSHt3mg3jDQ2bPpnkXwDgg3I2/FLz4aSlERV5
         N7afhXQzTg4MT97PPe91TGm30rVig+y5K53VrhDvPDCjy3ScYlm3Y8kgJaFM1y7/AWGk
         rlwY2Wv+M/K1aJwyU7+AHdT5st1ysfR153DX8g4EqEhGMyw5GZ8aKp8MFOkG4MoDfS1p
         mp4A==
X-Forwarded-Encrypted: i=1; AL+hErGUlvmuosJQyKxGy93obeqYSC8fYJ5vDfV5BgTPGUsi2UF5NuDqOlntn/RjXEIMkWVOqlMLKxwOKMTwsMx4VQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9mCngqzw6J6vsYqHtxNx/nGuIzagYCd5LrJ12l+PGiM9XK/K6O
	iMg/ZpD6VmHK4m324qnjdU0/f10Q14sunQuz+d+y3q0MVcOm2X78s5ti
X-Gm-Gg: AZFdTZdb/DI70Y2KOye3Y7BzFmOX0Sn/rG3n2wDWTehxHULwXKSxvjSvNZEm0zJNRYK
	henQoz6W6ctWn0K9uFp+GtLwUM7fxf37CmG3R+MbFqmH7fyrj517z3PDMe72bnapPjbW4UEdNpF
	VGEJi62n5H9unDX9pDpCTiA87v5IsssWmw1o/2SNxBtdi2v3Q4yBREEocgUTy7J//YW/pqD+Ou3
	r1OxB+ZqMUxI7eAl/VhMUXZyBKMN9sIJWqaFYHdDwzx/JSTyxdohaqkel1UnQu9grSU242LKxtJ
	H6bf87qvzbvGsBx43JsB/L6sh7EqJUb/kYvLLUpwe+OTbr7ti6nXFHfhF9KZgXS/G57FNGVlAkA
	6Dq6iPZg48OCHzp4axAGdqvmKfvszSMYsB+DBQ+h7dT7ebi9pWMVPtJVdVVxDasCqROfEO5lS8s
	qQu/AVN+JyhIU/t248q7YA7iJ0OQyMUbSrh0s/7zLyr8pH4ak60HxWgTCT2gzNmkfTrII2OnkSR
	1fdmUObnS/UmeSl7vAZx3M+9SBKKevoXK+As907uRBuSdg8WQhAGVmy0Pf3hCR8WuKcFTDxCFfI
	FQzpfE0EH/zG1hfYSKFcKb4wiZC3CKajjZ+cSKytTKH3R3VfV/YFWWVizldrj8l4IptoMmXj+hv
	etVr5QHrVcUxueGUiQWWe9wZvdo/Ajqsu+IDIW68ezH5CqTS0AFRXnzU=
X-Received: by 2002:a05:6a21:e01a:b0:414:2b47:9f88 with SMTP id adf61e73a8af0-41c5c7b695amr5340898637.27.1796886630188;
        Wed, 09 Dec 2026 23:10:30 -0800 (PST)
Received: from [169.254.3.1] ([143.248.188.96])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b59sm2952878a12.14.2026.12.09.23.10.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:10:29 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Subject: [PATCH net-next v6 0/2] rust: net: phy: pass &Device to callbacks
 without exclusive access
Date: Thu, 10 Dec 2026 16:10:20 +0900
Message-Id: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFxQGmsC/4XPSW7DMAwF0KsEWleFZkVd9R5FFhroWG08QHING
 4HvHtld1EhhdEmQfPy8owwpQkZvpztKMMYcu7YU6uWEfG3bK+AYSo0YYYpSSjBMPe7rGaeMGzs
 7uHX+CwIOwUtjDIfKWVSW+wRVnDb4A7Uw4BamAV1+OvnbfYIfVnedrWMeujRvGUa6bfx3bqSYY
 E4Y994QKcG8Xxsbb6++a7YjI9sz4pBhhaHGihCUPDvlnhm+Z/QhwwsjgJ651Vwpq58ZsWOYOmT
 EmkZVxlLinNR/npK/DCPHaWRhgrDeaqc00GrPLMvyADuNH8z0AQAA
X-Change-ID: 20261110-exp-phy-rs-maybelocked-ddc59993efba
To: FUJITA Tomonori <fujita.tomonori@gmail.com>, 
 Trevor Gross <tmgross@umich.edu>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2

The Rust PHY abstraction gives every driver callback a `&mut Device` and
says that PHYLIB holds `phy_device->lock`, but phy_suspend() calls
`suspend` without it, also right after the state machine drops the
lock, and read_mmd and write_mmd run with the MDIO bus lock held
instead. This was found while auditing the SAFETY comments of Rust
abstractions against their C callers, and confirmed with Clang's
context analysis [1].

As FUJITA suggested on v3, the series uses `&Device` and `&mut Device`
for this instead of new context types. Patch 1 makes `&mut Device` mean
exclusive access to the state that `phy_device->lock` protects, fits the
method receivers to that, and documents when the `&mut Device` callbacks
run without the lock. Patch 2 passes a `&Device` to suspend, read_mmd
and write_mmd. The generated code of ax88796b_rust and qt2025 does not
change.

The audit, the patches and their changelogs were done with an AI coding
assistant (Claude Code, Claude Opus 5.5) and reviewed line by line by
me. Compile-tested only.

[1] https://docs.kernel.org/dev-tools/context-analysis.html

---
Changes in v6:
- Change read() and write() back to `&mut self`, since C45 access goes
  through `phy_device->drv`, which `match_phy_device` cannot rely on
  (FUJITA, netdev AI review, Sashiko)
  https://lore.kernel.org/r/20261210.143843.900962606479825664.tomo@flapping.org
- Name genphy_suspend() as the method that deadlocks in `read_mmd` and
  `write_mmd`, and say that `mdio.dev` is valid in the SAFETY comments of
  the `&Device` callbacks (netdev AI review)
  https://lore.kernel.org/r/179683164889.3148.6648887731312234838@kernel.org
- Retitle patch 1, since genphy_suspend() is now the only method it
  moves to `&self`
- Link to v5: https://lore.kernel.org/r/20261207-exp-phy-rs-maybelocked-v5-0-d4aca7b67e1f@gmail.com

Changes in v5:
- Add that `phy_device->drv` points to a valid `phy_driver` to the
  `&mut Device` invariant, the from_raw_mut() safety requirements and
  the SAFETY comments of its callers, and refer to it from read_paged()
  (FUJITA)
  https://lore.kernel.org/r/20261130.184633.1152374256389299845.tomo@flapping.org
- Say that `Device` methods taking the MDIO bus lock deadlock in
  `read_mmd` and `write_mmd`, instead of naming read() and write()
  (FUJITA, netdev AI review)
  https://lore.kernel.org/r/20261130.185431.878720321458571811.tomo@flapping.org
- Link to v4: https://lore.kernel.org/r/20261126-exp-phy-rs-maybelocked-v4-0-16f9a10bb579@gmail.com

Changes in v4:
- Use `&Device` and `&mut Device` instead of the `Locked` and
  `MaybeLocked` context types (FUJITA)
- Keep `read_mmd`, `write_mmd` and `match_phy_device`. Pass `&Device` to
  `read_mmd` and `write_mmd`, and document that read() and write()
  deadlock there (FUJITA)
- Make read(), write() and genphy_suspend() take `&self`.
  `match_phy_device` can access registers as C implementations do,
  while read_paged() stays `&mut self`
- Make the getters of the state that `phy_device->lock` protects take
  `&mut self`
- Name the fields that `phy_device->lock` protects in the `Device`
  documentation
- Say that the phy_mii_ioctl() path is outside the guarantee (Andrew,
  FUJITA)
- Link to v3: https://lore.kernel.org/r/20261117-exp-phy-rs-maybelocked-v3-0-4e183a7366a7@gmail.com

Changes in v3:
- Give `suspend` the `MaybeLocked` context, and make `genphy_suspend()`
  available in both contexts (netdev AI review)
- Move `soft_reset` and `genphy_soft_reset()` back to `Locked`, since
  `genphy_soft_reset()` in `MaybeLocked` could race with lock holders
  in `suspend`, and document phy_mii_ioctl() as an existing PHYLIB race
  instead (netdev AI review)
- Drop `match_phy_device` as well (netdev AI review)
- Fix the `get_features`, `soft_reset`, `read_status` and `resume`
  SAFETY comments, and name the context at each `from_raw()` call
- List the exceptions in the `Locked` documentation, including MAC
  drivers that call phy_init_hw() or phy_read_status() directly
- Link to v2: https://lore.kernel.org/r/20261115-exp-phy-rs-maybelocked-v2-0-8fa7897a0352@gmail.com

Changes in v2:
- Keep `&mut self` on the moved methods, so that `match_phy_device` does
  not gain register access (netdev AI review)
- Give only `soft_reset` the `MaybeLocked` context
- Drop `read_mmd` and `write_mmd` instead of leaving them `Locked`
- Document how PHYLIB calls the `Locked` callbacks, and fix the
  `from_raw()`, `phy_id()` and `genphy_soft_reset()` SAFETY comments
- Link to v1: https://lore.kernel.org/r/20261110-exp-phy-rs-maybelocked-v1-0-3023cc9055e9@gmail.com

To: FUJITA Tomonori <fujita.tomonori@gmail.com>
To: Trevor Gross <tmgross@umich.edu>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Willem de Bruijn <willemb@google.com>
To: Simon Horman <horms@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>
To: Boqun Feng <boqun@kernel.org>
To: Gary Guo <gary@garyguo.net>
To: Björn Roy Baron <bjorn3_gh@protonmail.com>
To: Benno Lossin <lossin@kernel.org>
To: Andreas Hindborg <a.hindborg@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
To: Daniel Almeida <daniel.almeida@collabora.com>
To: Tamir Duberstein <tamird@kernel.org>
To: Alexandre Courbot <acourbot@nvidia.com>
To: Onur Özkan <work@onurozkan.dev>
To: Andrew Lunn <andrew@lunn.ch>
To: Heiner Kallweit <hkallweit1@gmail.com>
To: Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org
Cc: rust-for-linux@vger.kernel.org

---
SeungJong Ha (2):
      rust: net: phy: make &mut Device mean exclusive access
      rust: net: phy: pass &Device to suspend, read_mmd and write_mmd

 drivers/net/phy/ax88796b_rust.rs |   4 +-
 rust/kernel/net/phy.rs           | 170 ++++++++++++++++++++++-----------------
 2 files changed, 100 insertions(+), 74 deletions(-)
---
base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
change-id: 20261110-exp-phy-rs-maybelocked-ddc59993efba

Best regards,
--  
SeungJong Ha <engineer.jjhama@gmail.com>

