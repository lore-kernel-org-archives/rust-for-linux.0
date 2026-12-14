Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259373;
	b=xCRFjg1XqrUaIRzt9aRg4XtuDtgDJplcfaW4G9PMV2yArP/t5MLAZi/6b48odmYLe0B6
	 ykIucKRjZLRLMK5e0K1Ejmvxhyc/X3cKbb905V5Aeqt7bilXDxWOIjeS57+UfoAW/Wbke
	 0fZh5FnlEzR28TxSwVlOqfzIdcwXh43JecXSHNcHy5hsRyPZ70t90NIttv2WV/aNa8T8R
	 d1z+CNYL+HJOxfLbIUXdsLsBIHW+3YCU7fdwXyXSjPXRdYzbeaLod2pVxopq12j3Bbe3Q
	 Mwdw9dPGuIxuZXO8WJ52NIXSrqw2rh8sxYJTIEoo99CcU7IVwdWIMv7aa0o6R1c49Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=90IVn1qvrWp+F3oK91SFJFccO4NTUNnOKDcGeILCQms=;
	b=UlNOEE/EBX2554VKEQsi4ZZ53G8vcT2uWwSNWIFoG8iZeiAlKPR6xo7xxrMLVDR+SKR7
	 zL/9fxv7smCiROXNois/9Z7J1zZ03z7heCIO48wgMPBfaWJrCgHg4+EJqZoX1Au1qp5WT
	 4b5f77rFIUrTMRHiF6ObriFhTO810krPjY8mppSPqxOXi4DSkhQ1xFYLsKYY0gk8+A97R
	 JSsg6rBegWoXcuvWfZ4OXgxrAU3mPCbbawqje08wqwNwHfHA7W+8nrzlpHpH4G//ukD4V
	 ZOtMkY8F3jQaiSW86hpsXgwwNaq+GR/0M9qx96WLHJulZ8YUEVqbg5TVDiNykybf2QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yft98sWf;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3018E606A31D
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 14:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3018E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yft98sWf
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2569366b3a.0
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 06:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259371; x=1797864171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=90IVn1qvrWp+F3oK91SFJFccO4NTUNnOKDcGeILCQms=;
        b=Yft98sWfrabkBfxKOlEFAvzJIc+aqfjl0412i+3PtkDbLLG6j+mC2Zhv23GSc9r5GA
         5CPQID1DKGnRyYJzEDK+XCkCrziXU2s/DXwca6en8cXPhWgvMHL7n3b0SDEhTGWMMWJe
         A4aZ2kJhdCJqeTnV3aWEtWhsYONR6G6d2JND8nQaPbxO4f6Fb1hiDxxRpJ7U2chiP3QE
         b21SZfPiHvdcj5v0v9NdrkfhYT86HsE14SuoJbi06jrzekejj4FuQy1uho3C60P9eCWx
         GPc4ksO4cEcLp1pOGn4H/O+eEufTb5IhCCCwqek61ekwOJKCsRtDlP0aIm7rilw5E3vC
         dF8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259371; x=1797864171;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=90IVn1qvrWp+F3oK91SFJFccO4NTUNnOKDcGeILCQms=;
        b=sKs7w05dxo6vND9/XCy09WTZUws/tmCzg7GFVfMNMg/V0sivMHuYRQh06GQVOt4j98
         0k4h8nZZso1aaABPMyeGjN6YpyRVSrvD3tpV/faSSK91YKW3kDwD6RMcWk2mwxEOAGLx
         M2AZgXTNcb6N8bLzlN29ajJQWrWoNn07TPzLIxhHJccFrrmtn/5rYIoGJMpn83u/8ou/
         hldZxBn8yGBD6idIcb1b9Zg3syBjK3/a1qC0iumT55YkcwS0e4LUfTKrpe5dKk3q74yV
         3KQQ+sXz10/+QFa1xZl+f+CW+QqFrLtOlH/t2uWKsBaECl1KVPKErGVe2O/FlW5Rs1g3
         mQWg==
X-Forwarded-Encrypted: i=1; AL+hErGMWQE8L2z2ZeadHBEKYTkDQMoHMpn3bWwrEMe67lNs5JzJb/JIYtAYhn7Q9dROYCO5M7h4jeWRozccPO/Q9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHK+44B/r1DecC282AR9ML8VAnh2m4hl4/zPOWHXGXTqwjlRIIr
	RvGXOg2zkZafKdBbQV4DeoYFGTU8qeAvRxG/LMAZ6zm+kXOr6jYZ7jyp
X-Gm-Gg: AZFdTZdZPekSKQtrTJRMYVmYqxR3cQY/SlaGf6VCjgC26m4Az4hKbTwbdNn7c29BU2g
	5EQ9pEMZYoVie8I5NUoheDkU/3KqFEkWe7VewFpqd2zEy9Z6rUgTmbTaXOkpUkaUO7izlvO+7gy
	vTu3bdO+kP4vQBpmYA7J2K8m+nFLPYy2DFGcsRvkDwIEuRNucMSbqQ16TSQFgCTxnRVWgTc/8ku
	zY8ZcsuNKO9AqbLGbXOpZ6WrEl+983rE06OUED6h07hQefOCKDZgHfuiG0HOGV2Kt7ED5brdSFN
	8hn4cw3lwLZdutIfbMiqDZPQlEr2maKiYbp920ujRHV7LvXp78sYdptL23LomHOLkCDqENzeOK1
	6RDGFaAYCB0pSI5NfDZB79Jc/ejPgSIV2wRat8gsMSbs0WaQy6GazzZkRm712fxa3zfrRfNp5WF
	feQc/TJ/Hvy4ZPWqBvr1FttoK6ki1hw5f3anlE5RUYDccfzEenNaamnpThLCqlNPgwsdDUL22B2
	6zr3+Omqw+nk9PqZLUo3kdrDr7IsLJid+oFy0pEaV7Gvd3RUZ89VR0Of7sOwiAfjOATtpvrGL5M
	wGm8NGZD7MywBFlIzrrppqS502C3GT+lGnpNCSmXN3ThT/aAL+Zyqwtf71EFwOPRYLQ8/fmd4po
	VPgMa2OsL8Iw9HTSqVW8aJxVBtQUUnxRrEWRM9MW30yOUnN8=
X-Received: by 2002:a17:90b:3e85:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b8ea024a3fmr5220940a91.67.1797259371354;
        Mon, 14 Dec 2026 06:42:51 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:42:50 -0800 (PST)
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
Subject: [PATCH 0/4] rust_binder: align userspace ABI identifiers and error codes
Date: Mon, 14 Dec 2026 22:42:27 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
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

