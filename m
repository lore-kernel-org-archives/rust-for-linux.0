Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956282;
	b=XF+LoBhFqk8UCHtC6BgPZDrra/qCCjEDunvqQDtjMQhTBnKcYqk52KQa1RJxGehABXpW
	 /20XULBYTw4qAJE8eLHfbmfsPj3W66MRarWiXu3L4tOtZ5pBoupnYhAiUWUmIlAFvZiGu
	 Zt82kmti1VKVjbLZJt50pgk0Jv3vbJx//w+GRp6v7LrKfQAicr20fcgi8MqaOMw4k81rZ
	 IE8y2M2SZHOsc7mh0vxf5LmsgBF8pzBuyfyUqoxNPIcxEeCRkt9xt4AZdtH7hdKx+a+Sv
	 wKwOFLi4Asn21cQWG+qNp7lq/7o0w7Tbm5ldgrRIsiPlip/FMyF8vzmmoEgi+6llVzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=knlm1rvE4cgx92h3y0SZ292EW/VhB46LtN+3sDwcr0k=;
	b=P2/qHgZyW9EOMyqzCv6bLJjOiRkvcC8SKicHeEoIsCDDtjfXvsTk7/svwzL7PejHkYfA
	 VR0z2223AeSz4QC/hpqJ9KlJIR+4XxnTGBR4HQKz1d4HQdKlbyyT/SJP2masKVaklUx04
	 trmP7Mk6plSrCodgAXpzGy+RzukaaUMQ0H/eI6YkOjCpFfNr37Shy3U+RnlBaGovFNBIm
	 1AUX8QZ/Qhdlahs7eRf0VtzREkRoL3EHWUg3bQ2cGxEqBkjuYDr4QrBhuJKY9JdFgT8MN
	 waRVMLKl0p64jKG9RVL604eRL576s8KqGFuNxjY1wg2rmE9GltodC0H1DP8659+Q6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipYsuGIf;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF47606A333
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 16:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF47606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipYsuGIf
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92110499585so9386706d6.0
        for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 08:18:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956281; x=1798561081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=knlm1rvE4cgx92h3y0SZ292EW/VhB46LtN+3sDwcr0k=;
        b=ipYsuGIfk5thTgNaGWo2YLH2TFekYDEz8xgh/0QNO8t1kKErqMGsHf0EKMVulX9I6g
         ZFTQXcCfWHTvutJHKZd8/9RpHsJNrKaUJbkLVi6nxniDSRgpvH0Vy0BqHgJuYUDWkjEI
         mPTVRi7vWkKsBD1V/sg0jVeuGcJWNTh1OORuSIlyMDQIA9cp+shFEr5YjFbathjqIMFa
         8ev6dZGDp0wPt4B1jjOBRxTZ/tkWXvDlgfMF/sDDkftM+G0R+hXqihn4Vopdxihn5UpQ
         WBsuKyTeb0YMqfa6hfqHWxipKwPYX2pZn2hW9FSFyKPl9wZeYiEIct2QI0TxLTnobtLo
         ry+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956281; x=1798561081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=knlm1rvE4cgx92h3y0SZ292EW/VhB46LtN+3sDwcr0k=;
        b=knGu46L6BSVZ+w4xUxj3iY/O+uTHWjjcRee1Ypt3WXO6yXYtUseNbh2/1YUXdASbnR
         gQ4bLqnVAKwbEE7mLMr6aP0FVDOzIGVZUAge4u8X1ibWy06krq5xG7VQfLAJtunB4nM8
         B7ujQQP9JpLOc8tTItg7E0ZItHoHCuZdwx2Mk2MgpjuuPUlyvUd1ncQguV3n6ADFQLZN
         7rpB41ciDzjL3Rw93o41/9l6ZXcq4Bv7eKtBAW07k7aT+X9ioltPezaiGka+Z6kaaBqH
         iTCyGMr0Ti1jw2lOQXk5EecAr3pHakdm1F1S37LKdwrW9FuPRaEeEzkDpBVxTN96hcN7
         Fn/g==
X-Forwarded-Encrypted: i=1; AL+hErErHp11NXk35FG133KgIj3vHS7FYjwgZW7UI/tDqKJDMqAo7Ja5Oif7SLsuuSfy+CnbKdgrZei+nEAK1h4Mvg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG8ube+lsxQ9Abed+UINv4hPBs2tA75xaCy9Fca7kPOHnuBqbYx
	SL79qDMeYj+VYnPLQyxdVvh1CiC0BdyKzAhp7+KbECm+XGBRU3edi5pJ
X-Gm-Gg: AZFdTZf4rEQkGO90/QtiPUuRAmE5bNaA9fomqlA4Y8Ld2hTl317nj6Z7pt8VYI6rp3B
	5o9fQX52XNDId5xviQ/JUgWHPhPXRc+e6YtHn6dn9UxsrjGJuvYPwsc3j/g/pSOaKzi4P3r3/jh
	1Lq0o5d0usyzhbCQsAEs4NuMpsavLCCU6soDN1lm/JYGVbsa0ZIV/K7qjCA2HBvta+OygfA0O2U
	fQIzuDs/xMst6GCSKLga49+B7zIcpWly1F94FE6lIVK9//JIHIshdUpIjGdVo55lFzqX8PvTQrd
	feVkHWr8vseVrF/5y/7hq76iqOemK0zJ+cMB2TpAkOrc0y+tX93aV4OBHIi2mCMz39SB/k1/9GI
	crc1kMOdTB1VqhsPXPL6K1iJR/HsciLvdk3Yy/p1fp+TmhSoSYn7IOPue29Bfr1SxafP3wgyV4R
	E2/ae26wCJ31NEb6gAeK8iif5XLRcVKLRp615m2pB3XAsb2s9y6fKBcsVG/hCYhsXPFcHiSEDHs
	OiJBDfW4D9R3XygGoO8ffXz3nR116WhNE/Faex2CkXZozcK9JCn5chX3KpIGVgSi7FIOwta3SJK
	w1haKU/Jmk6FxynU3LZuReX88mckRQeN5C5J5Hk02G2PiOzmC1T8c+unxhgynwaOBHub1nM=
X-Received: by 2002:ad4:5745:0:b0:924:80f5:6958 with SMTP id 6a1803df08f44-9249fbf0b70mr51681206d6.8.1797956280978;
        Tue, 22 Dec 2026 08:18:00 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92495da04ecsm42006626d6.26.2026.12.22.08.17.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:00 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org,
	ojeda@kernel.org
Cc: bhelgaas@google.com,
	kwilczynski@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	andrewjballance@gmail.com,
	linux-pci@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH v2] rust: pci: reject non-MMIO BAR mappings
Date: Tue, 22 Dec 2026 11:17:52 -0500
Message-ID: <20261222161752.2552094-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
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

pci_iomap() can return a port I/O cookie rather than a memory-mapped
I/O address. Bar::new() unconditionally wraps the returned value in
MmioRaw, violating its invariant for port I/O BARs.

This issue was previously identified in the proposed port I/O support
series and remains unresolved. On x86, accessing such a BAR through
safe Rust can cause a kernel page fault in rust_helper_readl().

Reject non-MMIO BARs before requesting and mapping them.

Verified using QEMU's pci-testdev on 7.4 (c912c0c963de). With this
change, MMIO accesses continue to succeed while mapping a port I/O
BAR returns EINVAL.

Fixes: bf9651f84b4e ("rust: pci: implement I/O mappable `pci::Bar`")
Reported-by: Andrew Ballance <andrewjballance@gmail.com>
Link: https://lore.kernel.org/rust-for-linux/20250509031524.2604087-1-andrewjballance@gmail.com/
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
Changes in v2:
- Drop the unnecessary documentation changes, following feedback
  from Alexandre Courbot.
- Link to v1: https://lore.kernel.org/r/20261222032316.2324296-1-georgeandrout13@gmail.com
---
 rust/kernel/pci/io.rs | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/rust/kernel/pci/io.rs b/rust/kernel/pci/io.rs
index 953e16735c6e..0c08281f82fe 100644
--- a/rust/kernel/pci/io.rs
+++ b/rust/kernel/pci/io.rs
@@ -8,6 +8,7 @@
     device,
     devres::DevresLt,
     io::{
+        resource::Flags,
         IoBackend,
         IoBase,
         IoCapable,
@@ -197,6 +198,10 @@ pub(super) fn new(
             return Err(ENOMEM);
         }
 
+        if !pdev.resource_flags(num)?.contains(Flags::IORESOURCE_MEM) {
+            return Err(EINVAL);
+        }
+
         // Convert to `i32`, since that's what all the C bindings use.
         let num = i32::try_from(num)?;
 
-- 
2.47.3

