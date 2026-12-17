Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500034;
	b=J36pF1SjQI3qZW3YnWk51RJdv5NTcVuo/vOMe8lK75WUD+0+le5lfPMP48bvRBvL9rOb
	 A8QjfsxdYcsFYribvKGBF6uB+x+l9XbkzU/yRaIvrgeftYYFtQr8jEw6BoD6j6WvwQ5ls
	 eIk+/CyeKquaYXeJ3soX1vwW6pcXaCO58v+EQEBa8q8timUFXn/x5qt/12nCyevlbcewg
	 wLD404JMpx0nWkspPLdQxBVfFcn6jhRRE2WAUbtGq4gjaXWQ98jYh66YiR5/uoB3sQi7w
	 bHHMMm5RaOYsgSWkJ7TVu3NMmrdBErHZD3sfT8Ir19O2NtJKFi+iQE71tqXCqqwvHdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
	b=Qgig4tsqY+TTb7EFYKcelacWYIsmKkUG6avv8T910N49gjnxozIfwtY37RnOOiKrxYbo
	 iJ5C8DaZSzg6HgihNCD+3KuubsWZp9et3AmFUPnLCaPd9nui7majoq7krO8qwf7FgcCWk
	 6i3ltiEqZAbHJZ7FatSQzV7SLKjxkSpClH/LVp1ynG3vqGrfWthQ5QJiAJsEhHo0oiYPL
	 4zhLa6CcaInsTJdNEFkjiaoAzY6SNjk38GATuEbYhMjd0/RzzSZF3CLmkeRctaMnEQnRS
	 zM0IYVO9vstEeaK04G9x5Fv9a1VDYd0j6rJi2QpD+jxsqXoCRHCAFylYEi5YJsFD9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwL4Z2gl;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DAE606A329
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 09:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0DAE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwL4Z2gl
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfd7870927so295442b3a.1
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 01:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500033; x=1798104833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
        b=FwL4Z2glZtxvumzDz21vFD9QljA5Hm4n9bRfVVM2JYwj1/rTY0dHpQWNH2BvpoX7Rz
         iCqA2HNclYsCzuHsuYj7HgnTMOmpOae/jLP4szf1Ie3dINddOgiJInZ2pE1DkGyLL72Q
         BvRYc7YWBp03mUGdoA5BTwZ4MhQOJO6FgkfYHF9/GKxM43SDba8LZGxhcOKDGIBlzxnM
         Gple3LTXyJQ1NWpv/KqdP1Xc6cX8jEFJkPPdDbqLheBlzXWdhBTclfMctBla9cRvFDQF
         M92tp7XKy80a2/ORdpOvon5dcxhmIzdwht5T0RuLIQEnuJB+qWLNecy+t1WQgYCA0LeY
         niKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500033; x=1798104833;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
        b=hDxfEGw4seIUKneI65XvYq/tbjkzEZs2LYu19rw/D6iqZdL1BhaKTYTtAHCTQUZILA
         tBk+GzCu9DsCKRjI6Nvc8pgaeufIk2k/N7LrdC0c6xOesdp+wfWRR34zzhH5T3dM4pkx
         LeF8x80BV86mgguKDezabSVd9bTIDO8U+SbM13dt7s8QHjbU+dV/SY0oMM/LyLztOZcg
         VOn5fn1jUepVHdkJZF718i0OKrRqEd75Ngs7stKT/8BX8pp3Rk6h2PsxeVl3tB49Wkeb
         Dty6cMAzViFn5NnzHh+FsFGSs/y091CacpnPpNqTzgpDVILwqm1xljlYhTVNTI0d/F53
         wUvw==
X-Forwarded-Encrypted: i=1; AL+hErF0zT7dHS/Xp0fVoGfE7Cia3PPYyGxwQ12A+r0YhWDB+J4Sw5WPem1cWQNL3QVjbP+QLNlrTY1W9yKoonV0yw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgB90IePolIVhLh0TKpfv6PhTUVLW22wdhDqPD1dPWQWMpj2Td
	AlsMZR+hbfEWEji3e6uM5MxMFPYvI2CdF0AxB0IgTZZCa8dpwOQKVniS
X-Gm-Gg: AZFdTZfNLWktiDIy82RW5KuYKqnDcuA46iDwNtjon8k8qclkr37BpbB5NyuQuddLe4G
	xnp7S1MsPRZEIHDW8Aj5TtjEGgiul4kxnMNJUjKwqizu+vjnEn1PrlOZKKbnaHpychcxmLa+vvT
	5G4cSJppYq352xUlElkbICkXo5cIBGrSS0/vDeZUwg4+5+45uV8+TN51gqgG/R0FSBN9zOnqHmX
	H19F+Vz/kXEtFA09PBJUlh/Ql3kEnQaACUEdxcN7PGI9CJUMrGNGJ+TOgl78d0YodPZkPHBN2CA
	1hWw2J3LOe+QIXgTKrAPQw42Ze0prxo2e95/WILzWVq+NBNAAkCthN7l3W5u5orJwznSP2fnl2Q
	simlpFyD8AELWDNRX8HfvEJCI5G/nns2HYIMUv8AY2p1gRuqUDwbFa8JrefR8C+VxX9wUO57fjz
	GiQ/xjdU//TWEMAQWYtlFWqMudcR0xZI367i4Ah5DMf/NHPzritkEaDBi1PSiTNsrdx4cHC+Xew
	kHpXnxD6zMDcN5F6lSWrx/fGCRI0VUHE0pBSgHSOyph9YAs02mRSUToJB0oW0MvqaMEuRj1dNhg
	XLsDPa1/6rhWOZzkwCb9y63mZhy9H//rIYLETUet7qmDG/vBIFoIYueUmY+0sLZf2RmeXyOHZlx
	WI8jL7niTHGM4TBR/QH44/qQBbYlTMQYWOyhbvFt8KFThYhs=
X-Received: by 2002:a05:6a00:94e7:b0:8e2:7fbd:c11d with SMTP id d2e1a72fcca58-8f211bdd9b4mr1005702b3a.25.1797500032912;
        Thu, 17 Dec 2026 01:33:52 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:33:52 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev
Subject: [PATCH v2 1/3] drm/tyr: declare unlimited DMA max segment size
Date: Thu, 17 Dec 2026 17:33:05 +0800
Message-ID: <20261217-batch4-work-v2-1-f1f3d101d82d@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
References: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Tyr maps shmem scatter-gather tables into GPU virtual address spaces and
has no hardware restriction on the size of a DMA segment. Set the maximum
segment size to u32::MAX during probe, before any DMA allocation or
mapping, as Panthor does.

This avoids imposing the default 64 KiB segment limit on the driver's
scatter-gather tables and permits contiguous pages to be represented by
larger segments.

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/gpu/drm/tyr/driver.rs | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
index c2b99d67369f..65bcd3aa296f 100644
--- a/drivers/gpu/drm/tyr/driver.rs
+++ b/drivers/gpu/drm/tyr/driver.rs
@@ -143,6 +143,11 @@ fn probe<'bound>(
             let pa_bits = MMU_FEATURES::from_raw(gpu_info.mmu_features)
                 .pa_bits()
                 .get();
+
+            // SAFETY: No concurrent DMA allocations or mappings can be made because
+            // the device is still being probed and is not used by other threads yet.
+            unsafe { pdev.dma_set_max_seg_size(u32::MAX) };
+
             // SAFETY: No concurrent DMA allocations or mappings can be made because
             // the device is still being probed and therefore isn't being used by
             // other threads of execution.

-- 
2.43.0

