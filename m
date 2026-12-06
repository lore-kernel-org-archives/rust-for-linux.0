Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601199;
	b=pRcGHsEIyZCMcYBwabZ4p5gN9pRK2PvN2nzXib1pep3b3PVhVbY0BPlptuUIlzKDi5o7
	 q97z96a7TZy12yMFx5PJ9amke0ImfCmIlCjdb3RmgnKlnJrRKypAl4VZktB97jBjasMtv
	 Cl+VBe+04bjG3x1RLH1cvFS1Hj+mdL3FZ2Jfwv+6HETXuq+oUQpqhfeqLxWXeAHmN6B5N
	 KGepbeTYw5FPc6RD+97Myt4A622DpZPtUdFDarkF9vjcOzQAjEkDIk9FjkhJjjS5l6p21
	 /88gbNZAEZCqsSwDoRYAFRBe4jliBI0KpQ9zU1GStlkXXM4Cy6YvsPTjMMIg95a+v+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=sT9ufp+luUpzlnjGdpsBpxc5fkEKfkwHuj8E/ib85aM=;
	b=hNXk8nJFbBBaDVqDByjso76tCaBa+t/nSjc1Ygo5ow9FRYTx8eHmb9Usztk6QU7sMyH0
	 /qpRbrNWST62toVWJdFRHiPa1CYijC+b8UmHYR/fAmFJx057E1PXW3VWSkJH+6pKRDeMC
	 m9ymlsY/D5usyr9SyFluo56V6jEpdvNFzbJzuyv05D9ayR7sI5DO4Kte8OwG2u8yTKm8Z
	 +3P1FK2j1NE0btV7ExxpYua23KYvRbDb6OMUVvCNvKLWXoeG7cGrT7CAedQQ6HFSUmgqE
	 lUDLCRTTgsynJdE7L1jNjcr/BFQzTIXhWVIFzqc1Tt30dMwaN5Dg2EMnkDJmJxhaktw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIftMCBA;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895BA606A321
	for <rust-for-linux@vger.kernel.org>; Sun,  6 Dec 2026 23:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 895BA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIftMCBA
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1737143b3a.1
        for <rust-for-linux@vger.kernel.org>; Sun, 06 Dec 2026 15:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601198; x=1797205998; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sT9ufp+luUpzlnjGdpsBpxc5fkEKfkwHuj8E/ib85aM=;
        b=tIftMCBA1TudwVEzhmyhtDEYp59Hh9edSo2BUG3eYyBwt2CBm4RngKxbXtZZEEOsym
         wJRHcrgqxAzN/f5XzXeCkE3DHMNBRIYvwZNRWT/QStHGaZg2dgj55hqRXph9eTYMtzWn
         cFrCaYWyEiyvNbSJPoT9w4F9RrQoATMbDtM8pHRjEsEZQJcqrtK/okfGUXkyUVuQ7Pv7
         zvMMO9oQVkJoicFpECIzsyDixOrxyy2Z49ZbaNe9X1Vf4c8qSJBqQh0rFh1brIy2bFIW
         kI2zThipZfW6enItgsiYbSfEnGYfE01oQti0gViu4Nsjm5/QDg3/CMLvHNEM2EyQ8S4+
         HVfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601198; x=1797205998;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sT9ufp+luUpzlnjGdpsBpxc5fkEKfkwHuj8E/ib85aM=;
        b=LANmHbsJg55YpKNC/C02ymBpeSoBIIvoePh5I0CPn+HjJ0ccBHBxiiokMMCsAtUUUI
         5jJi13qDxrjhDOTmMw9N0bAh+YBKC0Y2bY5X2VZ/eG98pBtjVMZmVl7rB/KopVo8oKeQ
         InDEDWayBs96F//NtocqzYEXlqMdUtu2IfYMBHD6Ku+Q4rOPDil/Q30BNP/4Q28PORqj
         oYTtiIGHYkXzHLKTOY0lL13Ny5tTOBm4ViYNrLH1DQGoPK2c56cdJLxrq3Psa7hLPfwW
         TmmOugT+jTR6Pv+Wg4hfdlxL9TaI+gF5wsp9UPv00ovAHnySPJj+KRoly6P/Z2T9vCe4
         bCNA==
X-Forwarded-Encrypted: i=1; AL+hErFfEn213kdh8CmZee4YfNL8/b7dmdkwepV+WPmsLunGdmVpQ3fAITJxX5bZtXZ2R95De6VS8l8m8XKNLMEyWg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8o0warLDdf8MRYwbNVqUvhuDqo/z293bhIoFNyEpZX6kOg1msZ
	sHK5KRbXKav/hyMqPFXfT5LKR0bilfKI/lY7WySE2V3ohpp/a87tckmx
X-Gm-Gg: AZFdTZe4JYtSkVTxx42gAFHdwdGXrZeCEdBX8hsifVnPPmZxyHESHRdbgLB4tE05W8G
	eyD0KhjvN6Xn5cd0gVDvCb5pf4eFtcBicFqslg4fcH/ozImJv1bm90mtNYSrN1PUGKqv5tV4/bZ
	BuhFe1GwbXkHdcqBP9rGch/YgyOytwJ9nPKaoRubHcuvNfeWL9myefljUVhJTD04mXAC0FHgyJY
	q90pP9q6vTGh0FVdoZfzzG/cLr+fgGGZKi82elx/qZsrmXOqmDm2HdTpsxezLK6Wp96SR5S5sJC
	PbWoXkwI+avmAwEc82b+xnoprgoeZOLXCgp5lq6N9mYfEtRdzEHLT4fL5Nm/pWn03etH+PiOl1Y
	rvXd2QXt89NVO6GqffGjTkmxRz/IAxubg0FgzIRgU5Ke2eTHYLu2gGkYQB9UUNFCIRRrrKGsJ2Z
	2E7hwg8F3GCMJJpQ1+ktrUc1z/UZY6WhV+vHNRXUphHaknSXTjASiqlJg5InCDDK6jw8nxWejba
	T3xk03wbgsOUgBRt1qCwStqJpOHBxVWpcIPcGNydb8erfZ/MoK9oh5Hb2Yh4cmuoPOKcYMv0k/8
	dgSTEI325hSU1WNWkDorEWtYpE7DBw36IsDWCZwznr9uDL9a5ij/3tCW/oocwOYk9Y4jSwi9J6o
	VRLmtpuZ7y4ee0LCQdobctNb3uiUzDazU31m6IL5vzm3NK4LJLC/BNbLR+jXVWuJIDFgVhfpkDf
	VAh34hNZjk/W8=
X-Received: by 2002:a05:6a00:2ea5:b0:8e0:d2ac:6ed1 with SMTP id d2e1a72fcca58-8e0d2ac7518mr3001742b3a.19.1796601197851;
        Sun, 06 Dec 2026 15:53:17 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm4727576b3a.9.2026.12.06.15.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:53:17 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Subject: [PATCH net-next v5 0/2] rust: net: phy: pass &Device to callbacks
 without exclusive access
Date: Mon, 07 Dec 2026 08:52:56 +0900
Message-Id: <20261207-exp-phy-rs-maybelocked-v5-0-d4aca7b67e1f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFj1FWsC/4XPyY7CMAwG4FdBOZNR9hJOvAfikMWlGeiipFStU
 N990s6lg1TN0bL/z/YbJYgBEjof3ijCEFJom1zI4wG5yjR3wMHnGjHCFKWUYBg73FUTjgnXZrL
 wbN0DPPbeSa01h9IalMNdhDKMK3xFDfS4gbFHt99OetlvcP3iLrNVSH0bp/WGga6J/9YNFBPMC
 ePOaSIl6Mu9NuH55dp6XTKwLSN2GZYZqo3wXsmTVfaT4Vum2GV4ZgTQEzcFV8oUn4zYMEztMmK
 5RpXaUGKtLP48Nc/zDzLPvSOtAQAA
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

---
SeungJong Ha (2):
      rust: net: phy: take &self in methods that do not need phy_device->lock
      rust: net: phy: pass &Device to suspend, read_mmd and write_mmd

 drivers/net/phy/ax88796b_rust.rs |   4 +-
 rust/kernel/net/phy.rs           | 175 ++++++++++++++++++++++-----------------
 rust/kernel/net/phy/reg.rs       |  12 +--
 3 files changed, 108 insertions(+), 83 deletions(-)
---
base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
change-id: 20261110-exp-phy-rs-maybelocked-ddc59993efba

Best regards,
--  
SeungJong Ha <engineer.jjhama@gmail.com>

