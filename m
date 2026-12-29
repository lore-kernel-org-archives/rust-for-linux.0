Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509928;
	b=wuk0oD8Fma7sxQ0mf1oFrN8t6TNjpfVCYeosZ3IThOnCOphhs86BRXn6WyxfI50AvVAK
	 BG27ufxoZ5YRqGAUG3dM81ewStHYAmY3dY8jvvgazqpsj/2AXx5fQwSN50bmuAx1sE3zV
	 q51/EDsIKnXWKjC0LGs5iJ7pKlU7S2aW7CdcE0hgsaokG31cONqrCVCx9Ld6dhD/Ihmmn
	 3Jhwa8LHImoteXXfl3kqx2wgD9jXYwHpnL29oUE148r8qZdRAcd/SBUAWVtjpng5dIptJ
	 wflrzGokB6ihAViu7g9PqF3olerX4YLo48dZlW/gs1W/c0LLWt2el+zuY9BBPDuu6yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HOkPH7EBJOofvD1YWRgv4IDQC5SYDNcTc0vr62iYjIc=;
	b=qYyBrnAmOcVhDuThR93lg3I5YtIrAY/Kbk5qSGmQ8yxoqcsTXDpWLlsPshQZVx2/f4Cd
	 s/bBo0200ByDDzKUuN4toqor9ROSKGVUlOZWLA13AlTMcCLQGJl7EU1aiup7FvXiZxlWt
	 bS6JZBWyFjM/2AUiIxTApYcjC1LMWQ61xzmj/5D1MHhr2gwujErkThlIoT92bIXtWrRec
	 uDsas9SFxov31Y/r9n00XMbKsKv+5ph2Z63o3QdD0qmDT5XDLtC3uZ4NQMJAEiNX3jZDv
	 a85/vwybPt6nW3ullTngScE9/y5ywM9m8pOZASRXKTaemhSyckjC+4IRWDVAyMLSytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd9n6Fww;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1103A606A68B
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 02:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1103A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd9n6Fww
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c344338b16so52298131fa.0
        for <rust-for-linux@vger.kernel.org>; Mon, 28 Dec 2026 18:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509926; x=1799114726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOkPH7EBJOofvD1YWRgv4IDQC5SYDNcTc0vr62iYjIc=;
        b=xd9n6Fwwg35fAiIq7jTm+IjAyGWlUhj2OqcC2yj4j6/VMwEu9F3DHcM973vy74Zg0y
         ZAfCwDvCycWHyWyGHXV2Qyj11dg+HucovBCHUZgbNR/lWMZ+TsxryMTp//KkcFeqC/ne
         D+rKsBWwPmvIx8l/1oX/+Rjx7GI4Vg9tsuPc2hPV/Sl1HmGdfd/5Ex6kfMdCGjIZJeqW
         R/St2yCeCRXejEIwiM4bbEczZIzfUNYdvdDDnSgWJ2JNRNFClOA8IrFmoXCY9nRMBq48
         3YC1AjqDa05b4yz10sr3rx41s0wKKI4K2kqLnkszdsotS+lFLT06PCVZY5ubyMqX2f9a
         ZQsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509926; x=1799114726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HOkPH7EBJOofvD1YWRgv4IDQC5SYDNcTc0vr62iYjIc=;
        b=U+D4aA8STlmnO7Fq//h8X/jX14R/R7OLae2qnPELZh9aYadXPOd/7Q3vBTmFAzgBaH
         w/aQ03kWeBriCKjPOYCGjHOsE7LFEwwtLPAyjMpVstX+CdXtD4jkrrtzacfkR5El1LtO
         fCaX0Em90oNxrT8T8ZUH6h+enRnjPvFFjmJ6GWW8hjkPMzeN04akJYbL/Kqot8hbOEsW
         6nhbpwjb4bos4UuZO8ehTZm53juKU3Am3s6gWIDFMv6oiDCXih9m9jHXmZ4+U0kY5C6k
         CH9YLeyf1ZXVpX7fjvs+cChRPxnRvlILN44FSSOKLx/bxL8AhzKKqfik/OEjqhnDnkhm
         fpbQ==
X-Forwarded-Encrypted: i=1; AL+hErEdqOCS4UFauzvOA9PClcMHodO6JRZUqDgU5iiij8497w1eQ2pAEDjHZ2d5X8d689v1HAwfO1fQvpLIM+/hjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGKp2ilFidtn3cpNTvtNsuz4cjcwFXQERjn/yMLhLQVYBYoy4RS
	1kQt+UL7MFo5LG9BDRGGlTvlQEmszWuHpFLPXXrcuwyL8aK/bcZyNugS
X-Gm-Gg: AZFdTZcX0y+WtdSIO1v+JEHD1BrUz1lbyNL+DR9mYIo+ySDtA+yNF2YbFxf32bVsX2W
	rYm9zG38I8Ip/c4YvlM6PZ2rqN2AZSt9/SzjAIw8eCb9f7YevSVdkdbSuDLU587gCkZSDagZ3hO
	f9JoiiU61M8cuSUHQIBmY9alxc+em17/hSVUIQ2G3fYkzvFhx+NSQP20hGJ6NsAN9z8SadkGa4n
	6Eb0+7nSW7GALOeHrW15pI/yagd0puyf3E94dnSBI5StSbUkZ26yxNW6dKoQVC43nXc/JooZZeN
	x9SN/nmok3PbxMoQ//Mjdjt0ZHkyBQ21lnPA3ce7bmMARFJklC2zngtyofWSEvOUy/mtM9hDxVT
	UusJX2K1l0Dki6Qk/tj5iq/VJCfWSfNB/j/K7W8KYE7PXN31iRiDHHD2JS2+U1BN1XiQImCZ8LT
	ioPceMmHu5anHotT/luiwY61J35ittB43OAbpWFRqaltUPTlL5kGNl3yAE6iZfWd4QxEE0Ys3Lp
	QqxjtNiMT3Ko8ZennrdAA6n1sLFtjOSJDg/6PxF+ggofSwrVnmfbAulmgPInnbsI2px0vVsThIn
	V4ACAU76agcYpAJvQaSbOmaMkAya0BCBSymiNOW+dFrXM0rWfshlfYdWIHT2m6GG/yzhwQXfxXc
	2u2bnvhaT+WWcJxUpUwaTKuooJ6zP+CMqVD2wXdOXRY5TdSHIP35/su7UKmEZbYIld+5Ffc8YFQ
	==
X-Received: by 2002:a05:651c:1990:b0:3c3:9a0b:c5fa with SMTP id 38308e7fff4ca-3c39a0bc847mr34920901fa.23.1798509926103;
        Mon, 28 Dec 2026 18:05:26 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm71375811fa.16.2026.12.28.18.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:05:25 -0800 (PST)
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
Subject: [PATCH bpf-next 2/2] selftests/bpf: test 1-hop struct hash FWD/ENUM64/FUNC_PROTO invariants
Date: Mon, 28 Dec 2026 21:05:17 -0500
Message-ID: <20261229020518.52512-3-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229020518.52512-1-elmokinghamae259@gmail.com>
References: <20261229020518.52512-1-elmokinghamae259@gmail.com>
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

Add split_struct_hash_1hop subtest to btf_dedup_split verifying that
btf_hash_struct()'s 1-hop member signature preserves deduplication
equivalence across base and split BTF for:
- PTR -> FUNC_PROTO referencing FWD(struct) vs full STRUCT
- Forward ENUM (vlen=0) vs full signed ENUM64 (size=8)
- FWD(union) vs full UNION
- PTR -> CONST -> TYPE_TAG -> FWD(struct) vs full STRUCT
- Variadic FUNC_PROTO (void return, type_id=0 variadic param)

Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 .../bpf/prog_tests/btf_dedup_split.c          | 97 +++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
index 5e0feaf46d..323c6da3f3 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
@@ -743,6 +743,101 @@ static void test_split_funcs(void)
 	btf__free(btf1);
 }
 
+static void test_split_struct_hash_1hop(void)
+{
+	struct btf *btf1, *btf2 = NULL;
+	int err, t_int, t_s1, t_p_s1, t_fp1, t_p_fp1, t_enum64, t_u1, t_p_u1;
+	int t_tag, t_const, t_p_tag;
+	int s_int, s_fwd_s1, s_p_fwd_s1, s_fp1, s_p_fp1, s_enum_fwd, s_fwd_u1, s_p_fwd_u1;
+	int s_tag, s_const, s_p_tag, s_fp_var, s_p_fp_var;
+
+	btf1 = btf__new_empty();
+	if (!ASSERT_OK_PTR(btf1, "empty_main_btf"))
+		return;
+
+	btf__set_pointer_size(btf1, 8);
+
+	t_int = btf__add_int(btf1, "int", 4, BTF_INT_SIGNED);
+	ASSERT_GT(t_int, 0, "t_int");
+
+	/* Full struct s1 + PTR -> FUNC_PROTO(int (*)(struct s1 *x)) wrapped in Some */
+	t_s1 = btf__add_struct(btf1, "s1", 4);
+	btf__add_field(btf1, "a", t_int, 0, 0);
+	t_p_s1 = btf__add_ptr(btf1, t_s1);
+	t_fp1 = btf__add_func_proto(btf1, t_int);
+	btf__add_func_param(btf1, "x", t_p_s1);
+	t_p_fp1 = btf__add_ptr(btf1, t_fp1);
+	btf__add_struct(btf1, "Some", 8);
+	btf__add_field(btf1, "__0", t_p_fp1, 0, 0);
+
+	/* Full ENUM64 (signed, size=8) wrapped in Some */
+	t_enum64 = btf__add_enum64(btf1, "e1", 8, true);
+	btf__add_enum64_value(btf1, "E1_A", -1);
+	btf__add_struct(btf1, "Some", 8);
+	btf__add_field(btf1, "__0", t_enum64, 0, 0);
+
+	/* Full UNION + PTR -> CONST -> TYPE_TAG -> STRUCT wrapped in Some */
+	t_u1 = btf__add_union(btf1, "u1", 4);
+	btf__add_field(btf1, "a", t_int, 0, 0);
+	t_p_u1 = btf__add_ptr(btf1, t_u1);
+	btf__add_struct(btf1, "Some", 8);
+	btf__add_field(btf1, "__0", t_p_u1, 0, 0);
+
+	t_tag = btf__add_type_tag(btf1, "rcu", t_s1);
+	t_const = btf__add_const(btf1, t_tag);
+	t_p_tag = btf__add_ptr(btf1, t_const);
+	btf__add_struct(btf1, "Some", 8);
+	btf__add_field(btf1, "__0", t_p_tag, 0, 0);
+
+	/* Split BTF using FWD/forward-enum equivalents + a distinct variadic FUNC_PROTO */
+	btf2 = btf__new_empty_split(btf1);
+	if (!ASSERT_OK_PTR(btf2, "empty_split_btf"))
+		goto cleanup;
+
+	s_int = btf__add_int(btf2, "int", 4, BTF_INT_SIGNED);
+	s_fwd_s1 = btf__add_fwd(btf2, "s1", BTF_FWD_STRUCT);
+	s_p_fwd_s1 = btf__add_ptr(btf2, s_fwd_s1);
+	s_fp1 = btf__add_func_proto(btf2, s_int);
+	btf__add_func_param(btf2, "x", s_p_fwd_s1);
+	s_p_fp1 = btf__add_ptr(btf2, s_fp1);
+	btf__add_struct(btf2, "Some", 8);
+	btf__add_field(btf2, "__0", s_p_fp1, 0, 0);
+
+	s_enum_fwd = btf__add_enum(btf2, "e1", 4);
+	btf__add_struct(btf2, "Some", 8);
+	btf__add_field(btf2, "__0", s_enum_fwd, 0, 0);
+
+	s_fwd_u1 = btf__add_fwd(btf2, "u1", BTF_FWD_UNION);
+	s_p_fwd_u1 = btf__add_ptr(btf2, s_fwd_u1);
+	btf__add_struct(btf2, "Some", 8);
+	btf__add_field(btf2, "__0", s_p_fwd_u1, 0, 0);
+
+	s_tag = btf__add_type_tag(btf2, "rcu", s_fwd_s1);
+	s_const = btf__add_const(btf2, s_tag);
+	s_p_tag = btf__add_ptr(btf2, s_const);
+	btf__add_struct(btf2, "Some", 8);
+	btf__add_field(btf2, "__0", s_p_tag, 0, 0);
+
+	/* Distinct variadic FUNC_PROTO (void (*)(int, ...)) must remain in split BTF */
+	s_fp_var = btf__add_func_proto(btf2, 0);
+	btf__add_func_param(btf2, "a", s_int);
+	btf__add_func_param(btf2, NULL, 0);
+	s_p_fp_var = btf__add_ptr(btf2, s_fp_var);
+	btf__add_struct(btf2, "Some", 8);
+	btf__add_field(btf2, "__0", s_p_fp_var, 0, 0);
+
+	err = btf__dedup(btf2, NULL);
+	if (!ASSERT_OK(err, "btf_dedup"))
+		goto cleanup;
+
+	/* Only the 3 types for the distinct variadic Some (FUNC_PROTO, PTR, STRUCT) remain */
+	ASSERT_EQ(btf__type_cnt(btf2) - btf__type_cnt(btf1), 3u, "split_type_cnt");
+
+cleanup:
+	btf__free(btf2);
+	btf__free(btf1);
+}
+
 void test_btf_dedup_split()
 {
 	if (test__start_subtest("split_simple"))
@@ -759,4 +854,6 @@ void test_btf_dedup_split()
 		test_split_loc();
 	if (test__start_subtest("split_funcs"))
 		test_split_funcs();
+	if (test__start_subtest("split_struct_hash_1hop"))
+		test_split_struct_hash_1hop();
 }
-- 
2.47.3

