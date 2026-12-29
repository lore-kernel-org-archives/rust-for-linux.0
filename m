Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509924;
	b=YqE3g3LO+hoLVg5JjnI7DbC3Vwc1HNcA7NsVDlGGMtk8pckl4tANzN/Ei2gSte8cxYWg
	 VhXPv5M3uzPHbsvsH879I74X0COpb888+8g+5AjZUsaEcd1sFCJEibyEeGZd2WCT+HM0l
	 FlsUI+IuVgmmOZ4uUmC2O1Q9RFcRE/M0qM7Tyt+JfaKbjExFCkA362G21fqj+Wp9EIYne
	 E+tyRGZxmASRarerI+T5e3L7l0oz0HkjhIx4gNQyadyX5+f5KqpvEe3OoUOMdsxKLPIpS
	 gCP/yRYycx+KZ967NoEfOluCnAhe8HCx5j+sy1EnMq4ip5ABvwBxj+olGM0y3kU9Wjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JYS4uaDXDxod1qYOGxiNkDTAy3doNB9+UagZddv8xpM=;
	b=RZkaauIDmIC5LT5joYVe6K14jJFo097D4abyHbFPdCsG77JZWP6ElGT2hNN4sB/1Q2PH
	 r1ugC8UttYYmVJJQn01PoaWlBPbv71b3Hlpw71SCLj/CutyXbH4eA4OiQbWBR3sr/Isxz
	 VrGNdTqlbDTfqz1gR1qjjQWQO3w9Er6MsXcobhrFOROy2+j6il3VxbjwZaLg3B5/2beWP
	 0tvdkCLR73MkYb6F2kDS+dNrwGXD9j2xFBAi0buhrA41wKZezmet1Hz4iaG+6kiL+3tG2
	 8yx3HjnTG2pyia58BlNS5QtwhE0+WORga0iDnz2sZxBjxEM6eRQejj5fYTzZbHSZWPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fWdjF/d7";
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ECE606A31F
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 02:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70ECE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWdjF/d7
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3c29300ebadso46857971fa.3
        for <rust-for-linux@vger.kernel.org>; Mon, 28 Dec 2026 18:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509922; x=1799114722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JYS4uaDXDxod1qYOGxiNkDTAy3doNB9+UagZddv8xpM=;
        b=fWdjF/d76BlzrepViL4PDaCEwTBT7KhZocGe2eCEsFnS6y32NdchAtU/qqZWmNkHJX
         NfFpySgS/XDBIAYegAE01BP6HbnE/VflKHdhbpPHfwob5Pf1yI89MROBrlkbT/GV77n7
         k3rcH9h0QNklr2YVrAklJS9QoCLbZd3GMPuZd+j/lpSu3nzjby3vXB4x/CbAre4JEUqN
         6ZqSVfQ+/33T9Mr6ar8/oVUbrmjJpeOPXKGA5XVs5ZZdYGzhRYrw6H+ZTKxar4DsA+ux
         t80avC0WfbyEdyhxbYe8DECwDVRFPaHeBXudZE4mopj0clWcZv4wvqNN9ctwZF++LTYY
         PD/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509922; x=1799114722;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYS4uaDXDxod1qYOGxiNkDTAy3doNB9+UagZddv8xpM=;
        b=p35SisLrABPiExaEfHVEoz9qo9AkJ1lTcR0/7PHglZL67urbIttO+tmcVBBxURgCvB
         ruiWwx1Ob5hl65wTud+SDjcu6J13N03CeCWolGxXTqR7Oa4rWdm+tftlvOd/YJfAHeSH
         CVaSVokaKXUnKJFX3ePYJFQNWvaGvEz+sFDR/QIL3nrepKR9nSqI1w6Pgj+MkbQUfhzS
         HeUhbSe1FOzxIV2rVj/JOXw76FAmzUqzRkKj45dLay0XoH1Jypw4ptdlJm48GRzu/tnV
         kHEJ903gm1Fb+f2BZu7c9QF1wrS5zfauzSz49jrLHmiU7n8kkzoR+X2Z1DfRqMFcb1iq
         6+ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHDb1NJz2S+1FZDWELMawgpATrN4NL6f4rNDr/BALU8Qre7ojRip+FsyizkEJloSq0e2ry1xuYQss13Um+QCA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFeKJKroPxaIyDp0jFpvMjwBYaqDBN7ewwn7qZbtmG/wIpR2d7G
	dTrxU2QBxjdUodQQi3EBao3ifLYe1WiwFuScAdSQ4gTFtDqZqZ3mbyqt
X-Gm-Gg: AZFdTZfLJgaBTcea3hj75izmZ/twtgkuzGMBQUow/X8uSVIUQ8TINysi+r4D8hREPQy
	YUluX3glHbbqTlTSHdV/GJHGrOqJUYP6VS6j6tDUpQtEuNfo1AQcLWCo3VQ7bzDT+JrCbbxCFrf
	xoLsluvGwtLcBN1uxGc+Zx1HS3hENnOqzgapF5KYuDseLArGhI1ugdXM4/AHX+1tlKcom0U2ROm
	zigYlj6F1fBLibnd+f876q1cwR6F6RXNH20EbaXeK5d9O+nqV2qUO7yr/ImuoTkD8xFrhSk6udn
	wlGj6uo+nmQIQksuO/T3i/VFGl4B+mSSyf3V/lqcjTbUZveREksdeAYQqRVDcBt2Z54n8ARJCFF
	syu56b2cDjpIUPxToRrFqZObsV11zbrM2fc6QvgtnDsLvsU6sGV/hAQ4WETFUxvdobywDQgspZb
	NqyDouIRFfO1LltgSNGw/Y44YkeFu/yPPhwEqIP0+kw45YnedExqRjfasNgqc0UIPXjjXMo7Z17
	F2FxHG8ELajr764IsZWf3yna24PRLPs1GmT2CsMHhO/WPPREBzL48uDCdHSCBu7P7l1wUWzM16v
	mZwwUWyzpNDWj33hxqd5otOBBwVsEEDfLvqosbentX9K9AhH1z2MDkfmkbcRcemW+4rO2WXrDdF
	JJ17hXPE94DP3EIaLwIVNGgET4xvZVXKN8ImCX4Y8XX/LJsMM78ov
X-Received: by 2002:a05:651c:50e:b0:3c6:d75d:e4b6 with SMTP id 38308e7fff4ca-3c6d75de693mr22826211fa.15.1798509922261;
        Mon, 28 Dec 2026 18:05:22 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm71375811fa.16.2026.12.28.18.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:05:22 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	dwarves@vger.kernel.org,
	Alan Maguire <almagui@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH bpf-next 0/2] libbpf: eliminate O(N^2) btf_hash_struct() collisions on Rust BTF
Date: Mon, 28 Dec 2026 21:05:15 -0500
Message-ID: <20261229020518.52512-1-elmokinghamae259@gmail.com>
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

btf_hash_struct() currently hashes only struct/union name, size, vlen,
and member name_off/offset, ignoring member types. On Rust binaries and
CONFIG_RUST=y kernels, monomorphized enum variants (such as Option<T>::Some)
and bindgen Option<extern "C" fn(...)> vtable fields collapse into a single
hash bucket (K=1,171 / 687,386 pairs on vmlinux; K=292 / 79,648 on ripgrep),
causing btf_dedup_struct_type() to degrade toward O(N^2).

This series adds a bounded, FWD- and ENUM-equivalence-safe 1-hop member
type signature (with FUNC_PROTO support and fuzzer-safe bounds checking)
to btf_hash_struct() and a split-BTF selftest covering the equivalence
invariants.

Patch 1/2: libbpf: include FWD-safe 1-hop member signature in btf_hash_struct()
Patch 2/2: selftests/bpf: test 1-hop struct hash FWD/ENUM64/FUNC_PROTO invariants

Verification summary:
- Byte-for-byte identical BTF (sha256sum match) across all 12 tested
  targets (vmlinux C-only, vmlinux C+Rust, 4 Rust .ko standalone & split,
  ripgrep, and synthetic huge_merged.o).
- vmlinux (CONFIG_RUST=y): -5.0% wall time, -4.5% cycles (-565M),
  btf_dedup_is_equiv() -30.4% cycles; C-only vmlinux -3.0% (no regression).
- Rust .ko standalone: 19.2% to 30.2% faster.
- Synthetic Rust enum stress (huge_merged.o): 5.28s -> 0.63s (8.38x faster).

Ichimoku Kagenou (2):
  libbpf: include FWD-safe 1-hop member signature in btf_hash_struct()
  selftests/bpf: test 1-hop struct hash FWD/ENUM64/FUNC_PROTO invariants

 tools/lib/bpf/btf.c                           | 132 ++++++++++++++++--
 .../bpf/prog_tests/btf_dedup_split.c          |  97 +++++++++++++
 2 files changed, 214 insertions(+), 15 deletions(-)

-- 
2.47.3

