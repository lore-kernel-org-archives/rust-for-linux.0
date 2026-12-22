Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909802;
	b=hGGxOxHk+UaUEBktE/8/uaMZpfvnhXzJHfyt8Lte+R6S800J9BFkuRk2GxCUsp0FJy++
	 7ixODaK84f2knlG3/NrOPgs23MWSqvgInI2OhZBdO02IxeueAGzMiZLyzZ3L9/9kHfExn
	 sdOJmu3d/OxnQ27pa0oggf69+rqGeWw1v1lUFs9nCAcBxgmpG09HZRiYd66ofjFP8r1lG
	 fjYCTRksmwdjKFeTZlkvWlSBo0w58hQYam/vJoMbBaiS3YmIibrNo7T3LDL3bhfa4unMk
	 VSZrI+KusxgxR9SM/76yqTA5a1P+d95R4bnTnGioTyFEoWx468mCCPhjYBzjfDHwuHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8YgiFtbpZQU/be8+hcrQd/NpDo5nP2GexA6aiHf1Zbw=;
	b=g23fh45FEsXUQkEWdbLeg4QaPN9Qs/6XFfuiAlsVK2TjkcFbHx2QEwR0h1Ial2U8ejca
	 rp4hJObOdNrj2TjfYxp/dBfo7oiwt6MShlxl6KjTHYKnLk7Xog5V+tPIcyNVvJTgbd/Lo
	 uvKbqm0dRkZQ3BAJn+HLTS1Qw32gI02ltHPoxiBfyMRCZPwdAPzhvaITI0vumcuHP8OXg
	 mPUoF8d0Je8tgcU0DJrNQYx/cOFCIAxYQXXaNbX3SD1Mc7GU1E1zsKyGrP7vGrxGDRv9V
	 AE6WJNB4unMdtx7Q91tmQ7wCeLg80pnySvQFVWGUceKK1ogQpoTI0+vxCzjKU6at/rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrFTvqTN;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8780606A336
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 03:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8780606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrFTvqTN
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9243e459b1aso9709676d6.1
        for <rust-for-linux@vger.kernel.org>; Mon, 21 Dec 2026 19:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797909801; x=1798514601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YgiFtbpZQU/be8+hcrQd/NpDo5nP2GexA6aiHf1Zbw=;
        b=xrFTvqTNAp5qMaSeXCo3Pc4am8bV8AKPPBxweoEb4DmtieoUHORkD0HYdB8dFLZ4cO
         H81SlQI87xErkyHnqQYhd3rD51Woi2c4ZtqPpnV8uczK/+SFN4+qgzFjdTfiwGNz9qCE
         Kj3EF0+4nKTou36IR8wYQoUnK+k2hFsRyiRc0QyX8DqFBbxMV000nggxnN0Ea33Zcy7J
         Il3CoeM1pYoGt9+4VA5tuSKnVLx0nfhhe+L/FtDLLARAOnJWepcn+k5tacwzvia2xi68
         LV1bxP4KptFktEHl9gXZLiOmmr64MQEhjgY9Hz/L7khjWzXEcYGP/YF3ItRKizp28iD0
         VBYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797909801; x=1798514601;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YgiFtbpZQU/be8+hcrQd/NpDo5nP2GexA6aiHf1Zbw=;
        b=qNOxVvP+6GPMlWV0wmVE9dj6Rn3Lo747YHHdp49YrC+K/98LT7/ogJlyPAHSYo5Xz6
         vv83MTVZyr6Tz8OAWMk/x2eHRb0JEizzrdnrnQjNDaEScQmgT3NR+fFMBtfL8acMSQnw
         wbhbmLrHlY+se7nB/VkbKHABt6bkXY+BBuFmRCycyz8KAqPEMxEkv4lbbZljIWWRHzZM
         LhIaf8nDkg55EnqemzuySZleFL7AHQPDu3BCkCwuVUaawMw6LepHXSVlZ1n/GHE4OqUh
         /n19xICT/SS3kyKyu3oZXxT9FGSor9VG7ct3NESP09UBmB9igVSXQhWTo3BWd+8Hktmm
         CPwA==
X-Forwarded-Encrypted: i=1; AL+hErH4LtNouZhYgzTiva3JEWgZPUv7kcxdj+RX711l8/YITOT76UkbULPBC4SlRyNCtED4bJJpeQ14Hb2AO685NA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFI2/XGuyxgYnw8Y/szsBKBmXQGVP7UniDqHN4OgeP1DAHBnjlR
	bXzm45/VAQk9M92zprqOqFc1O0eewBsG5mFZu7GIJCNirBrutBwjF+voDBrfClj+vKY=
X-Gm-Gg: AZFdTZcMxsXh/YoBnoCD9fbLaNMqIYcbN7LW/752UNxjfp2bCjFxgdxx70QPWNg7rrS
	CbFQb2sZOW9/QNiTpmgbf7wgHqnb1k5Z/+HsZXi67F94h2jpRzoCLB7R5xYvMqT77sf7swUTozx
	1vxjzAt/0+ua5Xa9yBJy52Qae+4QKo6wDxrQ4+wDE9NjL+i9fywX+rJ5W3ikFvhpjMG9yvX+PC/
	FBXOptFnhCyvZ4j2DA/0bUJ+Rm+zpziKIbk/2JPlLO3q6mDX43jywmih0lmfWeZR4fV3omBprT7
	w78q/94sxQp5uwBsE8X189PfS6ZccfT26ZKHcTX4OgRs+28W3zbgjONnJB5VS5VjIZjK4MSxNtd
	1piEZqjrZIy2H3NWN8SY5IO/joX2MfnmNPj3L4v6dCTu9Jzt29iyjd16a/EL4V2toveom5jKkU3
	OHSECxl/4n74wWZRDGhnng5x0FXn2dZ6ahipLCndPo/RE2o9qo+Gq+qFdvCxx1iFj0T9oDGNBcz
	WME+llvi7Xqmzcqm8LfyPBpPQpRAvOd+bAfCel01R6QGU2stiuJbZit+qV/zJDZKosuN7RKqYJN
	xMQv+uKr/7xOW2LogVYS0igU696zloILagF1eZO4ay1N3qR2MbDw4s4Vie39Lh3vDfAyrGs=
X-Received: by 2002:a05:6214:1d2b:b0:923:cdb0:d6c8 with SMTP id 6a1803df08f44-9249d049ef8mr37871026d6.33.1797909800835;
        Mon, 21 Dec 2026 19:23:20 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm63833626d6.9.2026.12.21.19.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:23:20 -0800 (PST)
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
Subject: [PATCH] rust: pci: reject non-MMIO BAR mappings
Date: Mon, 21 Dec 2026 22:23:16 -0500
Message-ID: <20261222032316.2324296-1-georgeandrout13@gmail.com>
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
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/pci/io.rs | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/pci/io.rs b/rust/kernel/pci/io.rs
index 953e16735c6e..a87e4f474709 100644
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
 
@@ -294,8 +299,9 @@ fn as_view(self) -> Mmio<'a, Self::Target> {
 }
 
 impl Device<device::Bound> {
-    /// Maps an entire PCI BAR after performing a region-request on it. I/O operation bound checks
-    /// can be performed on compile time for offsets (plus the requested type size) < SIZE.
+    /// Maps an entire memory-mapped PCI BAR after performing a region-request on it.
+    /// I/O operation bound checks can be performed at compile time for offsets
+    /// (plus the requested type size) < SIZE.
     pub fn iomap_region_sized<'a, const SIZE: usize>(
         &'a self,
         bar: u32,
@@ -304,7 +310,7 @@ pub fn iomap_region_sized<'a, const SIZE: usize>(
         Bar::new(self, bar, name)
     }
 
-    /// Maps an entire PCI BAR after performing a region-request on it.
+    /// Maps an entire memory-mapped PCI BAR after performing a region-request on it.
     pub fn iomap_region<'a>(&'a self, bar: u32, name: &'static CStr) -> Result<Bar<'a>> {
         self.iomap_region_sized::<0>(bar, name)
     }
-- 
2.47.3

