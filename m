Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796463981;
	b=RUcbVYaWbtpIvHrC+n+7Ew3BqWyQGFQaLXFGK8tQa8JN7Cju8cNIPdL1+Gk2id7XK/1T
	 9XUKfWtEbvyTNaHba7JN/ySssaVqEyp24R6pDWHBfYquqQA62XPMfzLslwI78Fmk4V5uU
	 95zSNui0vzCLg2gK1qbNQUtcDCs58qfdqqU1HJ1Rmm2njF/Fns70EAdylLOZ0ZqeKMQ3K
	 7wAvjLbahwSbuLOUVk80RTYdHSf+FkP0QRsTnspPI6nRq3m2qWM0X1Ya49ACrrkRc6U9f
	 mmviLH8xYX0hxGYCMLhF8H1/t/ZuBYAcJYI2ADO+BaRDHUHHwlNO7sz6zbfgpTdod2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463981;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CbFvhTlQAVMdI1j0NMZo5FchYCJCpEWMh4ntsNLz9H8=;
	b=uGLDBDEDRht51s+bvdRHABDeW7rT5/uRNEmTbAAVN9JnPzAQPhhzytswkIQ8mLvi1U8V
	 eqHQuY60qN9CLe2Ws6od+OIe778Z2wsrFV2IEovJuSBRCWPwShq+0whZPpmLG0+FTf9hP
	 Q1MUsqlWckonqFx2G1NddT1FCsLnz3/14sY5Go12phc55BI96URnaF29LFKdbo7XHWnDZ
	 YtlAQCACVbw8QkU+e0rz1UmVPn7aBhKXltUeumTYUdyvYKvxNrdjDCH8OyP4YhUIoTNGc
	 F6n4uJlCRJGQzb2itmrRkwzI7YzT+lCz/SCAz7CC6oxxwY/EAaq+BbGfJLB/5hthzqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ULak8VfR;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FDF606A32F
	for <rust-for-linux@vger.kernel.org>; Sat,  5 Dec 2026 09:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26FDF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ULak8VfR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796463971; bh=CbFvhTlQAVMdI1j0NMZo5FchYCJCpEWMh4ntsNLz9H8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ULak8VfRdsi2XHVcYEiZSC2+5O6xh7ZoZGFUIZRDkvKQeQPVcGCC6DAT7bC6PkzrR
	 XK78phaF8cJdSB0tnOr54jMMsqaDI3KGen8lfAXOf/rSSaPU1z45JxmVbIBhcxMxJJ
	 R1Iduu2t/JCKnCJJXSSsIy/3EW/fQXo+Dj4RsDjY=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id B8794CE1; Sat, 05 Dec 2026 17:46:07 +0800
X-QQ-mid: xmsmtpt1796463967tm5z9r7jq
Message-ID: <tencent_DD14C9B737B5E33E88714C74BA1B4A3FB20A@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznL0IQPv3bfDWOVY81c8qejzzkll7fh+O9uF8oNGe7PkWFsB2M5k
	 BB03/2ZYkWeVT/Bj4lkfA89K6tKq9yKGLYCEBBx/YbIvkJbEgD2wWzREWmOsr8O4j2MDvtRqBNje
	 CKtuRTluQ+0PgtHOZeHP8LlxnH96TBgyQgshnbWVVk/BVJRSKPlvgaIIco5kiEmtthJbi+BDMeh1
	 +PYd1lZNiXrS7T5sHQmEeDvaljlPTafcw8gpUCj2ERAEDSZNuX93/QrX+5Agr9HiAJTFMpEmkoVR
	 ZqCP9n5495lEPcu2dPr5jzgROcKf0xVMQ52G88ciuVL8KiTCFJw4ottyaaP1+3e6E2AZYQJmATi7
	 3v/RcraRw6x3vW6YhbWRie3zpr7gPDTe/jwVPvO9+QLDgcgPErzRqGOgVSQHzZnllNRkCRnxRACa
	 5vRRuKv3sO1fOt7u5zMq3BcDq9px+M7OHiWgbr5Jhk/6xNtNjM15nbwszkAxljJSzUM8tMPho4tG
	 sKKY3zfgiN+xBvruQIYYphlvUo2DsayxcK01wWOwsGvT+dSe9IsvZjAhzjockuqFlFEs32b12YoO
	 sAB7gdY9PyGiy0c21XXlmIlkFKffFvgEX2aGWygpp5zsjqkj8RL7IqYVPtNWMIOQcJACMzvpnrRk
	 8KvIvl8ymTu4e6sSL/usf72FZIiv8NlOBRQYG5Zk2n8sGY3fE4oDI3r5TttwHwqjIhLWf8LB3zGo
	 Aqaa6uljQDI7hKtWa2vTnGIvSB1S3Ndaj+yz4z/ydNxyAYCaEv9zNV04JivUzgoiVSg7cqV96wKi
	 Ti/fvABONOH6WWFa9Bf/mN23dFRGis+Uu8ntFpQ/xPSNGCVWqIzZIaFcvCI4q2697qwTEPCOBy8F
	 hzb36yWdL0IydQ+VUKJf1k0fA80OeoEuKkdG+Ecka8Cs7haEwtGFZdoByJosM0aERS98v7msoLAb
	 mYkDPR2++yX2348p/5sewKpiasLWbP0+geOenudnxKdHLTzvVA4J8xlJtd+C3+qsM5TcmPQM/kIb
	 EbGrS0CQgFOvXA9l7IxqrZE74cMbMU8xzh7VWIxj/LGjSROF3Q8zBq0cX5hus=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Shuai Liu <847807867@qq.com>
To: michaelkongboming@gmail.com,
	rust-for-linux@vger.kernel.org
Cc: acourbot@nvidia.com,
	gary@garyguo.net,
	yury.norov@gmail.com,
	ojeda@kernel.org,
	dakr@kernel.org,
	aliceryhl@google.com,
	boqun@kernel.org,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	nova-gpu@lists.linux.dev
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield! overlap check
Date: Sat,  5 Dec 2026 17:46:07 +0800
X-OQ-MSGID: <20261205094607.1502679-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204034830.117532-1-michaelkongboming@gmail.com>
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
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

Hi Boming,

I verified this patch:

- Applies cleanly on master (28a23309c8e4).
- Full build passes with CONFIG_RUST=y and CONFIG_NOVA_CORE=y
  (clang 18.1.3, rustc 1.100.0).
- KUnit: rust_kernel_bitfield 7/7 pass, nova_core suites all pass in QEMU.
- I confirmed the check mechanism itself by temporarily inserting two
  overlapping untagged fields into TestU64: the build fails with
  "overlap_probe_lo overlaps a previous field". So unlike what the note in
  your patch says, this negative case can actually be exercised by anyone
  building the tree, even though KUnit itself cannot assert it.

Regarding your note about a preferred way to test compile-failure: there
is an in-tree precedent for compile-fail testing via rustdoc doctests,
rust/kernel/types/for_lt.rs uses `compile_fail` on a doctest, and
`make rustdoc` checks those blocks. A doctest in the bitfield module
documentation might be a way to cover the negative case automatically.

One question: Yury suggested in [1] that embedding (a field whose range is
fully contained in another) is common practice and should not require any
annotation, and proposed an explicit `#[overlaps: foo, bar]` syntax instead
of a per-field opt-out. v2 does not seem to address that yet. Should this
wait until that design question is settled?

[1] https://lore.kernel.org/rust-for-linux/axBhDfHJWiJCM-Ne@yury/

Best,
Shuai Liu

