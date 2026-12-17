Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500024;
	b=CVwRMl+d2shHN/29+uc/eyyFXmHjZmkBfoCgRCS81LT1OK+ynWEtPH0ewdzPTB5e21/I
	 wJC9iiylfzd+YVM50vASl5wtYl8kd+DhI2IAS7k9bjVxpwXIjT61GZw1yYRT4nUw12hXX
	 wkeszYvKfi9Ee9lXyZzXp7vu02lB0v4uqoP6C0Cwd2DvKrFC81yQ0sZc41HvlsfuFKV+C
	 MZ2VflPvP+mHNAhfOg4tx9/ZpuRLYy6NEvdlAWXLJRLvXg2UWsgalSl/HAllBaeN9LlOu
	 uZyg//mju1RlsVUcxA0k5UR9LSI47bnL4etH1WIsCvaG0ocipLEs2WTFi/Z1GhjHViA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=kPYTKdW/X+HcarbrMz6XFhz8+Yl9lcL7HlORceV91fQ=;
	b=Pdep9mBC8z8hiKOa1N0SzlV4Bsz4xufQrX3raRyq2K4uGauJrHsm0A+ANL5PFO54HHxz
	 hLAcaa+SDbLId6gW7F7wZ3WellF1ltXNXH1+5jz2eSX8Xh+nD1p97iDpup1OYNuNSYbaa
	 tDLhfsySzT+frneL6FIq3zwMBYOKpYafNyNvo4cvWleRnJQZAsh4MJ6FwYolkggmb2OSu
	 q9kIP4r34oP67PZH/5/WIsV25hAnXyX4jjEc3/iW5JkrsV/5tKti9nZ8Agm/Y6xL/So64
	 eAUwWPcIU2XrRsv00RZhI502RN2LAxKZkBpDPihU8qr/YbhN6qjsp7xLGiBuDSHxBDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vthgTfJz;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF35606A680
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 09:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CF35606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vthgTfJz
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e07f81c279so458107b3a.1
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 01:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500022; x=1798104822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kPYTKdW/X+HcarbrMz6XFhz8+Yl9lcL7HlORceV91fQ=;
        b=vthgTfJzSRJqDt1MUXjFeIMF6eZeZhkZHr/aCkHzXvDYxgIAquFNuukdPiXpAjL/Is
         YqlzwIklU2E5wyEq1qP0koiUMk+acnVYV0G2D2dH+9uPzPjTCEson3SePIaxVXU7wYba
         ylZIVkCZq98k49bEDacur1IxODUZ4SZKuD641KTFweIbRy64yNjSIcP/1a5meYIq0xMM
         CJ0+CivVf77g+e24pLmDuYR8as2YkUBH3sL4LSNpfT47D3sVCUvMMczU3uEVQ4VVDyqS
         QbS4VxFI1qRyaDwd23vgxatIrIP7Mm6qlFbMtSfwmXKUDgswBe9N78kUXDuzp5d9z2u0
         cTrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500022; x=1798104822;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kPYTKdW/X+HcarbrMz6XFhz8+Yl9lcL7HlORceV91fQ=;
        b=ZF3EYCX/J5tI+Qugkkw7a2yXNgkuvLnfCJdXA7I+a5q6ltajGIhQhyDKB4y5IsZTou
         dYUKB45n6ySrMDFNV6i9evzJMiu5IvzRoApzK8BPej2uuWeTHI482A8DqDG4MakPxR7m
         eSU/avEvHzSOzyS0+QGEApKKrcarDu2PNLRZhuyk7ncpFLqbwFaoST3XLG7CeGiPLcjE
         bQ2VC8wvaoiMykxe7MKrBDPmj9IyqXYCOjmiM7DZpEw0/cC5utx44nv9NP5TZAndE9KX
         ZzdbqiZurvgLe2rjLKDqYTWdPEpen4Ghe+pUHf4Z0nF55A5cdJwXVNpv8n8Am85b1EA9
         bH7Q==
X-Forwarded-Encrypted: i=1; AL+hErGb4U8BWwOQi8Bro1RXG7/vwFcC2T8+JM+K4gzzx+mJ10yIxYTTDry7aRgDzYIIRlViZTKJo4OV22vE+gcR1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGlNjDEKth9tHLxeWQtwsFokw8bvuBQqOhKLj4EbQyhVsucaxw
	zFgVJfnrWjHolrCvvYrZUGNNUcEJLPc60RMJMkL3C0+U2XaDqeOmpOSB
X-Gm-Gg: AZFdTZe3hBkLDOOHEsHleAwTbr5kYM1s4yh8Qc2tOy5352y/bb1AcBDK6ZY/oTzzoC3
	gC2c4b7Av63Kbt33jxfyYg/5b9prfEBKuVw+e/SDBg/p+G8USbjq+BQ7aT6SxxLEUZm38ysVCzp
	eD2oRE1MgjlWD1I/11pmnArt9qOQbzdq194dQUCw2KPSOm8TV6GlhmKVC7X5z94Mvc0OorFWTqI
	QTZUe81rf19eQVv9BQ88HDbmJRpv60kQ+qIlMtJrVLsTKAsoTWh6Rghf8kVipBMwPBi9I7kWKCr
	8/PLyPvg//fsEs50zHauNwg9ZWEuqJ27uHJlfBeJWriPX75488lO7T0TLVu/6A696USE6FkiiKY
	RJacyLgL4tU/weGJlr49HAt573V4HszIJZo8wdvO6y9X8mgPiWNDJ2/s2k79j/vSXkd5TjKAn8F
	RJeROTpVOT4dD2YJOoKfa4V/iTLNVx6GEztD1bxQOuQJ/Jsgxbp5o8/R5TKn80beXak5mSCZg6L
	Mok09LXbb9tJiaKFBX1In+LgLQVixMi2n0Chc26u2/c5BPO54qolHSWqLXTBTwkBf8EsFx6/8HM
	TyZlYd9/MekPU9Qn/dq5RSA+Z/11inky/KHT6bwpjTssQULU1Mfdo33kQ+OxI7Gee7zbvlBHdwh
	enPYWXAkW0eEJ9fuJUCydEMCYjc6BCB1bd8vJdtgSyhGmUl8vxHQBoehLFCyMMh9WnsbY
X-Received: by 2002:a05:6a00:2ea3:b0:8bd:281a:5cb0 with SMTP id d2e1a72fcca58-8f20f861ad3mr1003882b3a.6.1797500022257;
        Thu, 17 Dec 2026 01:33:42 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:33:41 -0800 (PST)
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
	driver-core@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 0/3] drm/tyr: configure DMA segments and synchronize firmware buffers
Date: Thu, 17 Dec 2026 17:33:04 +0800
Message-ID: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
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
X-Change-ID: 20261217-batch4-work-d702039ac7b1
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Configure the DMA segment limit, provide scatterlist synchronization
wrappers, and transfer firmware buffer ownership around CPU writes.
Kernel-owned firmware buffers use cacheable mappings so those writes
remain consistent with SWIOTLB bounce copies through the linear mapping.

The series applies to v7.4-rc5. Patch 3 uses the API added by patch 2.
Each intermediate commit was build-tested on x86_64 with COMPILE_TEST,
LLVM=1 and CLIPPY=1 for rust/helpers/helpers.o, rust/kernel.o and
drivers/gpu/drm/tyr/tyr.o. A source-derived host model preserves firmware
bytes across bounce synchronization and detects the former WC alias.
Compile checks accepted explicit unsafe calls and rejected calls from a
safe context. The exported patch emails pass git am --whitespace=error
on a clean base.

Changes in v2:
- Mark both scatterlist synchronization wrappers inline.
- Map kernel-owned firmware buffers cacheable so CPU initialization and
  SWIOTLB bounce copies use compatible mappings.
- Keep the DMA segment configuration unchanged.

v1: https://lore.kernel.org/all/20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com/

---
Shengqiang Zeng (3):
      drm/tyr: declare unlimited DMA max segment size
      rust: scatterlist: add DMA ownership synchronization
      drm/tyr: synchronize firmware sections for device after loading

 drivers/gpu/drm/tyr/driver.rs |  5 +++++
 drivers/gpu/drm/tyr/fw.rs     | 15 ++++++++++++++-
 drivers/gpu/drm/tyr/gem.rs    |  3 ++-
 rust/helpers/dma.c            | 14 ++++++++++++++
 rust/kernel/scatterlist.rs    | 35 +++++++++++++++++++++++++++++++++++
 5 files changed, 70 insertions(+), 2 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-d702039ac7b1

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

