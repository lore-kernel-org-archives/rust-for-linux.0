Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493245;
	b=5gF5v6N9pns4H4hTf40y4qN4fBxHUWgQO5s5RVAxc7gaOpG6frkLbJCKbxoqqp100zph
	 0VB30dnNY0Puy1bVZt8zYOeyjhkm1sAupLFXNIZthAN6oYdQOuIsn/9uacBRmAbpa7nce
	 m/zBHlNCrJc6mGuxVJPlDX7JDJJy6Qv2iEFX9v8s7W+xSlaju9LUm/oiGeI4/V54Krf8s
	 rLHZun05JUXTUDYTAQjgoUlKMzyd5v5UNmyCZNsr+u7UztGG0XizxWbFS/t1zH21986sb
	 6MwLLSKMqOLV1Tms6OUJCN2vqndUAk7qw9l+ppI5sJTEN8F+JZxfJ9Dxe6fc08X+bOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=rv+tKufIQxR0NDTZD/hsQ//laBqMZmDKAH6+5MPNBAI=;
	b=ac9v9kTcUiSZN7thWnLsNLsgR5eK/Uwl8XtSWBvxdUoWzPuaMe/qZbuuQBkSBERtoDNV
	 kl7jLcyYmsbCDnrgM0dv0vZxhNj9ZwtiQkIe1tJxc8GW83qwfOUEePyE9AeKOhwTsb3kw
	 yQKBWX9daq6chEzdL1RqHDCqnSk0wLLQBAm76tbcOowOJBO+Y/sorPUf9d8zrIyc8ZnMu
	 fK3GMwjfFC63mXy1ZwoSBHwCf7Ltl+sLN0XhBBhjN6BgJ4WPsKhyiy4mBj9Kr62IhMUSJ
	 WpmZR/CGIDPZEC7l5oiY7Jc9ERwzTPuaFsN5Se3lAFIjnGI9VKpp3AT19kk6O3S23wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3D6f0kE;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA24606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 07:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3D6f0kE
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so421347a91.0
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 23:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493244; x=1798098044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rv+tKufIQxR0NDTZD/hsQ//laBqMZmDKAH6+5MPNBAI=;
        b=B3D6f0kEQcjFLuld6lA7pFiXeujTpNZmcXbNZ4T1sodVbW+qJQ25xdjQ2HOJ8gU2J2
         RYE73qUcDQD1lON5fGScVveORgNYOK1oWPSYPXa5PaQXYBDVgNEdTsH4iCAHgnfmnK1V
         X3SndfNqMTP2SmiLvXl0NzqdAKuTg0pUoC0xnv4UuA+krCohtDg82MyfdGAMkV2s5kog
         X7HdryABdfVHgK+gFi68mnZ/muhHDut7Mq87I7Z3q+gbrNaj0l7pJQlTGd36Vx3YxiHg
         oSWdr4CjIRG2AuGa5/0jWAqWAX/js0cyL7quqzYF8sh1s2CQKJso3AvlMVFCIxBTxGzG
         MfnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493244; x=1798098044;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rv+tKufIQxR0NDTZD/hsQ//laBqMZmDKAH6+5MPNBAI=;
        b=Rwbs09qs0+ek+rYmAAZOi1NjzXnMK1huZUc28Fd9ZwkaKaarRYl4XlveRiOlwyQoXq
         zqXg3R4GUmZxxj8ytAa4ppxbna5WW3dJO05bSG3wKXHhkZ+0uMZCjHO55g+gb974e/o3
         583y3SvO7YZ3k45gEIeSTyR9icAjx28LrK69PnD/4ss69fiZPsae24S539WGaFJ1DnZq
         NBvAO7WrLHy2i3a/BJJjdjp8mRSENbr2KL9NujRDLn0IKjudSriWwfYuGNBCMwsZOrnw
         IAPARZyeXBPRY2VP5SiYD6XZR6ks3sfs33GU1GQjWAWAUxGtfbepaxoIZjYE6njZnPJV
         69Mg==
X-Forwarded-Encrypted: i=1; AL+hErGdeIXJfvlcA00I8rIUIUTOyOqkqOc1KI7Vip929AsYRpxI1hjzaQY5PrS5tN03nlzzrFnyFaC0DXeJpzXcgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHwBSUwj6S/yTYivkjuPKFJZ6Q55cQFlxlpcOwLLhbfvszNbmZX
	jyTq3Gb4M6GtgrQ+P0HGcmo7R0bq5QaVmC3+mD/XPRt+8DZePWoztunI
X-Gm-Gg: AZFdTZfrZkgTo720hJ4s0sEiQF9V6GpTSdAuJRPsZ7ms1OSIXcyoyP+KoDKMAW2+Isc
	u0HQqUt7BL/tbQ+hREjYGd3s6XwO2DM7VbGockKTV1P8e6UNfK/NoOrLsV04wVFwQQPwNhrKcJq
	UsSw+c4JMRM2mLP2cSebblNndKt6laGPLG/KhoW4YDcQRdfGw1t6Stbh6VG6uKIjPlL8ni8Sxde
	8cQgTyFJSVhpYSFx5h/ICubZ/wRyn1Yjw+PYHNxUPhFQdg6eKUINj6IR76/QwPjDTEnJjuEuDJK
	te77aRO1YHPyvzFpvXldv9UrsPPbEf3E2bkqMlqyJLDQPBUBEh3GNfof/L+P9tUmFwb3ZuOerXp
	+ZrXcxQ/LLiOd8OdSu99+M4ici9z4VaVV72f5/Y1eVYRE3xQWHuBl0nyC49F2FIByCA/Mp68Wc5
	S46AtwVlrO/mq+O/kSlDKWKqjc4U+cCnQihnXPfNRG9Bldw4m5g30YiDmBT5J4rGq0HnMye5h/Q
	ivWvrwBDpz7zJxKAFd6kEz0GL7G2PLbiJf04v+XLuz/u3JpPF7Z2OpqN4WPQ9VH66ZPsa+R9FfX
	MW9WU6JxCsAJwGKPnYeznnJmddswvY4qkhfgFQafGxCizT+fxd8e7nIOKjFEHbxID6XcC3FUytv
	qcmggkpnmGPZBT0DEjVBZ9dFIF/WXJoRTgBTIvAis9br5glk=
X-Received: by 2002:a17:90b:3c44:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b96fe3ad4cmr777789a91.19.1797493244415;
        Wed, 16 Dec 2026 23:40:44 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59e2adsm7269819b3a.48.2026.12.16.23.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:43 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Trevor Gross <tmgross@umich.edu>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>
Cc: netdev@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] net: phy: qt2025: request firmware before starting the MCU
Date: Thu, 17 Dec 2026 15:40:28 +0800
Message-ID: <20261217-batch4-work-v1-1-c79d6dcf4262@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261217-batch4-work-978e25cf7392
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

probe() starts the 8051 boot ROM before requesting and checking the
firmware image. A missing image or an image larger than the 24 KiB program
memory therefore leaves the micro-controller running after probe fails.

Request and validate the image before the first register write. The
successful initialization sequence is unchanged, while these firmware
errors leave the hardware untouched.

Fixes: fd3eaad826da ("net: phy: add Applied Micro QT2025 PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Build-tested on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for
rust/kernel.o and drivers/net/phy/qt2025.o. A source-order check
confirmed that firmware requests and size validation precede the first
MDIO write. The exported patch email passes git am --whitespace=error
on a clean v7.4-rc5 base.
---
 drivers/net/phy/qt2025.rs | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/phy/qt2025.rs b/drivers/net/phy/qt2025.rs
index 470d89a0ac00..8bee36c31f87 100644
--- a/drivers/net/phy/qt2025.rs
+++ b/drivers/net/phy/qt2025.rs
@@ -48,6 +48,14 @@ fn probe(dev: &mut phy::Device) -> Result<()> {
             return Err(code::ENODEV);
         }
 
+        // Request the firmware before touching the micro-controller. If the image is
+        // missing or too large, probe fails without leaving the 8051 running from its
+        // boot ROM with an incomplete configuration.
+        let fw = Firmware::request(c"qt2025-2.0.3.3.fw", dev.as_ref())?;
+        if fw.data().len() > SZ_16K + SZ_8K {
+            return Err(code::EFBIG);
+        }
+
         // `MICRO_RESETN`: hold the micro-controller in reset while configuring.
         dev.write(C45::new(Mmd::PMAPMD, 0xc300), 0x0000)?;
         // `SREFCLK_FREQ`: configure clock frequency of the micro-controller.
@@ -70,11 +78,6 @@ fn probe(dev: &mut phy::Device) -> Result<()> {
         // The micro-controller will start running from the boot ROM.
         dev.write(C45::new(Mmd::PCS, 0xe854), 0x00c0)?;
 
-        let fw = Firmware::request(c"qt2025-2.0.3.3.fw", dev.as_ref())?;
-        if fw.data().len() > SZ_16K + SZ_8K {
-            return Err(code::EFBIG);
-        }
-
         // The 24kB of program memory space is accessible by MDIO.
         // The first 16kB of memory is located in the address range 3.8000h - 3.BFFFh.
         // The next 8kB of memory is located at 4.8000h - 4.9FFFh.

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-978e25cf7392

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

