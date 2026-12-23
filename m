Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045343;
	b=MOm1qjjJHncb/Vtbjaeo6TDePnwe2nMr4lm9t+5mk1OSrrUvY/jeyOeyt8EX3y/G7Jkr
	 dfAvqYFPfSpD6U1XoeN9LCnIb4ZPpHOKIYsWaFDpEySbWDPwE5T2rpGFyv2H3+Z1klqad
	 AJTkGubgyUpRIQ4tzEboifvaMNeCBEVYzmcSGLtK5TA1ciBJ+hMIJ0GrkUEpoDxQPErJS
	 M0dBOy+BDoodbxo1I4eTbO/JjCSo235iT2/lDUyP4TE70agrwG+hx675WnSdpzLpeVdtv
	 XdC1LajWOyDMlBjoPPGJndRDsbpqD5xR8BF2XmPisg1iL521KEElRfmrBrKcLTuARbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=G2m8v9zQdMooNj3kVtH9n/kOl5YQPSgWk2N9fI6vWis=;
	b=LX5T7YWFIyV/z1JrMjqbNFqfM1k8PK+vslYHvtqEU6ZDsOlrtwPLuYU3qCbjLWS4O4Ka
	 2Xdbk678TwaMaqlw8DAnxt7S0fxVSFiOkIUe70DYjsb8NDLq5uRKVcOACOXPbTOOG5Ujy
	 uNsRoPEVzDUbjtQ6BtaYv/7/38MBBScwHwygNkOXovbid4x+K0lmU2qXxFZAYt03WHSct
	 zz+13405GioMJUEj7hlXSIz1ViOlQyhqpkJzVKSCzGAANDjETWIXW7EzmWsHcN1G3a5za
	 ZEwkqcjnsEq9I2jh0c+wZ2zZAgwqx0SJNt7Gzhd56+mkkFAXMKWRZ9zkIx1rxoIOufA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llZ1U79K;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3167C606A31F
	for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 17:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3167C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llZ1U79K
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c71ef500aso160781785a.2
        for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 09:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045342; x=1798650142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2m8v9zQdMooNj3kVtH9n/kOl5YQPSgWk2N9fI6vWis=;
        b=llZ1U79KuOL8I857eUGNxW7jRMYMNR2A1FxeG7yAG4n/jCJfDEqcK7DVkI4oQvdqqv
         G1ou4yrPqkzDZOMR75SW98IGkXxb9mW9MWSWYxH2OLPijr/WQh1KAM0mUWDrmaOTcfsW
         W/fqQuH7FlSCwsqizfXJuJrxXshtrRl7KxZZUp1QwiiNVrObUrA8Mb57EbAo0e4ztx95
         KoQ9bPmWUUgDLuy4CAfjwSFbCUgGygqfLfKq5jkCgUDlHgkCflRO2OcSgfCQx6+RQGdU
         odiMO8QbHHaOrRaUimNALxsa8GvqQFDxwzm9hHm8HyzmAM1bTYFa63taCKdt+WiMyspU
         61Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045342; x=1798650142;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2m8v9zQdMooNj3kVtH9n/kOl5YQPSgWk2N9fI6vWis=;
        b=rudzXCWh28ZaORjBn6Z8/L6lVS+GRYOFnozW05hMnDYTYosJJbMNbBIo+O2mxI6jnD
         O+dh4kgneG02c+TOCBR9/7ceMcEKo/CPA4o83guti1ZOdnbhxwwMs4vq16bDFPcFeHUQ
         7WvnqYbj4GOeLXHg6e67TEE4vwBlHmS6tSqMm2TX6nHAHqyXMmPYgkYxKHFtxVLCUxP1
         8DSW2vlQv1hwF43csIWUF9SGPOv/n2/Y0qFcF9XydbnZONMadgH1pCRgd7fv8rtjM+wx
         zt5G4Y9nSKeyrbnIkxw7/tSHnSBnxVHJwE6Q9apcG5gzfvWg2zs3kkfxd18RXp553bK1
         7TQg==
X-Gm-Message-State: AB4q+uG8pwu+xoVAwppHYJepv2fS3Id3yA/nsn1eL8SuLgbH/s3LbL/2
	Rvo6W0nxq8L3Guv0gSHvvVPwV9HHF5o8CkxdJpqLwmPZ34F9lvQkQcqr
X-Gm-Gg: AZFdTZf3Gyyvo+9P2ektyPJZsRm0YUOx42DJkwLmG1Ycq10OroOxPpPCqNtUOjxmM1C
	0vMq2Ip/CvvU01h33N39R13loDcr5OaDSpFgq7yF9/FlXOCoph2Zb2rnh4qzqw8WZzAlX32vvr4
	Rw7Aganr/URdp3BGgQfC1rS7+/oSShWCYftdAH+IMqIZOQGjy1mWvT1f/2J8zDibpYcsiGIMoRk
	nUeM/L+PQ5tdLGTsWKtymlFQCJ+QT1HArjtjQJOKPjMqbHVGOg8DDEKMfEw2o3cbM22OlEBhf6G
	OUzB6Lvuu7nzVsLvicNnKpKa7KL61SMppN8GYawTsPaKSMPwCGuHcRq4X4kjzzZ2gLw1Da/laWv
	HKoG0u/rEl00EO1Fd2JQxvwuHBZIfBXmPUwKCkfQIA6DBnwEY08q2qES9EYmFdIkOx91VKU35+7
	O7TFlykQ7/zvB6z0tBliVYi6wTx4pxlYOLbzz7Jz6IK6HtqgFxiusi4xdfHMEEz52ces/NJeaBn
	WfanMDwqaZIIQd6/iAJw00N4gr6pWyzmVfPAijx/WQsPf7fFpmSvGL6aOlAR2ipaypaMl8MPAZi
	URlqpZtahr6bFuCB0yAllAq01JYEhpy/knkAtH213tsWWG+0ra1LkuIjtuYvlfcVO1qtadY=
X-Received: by 2002:a05:620a:c44:b0:94b:735:c063 with SMTP id af79cd13be357-9562d278e95mr1065118285a.26.1798045342098;
        Wed, 23 Dec 2026 09:02:22 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfa050d1sm1133134585a.27.2026.12.23.09.02.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:02:21 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org
Cc: rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org,
	abdiel.janulgue@gmail.com,
	daniel.almeida@collabora.com,
	robin.murphy@arm.com,
	a.hindborg@kernel.org,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	georgeandrout13@gmail.com
Subject: [PATCH v3] rust: dma: remove DataDirection::None
Date: Wed, 23 Dec 2026 12:02:02 -0500
Message-ID: <20261223170202.3897519-1-georgeandrout13@gmail.com>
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

DMA_NONE is intended for debugging purposes and is not a valid
direction for DMA mapping or synchronization operations. Passing it
to these operations triggers a BUG_ON().

Remove DataDirection::None to prevent this at compile time. Users
requiring a placeholder can use Option<DataDirection> instead.

Fixes: c2437c43cfb1 ("rust: dma: implement DataDirection")
Cc: stable@vger.kernel.org
Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
Changes in v3:
- Correct the Fixes tag.
- Link to v2: https://lore.kernel.org/r/20261222160254.2340035-1-georgeandrout13@gmail.com

Changes in v2:
- Remove DataDirection::None instead of rejecting it at runtime,
  following feedback from Alexandre Courbot.
- Link to v1: https://lore.kernel.org/r/20261219194138.1281692-1-georgeandrout13@gmail.com
---
 rust/kernel/dma.rs | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3427bc..19d05f667758 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -322,12 +322,6 @@ pub enum DataDirection {
     /// The device will write data into the buffer for the CPU to read.
     /// The cache for the corresponding memory region is invalidated before CPU access.
     FromDevice = Self::const_cast(bindings::dma_data_direction::DMA_FROM_DEVICE),
-
-    /// The DMA mapping is not for data transfer.
-    ///
-    /// This is primarily for debugging purposes. With this direction, the DMA mapping API
-    /// will not perform any cache coherency operations.
-    None = Self::const_cast(bindings::dma_data_direction::DMA_NONE),
 }
 
 impl DataDirection {
@@ -361,7 +355,6 @@ fn from(direction: DataDirection) -> Self {
             DataDirection::Bidirectional => Self::DMA_BIDIRECTIONAL,
             DataDirection::ToDevice => Self::DMA_TO_DEVICE,
             DataDirection::FromDevice => Self::DMA_FROM_DEVICE,
-            DataDirection::None => Self::DMA_NONE,
         }
     }
 }
-- 
2.47.3

