Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839331;
	b=WzasPcMQzDb8X9JXLy/X55R0w+6S9aosT0ZRaGwQnnNVIT1vV/z32swtlKSWVA1hQuut
	 3ZCewD7cg+nxqStoHf91tk5EdioWtKr4yvEpJgarBFnzxeQ5DgP552UPwMJ0ZvaPRL54O
	 mbGu5EvKjB2aBooCIfR5sK8sp5OKtHjfXT6/cEMiW3Mc7culhdgy1Xkj+zhaBpeJJ5fA9
	 TQKBQTczUzWo3MwSOyu4fa6nQ1NZ69aInuhBzTTUMk/YxAXceShUMLkQJ2YrgPFRdtfh0
	 vGMKLVg4awXhuqha23E5HP+EenQbb5+wh6FOq0oZIg/RcI3V2Q5Nx09X82wFCNLx8Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=MvkV81C1szPxsyv/vpFPMhkHBOPGo3wZuPYaRHjqGqk=;
	b=IdbQFdPBmjjSdsNOOQgzhiWtP9Lu7ob/bDjOw1fbxtWRNbjvKVMFl5uQ+1NTp011auej
	 7mgI6i7PC7W7bl/wRVj4UeAM5C8RXK9uaBXHRJCjrITH+LbgY5EFVNy2qQ6tB4Gjoaa2L
	 6CGe4FRfVHHJLme0GuslJ/OedwPOh3X5ci9VsqGUsnGQ8SPfUlTnXy5vk2o5CNclGwUce
	 JZRfvZhXSGpawHphf2XVpSEhfmd+sGyCA28dZdv/ug3gVYyxJ89EXhZw8zyHlwqdO8sqc
	 Fyi3aze20dvwttYjwGmvpPzj5zZoYDhzGM0couh/3ySCgBusr8P1x6NjUiiyqiOHCWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwJKArVM;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28D1606A33B
	for <rust-for-linux@vger.kernel.org>; Mon, 21 Dec 2026 07:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B28D1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwJKArVM
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso2843568b3a.0
        for <rust-for-linux@vger.kernel.org>; Sun, 20 Dec 2026 23:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839330; x=1798444130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MvkV81C1szPxsyv/vpFPMhkHBOPGo3wZuPYaRHjqGqk=;
        b=dwJKArVMEAyPc9+ExKcHOVBllPKaenInYxlkCgShF5GXoCvXS8IGNr5VuBrqViLTfP
         nj2z9i4AlWFt1mONWz68vaJCuDMxPxc7mQsQ5eIHRgGAKdtnVEMsGLhnL/R+WdCW264e
         ShXt5023g/uiRh8bhn4Zejvrq4qUoQPBvsQiBG1NPRaBQMF9cp4y10VNVJzuqBCTK7Kp
         zs7cNIKlGPaNvRaw4kVL//BypkcZk1c2OjkDC8XPB1kUrFgMhpmct8S6P2Igr1ZzI4wy
         gmrOJOr0hJH46ouFenOVBZTHqGNO4VqIJnKjh4gFpxNr2Y7hwfkU9QReFX4GSDIFiSkw
         ictw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839330; x=1798444130;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MvkV81C1szPxsyv/vpFPMhkHBOPGo3wZuPYaRHjqGqk=;
        b=utiMgX4XPYsG2b5omKTUE+vtlWwlceXokCUqq0dZ86Camc2lzfi2wrBhUzKLEZSfzL
         EblWJe7BMLLlKFGggSCbx0gDJpvgckD2Qm724wSSBtLJo2bQcam3QiXjEb84O2B7+6cc
         csCwt0biz5rxS/TGcT6QeCnLLivyOJazKVfhsIvB8iKLXhMxE6GPoYdvRYmhZ4BFfUgq
         rvtk/uEelj1wetQQ8i1vaXZHzs792PtlOGyJXlNJXbiGKgOoCU5CGoK3C6NWofb8N1pH
         eHcEhkKfxkVBfMuOxq6pITd0pz/riC0u+Vi8mVJ+kY1RXER6LDmZvZcpHKRfVV1x+cll
         752g==
X-Forwarded-Encrypted: i=1; AL+hErFIi8V8ecEbqYU/97MAno44gnnDkZEtCnqhRaMRjLghrsGuIXVDjPcoh0jYYtPrFziISMkvoCkDncUYBD1a/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFacuY9bhdMJ/tEkDow2aS96VUHOYnC2sT3vewyDwZRnAWPc+FE
	krmHMtZEeg4hMr9IOjh0RZwQ8SCA43EP8pgKXLd40I8jf748TcHqm5UI
X-Gm-Gg: AZFdTZc0KeHMCOgcxUMR2BTqaT7H3QExGtF51KJcsqHazUMza6bh14SZ8pYflC+zCbq
	3PQKKYaU/XG27QL+nSzAjrJYqERd3hn+BJohZugyweb9UJFNSTyD/m8ZNgVF9J2+Sf4Y30yYA0e
	MvrSxJ286bNAQLMFgzWCtMjOB//W7pUYrAOq+eLp+u/OIYDZUI/YhKGLhRGdm/KwWyrMtnQeps0
	p5pjhIWfAlFVP2zFW+wzZV3gRewJ8VXC9kjQ8p/A894BhbLL/VlYZCPEgwND9+psK2RjlJnH9/R
	7RN7UFjBUMmUUQrf0uRYVHlRLVxlAMnRUsCkLt9c9Sf8P5Ns1Y/mIkI1WskakChTB5q3qae4d9E
	9PLvu/CIUGovntlNqdwUXJlQuquwuWgcn+5JOgnXz4Oul9Mkken+dp6Pbnc6AaCdjBgsHoFYrN2
	F7KD9SkEZwbqBYfZteGqB/c1ReDnwKJYgyNW1Fah7RWpi3oJQ5QDxXVJSRCke3ivS+Ix3hcejk0
	2hetCBNzzGjUzmMjrUbQxp3nOF38HPNwCrRVjsb+fphBzjpWai6g6Am6PVEdC+v62QkAOnA/TjS
	uvujdVcyofay5lPaMItqvwA4cIDAeCKX68KIR11MIDJURDi/i002mhC3ou/DGHYkb7kKfNb+gSB
	Mvp7k/TEdIl3CmvKBfqCMkXKBA+1dN2BHX+VPhoESTEtPkLvxlXbSso6gj2jV/Tky9UK6
X-Received: by 2002:a05:6a00:b96:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8f246da6abcmr4795225b3a.32.1797839329790;
        Sun, 20 Dec 2026 23:48:49 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm4834615b3a.44.2026.12.20.23.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:48:49 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Asahi Lina <lina+kernel@asahilina.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Zhi Wang <zhiw@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Carlos Llamas <cmllamas@google.com>,
	Yingjie Wang <x-professor@outlook.com>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/2] rnull: reject device size overflow
Date: Mon, 21 Dec 2026 15:47:55 +0800
Message-ID: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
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
X-Change-ID: 20261219-rnull-overflow-v4-554849d418bc
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Expose the existing block-device capacity limit and use it to reject
rnull configfs sizes that would wrap during MiB conversion or be clamped
by set_capacity().

Patch 1 moves BLK_DEV_MAX_SECTORS from the private block header to
include/linux/blkdev.h. This makes the existing macro public without
changing its value or C users. Patch 2 uses it in the Rust block
abstraction and validates rnull sizes.

The series applies to v7.4-rc5. Both intermediate commits were built on
x86_64 with LLVM=1 and CLIPPY=1 for rust/kernel.o,
drivers/block/rnull/rnull.o and block/genhd.o. Source-derived host tests
exercise the store and constructor conversion boundaries, including
rejected inputs leaving the saved configfs size unchanged. The final
exported patch emails pass git am --whitespace=error on a clean base.

Changes in v4:
- Split the public-header macro move into a separate prerequisite patch
  and explain the API visibility change (Andreas).
- Rename the Rust capacity constant to DEV_MAX_SECTORS and document its
  device-capacity units and set_capacity() clamping (Andreas).
- Describe the constructor check as defensive validation for future
  callers that bypass the configfs store (Andreas).
- Refer to SECTOR_SIZE in the sectors-per-MiB documentation (Andreas).
- Add a stable backport request to the rnull fix and identify its
  prerequisite below the cut.

v3: https://lore.kernel.org/all/20261204145156.2564382-1-poilandgginchi@gmail.com/

Changes in v3:
- Move MAX_CAPACITY_MIB to configfs.rs and make it private (Andreas).
- Include the maintainers listed in the v2 review in the recipients.

v2: https://lore.kernel.org/all/20261204094213.2149164-1-poilandgginchi@gmail.com/

Changes in v2:
- Move shared capacity and conversion constants to the block abstraction.
- Reuse the C capacity macro through a public header and bindings.

v1: https://lore.kernel.org/all/20261203115742.384873-1-poilandgginchi@gmail.com/

Link: https://lore.kernel.org/all/179758821666.3884985.13618926476705991402.b4-review@b4/

---
Shengqiang Zeng (2):
      block: move BLK_DEV_MAX_SECTORS to blkdev.h
      rnull: reject device size overflow

 block/blk.h                     |  1 -
 drivers/block/rnull/configfs.rs | 21 ++++++++++++++++++---
 drivers/block/rnull/rnull.rs    | 10 +++++++++-
 include/linux/blkdev.h          |  2 ++
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/block.rs            |  8 ++++++++
 6 files changed, 38 insertions(+), 5 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261219-rnull-overflow-v4-554849d418bc

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

