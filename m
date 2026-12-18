Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582613;
	b=d9/+K8sMc/zoxlwjAgrlLnZIt3OYzwuIz3WEUx5z20EZyE+IDR+Sk3exmwYO+57OYsQJ
	 kF3/xHJ/XRQYK0AuxYscQo9AYFFb7wP2brXRU5DOM5z3uyuZJxGS/mDbD4jrZ6lDfR7vF
	 K/uvn6dlBtZhklcr3lvDmOudhZxWJg88eoyMwqcgwlREyE77unoPcRdKR9P6MV12mqJLY
	 7EHoetI6q8jY7gY+YyQCFkcC//gN+JyMffXWOME0/L2KWtCxncUonYq+dj5tLJVKVJv/e
	 uEo78sAAT5jx9wk5xU3t0MP8+/+ofOa+py/kB+2d0wAsTu8j4/G8SZJDagZNreX4WJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=j70WuBSjkBFOse/6PfQC0cIuOw6NZ5ZB3C7/iNbCVtI=;
	b=sp70JYtRdJCeOOVcrCZ+9n8utlh0pzWnp1y5wPgWOuoyaZnJseA86SusA3zi1y8o9F8T
	 9ke+2HSlLuWoSmnkA3r9w6zMBlW+5JknSTUFAXbHA/UYqS0E0wTOA8CnMnlJbXWUPnRcH
	 216dSpxWK1dIPixCwhCHATmMhkgc4GWKT2Cv3AnF9Osy8s9mZhiyGcBH03AHjGHrrZjEk
	 hIHo2Iu27Ybvrjm4I/SZj91M6QnwoeZGaOY5dnT4KFYjLVEuLY9R6JBYtAOyf6Opmrd7q
	 zkalvp1G7U4YmSpzAylWrsViKbtND1Y3JM7uZ8kxu/MY2HLs+6NbSCLlBFmhIU9tqKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhLYGlKv;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95760606A339
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 08:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95760606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhLYGlKv
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so786461a91.0
        for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 00:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582612; x=1798187412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j70WuBSjkBFOse/6PfQC0cIuOw6NZ5ZB3C7/iNbCVtI=;
        b=nhLYGlKvHasuO/vDcHCxumo2QZ6gri7ganNx6sFTCKXacvgk7o2P3uR09og6Dqlrmb
         zOWRq3AIPoW4gfcLfHVJNsCD+YrZoJh2re8m0EGSojY1J9UhdzIq7btyp+wniJyBGK6o
         RcsnL8Ff8MGQcAiL+Bb0MfmA3d1tb1TEuz7r+2xvZ3HylDGli1vWBiCgypyJHgRW0eAY
         ZwSqUOj1OCJy+nZoR2cLKnb1S9AIYxhpiAY7He/HmevJN0+OE9qpUeC53gfxT7rnIdcn
         1gENYQFWE2OeWlKcQ4GCKsxt6Bu0J+5HMhIjqOuGd6L7H2nVWGtYtLJ4kM35REVJa9A4
         EnZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582612; x=1798187412;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j70WuBSjkBFOse/6PfQC0cIuOw6NZ5ZB3C7/iNbCVtI=;
        b=NUcfxGxqy9mS/pE1e+JF/CIAsWG75nXxToYTCdZn++ZiFpITwrVDgKvXbHLl7dyQRW
         9JockU8FnB8Pf9AbzC8fCB1308vpdktaoh78OWJSJWGwxipBekD6jG+MCHLXZaEAnmT6
         MCv20G6b1c3zXiIyMQxFphILD77+XlmW5tycX1xd+zHeAOtfq8iJf2vHRfUumEyYWG49
         jGfbEsD9e+HND3bPjEj5lpgsG4nofPes3WJfoR/cP5wtj2SqPcBEkVhqQBApRTZX7ANF
         /AXs5YA1AqBG8Rujp97HK78ZJJVhrg/bHFUsRKUZebM41gEkElhMxNMosF1CRTdPJGX9
         3jdg==
X-Forwarded-Encrypted: i=1; AL+hErEDs7eKdBCv3MmkfyYtusiXVjYpxqu8Bs9Vw+t6OQSuk2ZL0aqYkDA1vxpeBbqjtUU0c+bzsGcL7D51QYpwdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEoeWQwuAqcF7LtJG7p6gGEmJ861QFsJx/w4rcoX3KnQy3ZCn0
	1gHQehdXGJwLy1f4YeOZ5ULGfrESVlbhN5X8+l0tqfsKczMVkfuHUTMi
X-Gm-Gg: AZFdTZdmIyiNBRFv4nCV1CLYrgcOCv+FAm6/9cj9xixSVWCA05Fv5m6Ov5EJZ+W3ehE
	rb8X/HPxvA1TzENKx6t7z0ZJPRYLaOgrTC4VHUOxVoOhK/5LTkhQ8ignZi1jsWcNfPJY96CLcaX
	DonyHMXBuoIntY3vAIMVFsGAhvNI1ujpgTbrDLcYwfdFktmb0ZeGhsLMvgAtTIqIk3gBQquhTtK
	ee/vGF7LgNvFPLMrUHraid+p9a3RS4kePjZaZ0la3Q7ODVk5djg+WLtFLPE+XQ8GHoBYPMbHgEY
	F7l6KGVNbi8ebRv0xEWhsJTN9HLN6n49w/CKvLDoyM/XYftsn2NZjaMl//a6us9GhIic2rCv2Q0
	FtJ90wqQPZXmRnEoBST3bdza7VVeDD31OHLXAEPyUGITkAnhNWBJwpIBIyA6dPvLo2s3pK6JrLo
	H78pTGvZrNz2w2Q7F1NgpaMu88TPZP7BI3Cjza2mrzRGP3yLJbmohJOZBagXgU6+cELLqYQ4TFk
	erHRxTXHpoqSz+S6GjbJlE6JeJb2r6eoUJ+o49nt8Wxj0JdDEMCxRxvdrg5BMJYYggDwoeWVugk
	ilSKMKIZVVBqkbsy8WzYGx34XwtBTYPzr52jdvHuTa+qrTgWFZLlCAfTsRCy43583RMfchr1FgN
	0w2GErgY6reCq49MJpnkSeMpcEuImWff5drbNh7qKQJdO+uw=
X-Received: by 2002:a17:90b:2811:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b96f59cbaemr3361896a91.4.1797582611624;
        Fri, 18 Dec 2026 00:30:11 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm20085767a91.3.2026.12.18.00.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:30:11 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/3] rust_binder: correct binderfs magic and transaction input errors
Date: Fri, 18 Dec 2026 16:29:33 +0800
Message-ID: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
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
X-Change-ID: 20261212-binder-batch3-2-functional-v1-20261212-85b8130c7a78
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

These three patches correct the binderfs filesystem identifier and
invalid transaction input errors in Rust Binder.

Patch 1 uses the UAPI BINDERFS_SUPER_MAGIC value for binderfs.
Patch 2 returns EINVAL when the transaction-size sum overflows.
Patch 3 returns EPROTO for transaction-stack protocol violations,
which are visible through BINDER_GET_EXTENDED_ERROR.

This series applies to v7.4-rc5.

Build-tested the three-patch series on x86_64 with LLVM=1 and CLIPPY=1
for rust/helpers/helpers.o, rust/kernel.o and drivers/android/binder/.
Seven source-derived host tests pass transaction-size boundary and
transaction-stack error cases. A source check confirms that binderfs
uses the UAPI magic value. The exported patch emails pass
git am --whitespace=error on a clean base.

Changes in v3:
- Drop the ioctl copy-error conversion patch and retain EFAULT (Carlos).
- Add Carlos Llamas's Acked-by to the three remaining patches.
- Respin the series as three patches against v7.4-rc5 (Greg).
- Rebuild and retest the revised series.

v2: https://lore.kernel.org/all/20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com/
v1: https://lore.kernel.org/all/20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com/

---
Shengqiang Zeng (3):
      rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
      rust_binder: return EINVAL for overflowing transaction sizes
      rust_binder: report EPROTO for transaction-stack protocol errors

 drivers/android/binder/rust_binder_internal.h |  2 --
 drivers/android/binder/rust_binderfs.c        |  2 +-
 drivers/android/binder/thread.rs              | 12 ++++++------
 3 files changed, 7 insertions(+), 9 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261212-binder-batch3-2-functional-v1-20261212-85b8130c7a78

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

