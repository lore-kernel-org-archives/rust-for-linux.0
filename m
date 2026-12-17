Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474045;
	b=nyt8hYaMCgmFjIF0P5zOXR4Qmgd7I3kQ7SBnrELe5610pWL5tNSTWIcGWhi7vumeTxQs
	 5u+bHzemJ6Sj7eRICCsEg3NChHMIdr58aJqvlJbZF8xz9QWN0ZYmGRZqToV1Cg9ABYIT2
	 Y51QsWykLyHqbXPAk8O6sul06bnUYhUXZnMBAK2e6dcXyFe2auRmoTW95CEq6++cJfZFm
	 R5nvdZAS90ZFrR8dq8JGNBbOguW7pqyITlQXD0yJGQ3HVNUKBBwUQKet3QArtCOGWOMql
	 mWcjTXituZFIYjmkopx72fxxpELft/svc9Nm0rICriNNaSR7UJfhkCDO/1mA/ggqDXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=9qrw0eLem/kHYAfrUyPI1/3Y9tP2zdpZCLEUgx1Cp6k=;
	b=Hl1ei8Y+d7KUd+CrHr9ZYsC5+vKPrLyXiGR/tgHbie1mEmTqe1nlMBwMSjrnQyeLW8FN
	 SaFEVkejOFkrKzHEKDTkMU0eXF0FQg/9gz1csS+KWEhAM6d3H9T0odcMcGQRlwIdGhfBM
	 jVwNyNLjSC/Vj45ZbY/6qtn4GWAfvmDiL0Ut5O74Zem63XdoWOtC4UnJPVZMwYnt//8fz
	 29UmlcX2lzlMiuhE0QYmoRRsPpo7KbcrrQYxr8p/Q7rYxEBO6OAOMd4GeIkMYoEuIA3jm
	 ZZmJM8KggxLWH2ZssjDne5+29srjW5bhC74Z9Q/fyEE96UXoB9MFSBkIT/+35FfZhkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bh6hd21d;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2E5606A320
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 02:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2E5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bh6hd21d
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so86999a12.3
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 18:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474044; x=1798078844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9qrw0eLem/kHYAfrUyPI1/3Y9tP2zdpZCLEUgx1Cp6k=;
        b=bh6hd21d/ZagK/qXB91ONI4HOz6vsMuBte+eU8YvBfQT5dmh+WoaRLbf/iw0C9yuvS
         FuoPx9AfHV3KK6HCBn4XNjqEnfhT6F6mZelnporW6t2K/DBuTqb4LT6r3dWRa1wFooOI
         XUZK7vJvPDCbGkp/lJ3LIHusGLBGkKRWQtjpyjctXkPGbs1I0E54DvOAfA1fWAfk4Nat
         wcDYs4BVtOdS28R9cg8avLtbFzt9CHCbPnYBTG+V4dOtgd2MOhpThuS6AT4fiSUGaIu4
         KDTf+TVw+c5y9B99aUQaXStbpfPqcY5vV5elmCUS1rz0xr30Lg6Nx1j6KTOTDip7MiTg
         kc7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474044; x=1798078844;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9qrw0eLem/kHYAfrUyPI1/3Y9tP2zdpZCLEUgx1Cp6k=;
        b=VA1zUj74zH6hUhVAlg6lKZlwStGFR/ECGNngZOMlr5nV+cy2nfFZIYaC4N5ogcvh0S
         4j5CYS+0WeFu94UgBtNfxyG+yfAs026GLC0ebqEc1m0WMTnpJtGArYyyifDyX9eG8dLv
         mvGWZ6kN/voLlNxRHFcuUV0phjFEoOm1ZSqzV9qZPX0UtaiVdVBMjrKeYv+J2j4/imVl
         Hm1ok0BJIhD3OsbcslmmKNw2J0apwtJiPgReVQECVmNCWHpSHr2kLd72ZZWj02pFmFGm
         TicggNsRgtY6P2F2i3CoSb+lJ7vtYVrRDcSykZH17FzBkcYys3qYMWjYY9SFIcTuX66x
         a/+Q==
X-Forwarded-Encrypted: i=1; AL+hErGS0ekhfBbMG2bCufdGaOYG8xy4usu6oPgktgDO1MFgma0ng9OUXgOWb+215UwOrd3VvetqzaWuFvQg1dH6gQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTzOYaHboKrcIcYyB9qvArpJ1yKk57z1fXpMGDXB0PQu5mGAYA
	LPyy0StnvXL5pI/ixX7YVuOq2BzOkn/mnrF2fG9XrnimXcABhltFZhDE
X-Gm-Gg: AZFdTZckp8p7U9etqWwOmBVUnv2IzpBZVaooj1V66ckzzQYN1uJVRAY/lHQiYAkL489
	PtS49ylS5JM6MfVJ+y/xDiHnPfEk79PHKUu0E2VJhghd9uO3jF6URp1yWitoZC2oV+fzTdy/vyk
	T9skxb/iFuFWZW7GWX47pt7U/I5pnsB0YNbxXwa1TGcpbmVnBjhF5ORIp3zc8uq7Lm3TQBg2aFs
	U+pXJUW4SFGYdG7R+dj0wLrUjR3inJ7H+MbDi1cwclpYYORSbaKe3f7ylSVOmRrkxOP9yXxazb3
	4vuEzm4WKG3nWA9ZcMiVm1QGKqbDDj37S5yZwJshd922L9WAsznJ1z70ujAJ5URb+4/BDcLpz6T
	O1ufuJ2+2kqM6tnBMQYQ3K4T/aIfJLFIkXfb+E8RpiyxeNQn8P5XHTyCCvF/eW/R4zyPqAOq98Q
	AHvwLaSGbm/MlufeRmu2O5XMs5yFn4lTfsiOiqGVcMEJVLVili3q2oQpFF+KvENPdT1/rNlbTQl
	B/krtGCBKslPDlQAle1mHXIeQ0x4Droodq3BQk30uSgtrxee+bHMQjm2gq8RI0Iy7p1zON8LXo8
	8ZNLIndGFD/145H8YthA6grtrazIRETuT+JeFD9i+20k12IinolTGYlyS+NQWSWTbhP6rcTfAOY
	psp6jQuNTle+LdDdsfS1xiwsu8CLkyLVNarF59gLxLgRrApU=
X-Received: by 2002:a05:6a21:8a92:b0:3eb:37a7:12a2 with SMTP id adf61e73a8af0-429e84b1748mr505589637.33.1797474043953;
        Wed, 16 Dec 2026 18:20:43 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:20:43 -0800 (PST)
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
Subject: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and error codes
Date: Thu, 17 Dec 2026 10:20:12 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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

These four commits align userspace-visible identifiers and error codes
with the existing Binder interfaces and corresponding C implementation.

Patch 1 makes binderfs report the BINDERFS_SUPER_MAGIC UAPI value.
Patch 2 maps copy failures in three ioctls to EINVAL, retaining later
validation errors from set_as_manager().
Patch 3 reports an invalid transaction-size sum as EINVAL before any
allocation is attempted.
Patch 4 reports transaction-stack protocol violations as EPROTO,
which is visible through BINDER_GET_EXTENDED_ERROR.

This series applies directly to v7.4-rc5.

The exported patch emails pass git am --whitespace=error on a clean
base. The same code changes were previously build-tested on x86_64
with LLVM=1 and CLIPPY=1 for rust/kernel.o and the Binder directory.

Link: https://lore.kernel.org/all/2026121152-glamour-hunger-82ae@gregkh/

Changes in v2:
- Remove empty lines between commit tags (Greg).

v1: https://lore.kernel.org/all/20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com/

---
Shengqiang Zeng (4):
      rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
      rust_binder: return EINVAL for failed ioctl argument copies
      rust_binder: return EINVAL for overflowing transaction sizes
      rust_binder: report EPROTO for transaction-stack protocol errors

 drivers/android/binder/process.rs             | 10 +++++++---
 drivers/android/binder/rust_binder_internal.h |  2 --
 drivers/android/binder/rust_binderfs.c        |  2 +-
 drivers/android/binder/thread.rs              | 12 ++++++------
 4 files changed, 14 insertions(+), 12 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261212-binder-batch3-2-functional-v1-20261212-85b8130c7a78

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

