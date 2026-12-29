Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504557;
	b=20/H4PzFOPQR2vMDWZO7pv4325TGyr+lgFZOI3ijmTpuFEz26al+icm1488whUI0tDKV
	 WyF0eApoKBO9VXz2Ln92JCK6CDyGqNL9dym16FwvQ5vIGxrVNP5mZ1AFgaROEQRiehROk
	 ZIqeRMEzOX7yLN9smxtCb0AQL2XVoHglUnEUdT89K8N6DSKAXEU3X3ESsbr4LRIecht0d
	 QNisLew7Oy/WdeV5LumjjifT5BAjLHvA8B6otpRilDS/As4gwsaa6iXlyGwgmxg3cxxpY
	 tlqrna+775tN8xdqIJyKOf8wH7WZU26tC62pAlUGFMzaZUx46Tdp+QZPS2WorGMuWVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=W2nv88jpIdv2g5ZGNaqXayz7/DoUdnEzXLMYdJTQK5E=;
	b=ya/a62HhQbjwFAYJSJMFGfbQ6wBuXWgrelh9567mQrRr1B5F12CXYC5sgAaxH3VM9JDD
	 cTq7+ve4e8SpJrQAVZdFdLSWwRoY2cg1ujBg8eDPHC1PjEZ2apmx921Fof890EGfuf5IQ
	 CnF0lfGW9dqEBRXltT3kaoLg6Phn75VMk1kHp46nWEzUCPAe0n+js0LEuR38Y6D91CJt/
	 lTsGgiCoL9IkFKcWK7Nm+cQJpx2Jn78cRAwtNwG7iVEROZDKR6s/KT/ngVZx0okCwoYW2
	 aKZ/fM3stU8+5Pa5dL+MDli9DgCnlx6/HrfxWqO1KnhdUNypP2wFX/d9DmkA2YBOFwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvnPTOdA;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC1E606A683
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 00:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC1E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvnPTOdA
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3be058bbc73so39741591fa.1
        for <rust-for-linux@vger.kernel.org>; Mon, 28 Dec 2026 16:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798504555; x=1799109355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W2nv88jpIdv2g5ZGNaqXayz7/DoUdnEzXLMYdJTQK5E=;
        b=tvnPTOdA5Cra2dG0zLJQfKv9frdHQPKUQEk9PQht7s+8UqQ6HvsIoGu01s7BTBra6Q
         Ks4sxuJXAnPucwLt1fOy0Bm0s2/8B4kQrUc9cs15cUNEM3TI+WCNX3w58knbK0Tc1lZj
         xg/EyK6tpmigwi3cIEhXmt7yVRJj4enfDGwfLzXDFJTXy09sQOUoNfvk13U1uPVijyON
         usPnCU+TaJXEOVv39BUFwXiwzLBH64f/YS1AbcCwoncBM1msG3MGNMCeNF73EJTxuDXj
         IXQbzpirGWD8d8HWhsby02QE1/sUd7kxREFj5Vwp/wqy6Lpc4RBQfgnhsO52VfrB6kWR
         +jFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798504555; x=1799109355;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2nv88jpIdv2g5ZGNaqXayz7/DoUdnEzXLMYdJTQK5E=;
        b=JdOAZ4Luv6g9aHGxYs4quqZIAqni9FfPaplq64X6lZ2dwQogw+UhPEVVzDLFQ0EwYg
         ZibizT1e3VMFkc7npPXYEF/70Dg9G7H8ah6f5hvyazYjEzq2Uz/onZPsBQlVF9dV0AJm
         fGRKdotTQLk1ske+pmbVw69qgTFvlfaP5HvNgx5f9khB0GkCI1cfy9htghkf5jy5Uyx8
         kdT4b/+QB6wCkTNENrvAyEe8l5TJ7xeylW9vpeNVJ79b66uREZ2zBWckf+oVcL6TVBCu
         kjVu9RjRdptSmFc2f7OHKm3EC6UKenQAbAWGq+xG53an9+ECFy0TyhSJvHe+mXtsX49g
         r6hQ==
X-Forwarded-Encrypted: i=1; AL+hErGF70uqkU5ELd+TlsDBII8yXeFhsUtfCVi+W962mNlVYlDVth+5PKIEweR4JRG2YP+MEnBdSWrDpziQeSHRyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWNID0MmjRonmngUWAOrrBVOkwJz33zwlCiTlYwmO57p1YCEa9
	emHGnawdo2/FVe8/02m/fazwMweLr71X64s+hmHhnOT+d1L3QwHN6NjQ
X-Gm-Gg: AZFdTZciNnl7JjbSOFzAPag06W9NpOo2hiV49K8jb56gStWE5TjdOnDBj5iaJT8mgoF
	E2h/KsC/fYbK+QSp9R66a/a/gV8p0jVew8wGd85CKfpRzlTTjagXXy2S8o1Sf5cwD6YOb5GyaXl
	Ky8PcCaJWCKYZRIHMeELhH/IQIKgrOzMd8QPr649HLjyhgV85/wspISo4Pa8nMgCFG1unoLtJ2y
	lMw36A62vTe5FL9DCwU0nUXLY1IizhpOMZrUtoXKlqJ6DpDjjxVn1QoL7MqP7teJnOs3IBCnSf8
	54iD4zgYPVs5GTmDpmrfCCno5BBGoZKEaXVzDVD9hPJU7hm7xczmJCOOuDGje7AKqVBis8A8N1r
	H88cuj/MhGyGYJmOC5nAAlGYw70mJ2N0JOB3kfZZfKZjM4Bkbps9nejvmiPxfkieutHK2WTqGRH
	poCUFWkm8nuT19a+uhTrC2OfXuyMY195ZoMgOf5eU3kIPhlHe/K1miNmvwrdR6ER1bO+yFDtgCk
	CjmQO5/IQVgC6gKhs68iMGo2ag27rgCE1j4dqlB4vaJscRVSuqhGXmi0QnThehitFjBPyS7MF29
	bmqi/yi0aibUTXBOcnp5IzI3b0UU8fAscEuMj4MhMCDDrOq1d+OPHDaKQkEirwf9Trtexi1HRx2
	2ov/iIrzQLTIyYHXcX6bZJp2pW+dWF2twhiATyZn+Q8uMKEg+E1BctnRWe4nYEk/ggfAIIIzE1A
	==
X-Received: by 2002:a2e:be0e:0:b0:3c2:87a9:dfc4 with SMTP id 38308e7fff4ca-3c287a9e1e6mr45181571fa.8.1798504555017;
        Mon, 28 Dec 2026 16:35:55 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e8b2sm72012261fa.24.2026.12.28.16.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:35:54 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Alan Maguire <almagui@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: bpf@vger.kernel.org,
	dwarves@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Yonghong Song <yonghong.song@linux.dev>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>
Subject: Re: [BUG/PERF] libbpf: btf__dedup() approaches O(N^2) on Rust enums (+ ~9% in discarded pr_debug)
Date: Mon, 28 Dec 2026 19:35:41 -0500
Message-ID: <20261229003544.23369-1-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227230048.7236-1-elmokinghamae259@gmail.com>
References: <20261227230048.7236-1-elmokinghamae259@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Following up on the synthetic benchmark above with numbers from a
real-world Rust binary — ripgrep (496a9db, rustc 1.101.0 (4fe83d837 2026-12-22),
pahole v1.32; target/release/rg built with -O2, debuginfo=2,
no strip/LTO, 16 codegen units: 49.16 MiB ELF, 333 CUs,
1,957,418 DIEs, 9,616 DW_TAG_variant_part, 25,933 DW_AT_discr,
12 DW_FORM_ref_addr entries in .debug_abbrev; .debug_info=15.44 MiB,
.debug_str=10.54 MiB).

Short version: the same shallow-equal collision pattern shows up in
real Rust code, though at ~18.5k BTF types it is still small
compared to DWARF loading.  The bigger immediate wall is non-C type
names in btf_dump output.

1. Real-world pahole / btf__dedup() profile

Median of 3 runs per mode (pahole release build, -O2 -g):

  dwarf-default:  1.690 s wall, 363.77 MiB peak RSS, rc=0 (stderr=1)
  btf-default:    1.070 s wall, 249.17 MiB peak RSS, rc=0 (stderr=0)
  btf-merge:      1.080 s wall, 249.17 MiB peak RSS, rc=0 (stderr=0)
  btf-single -j1: 1.100 s wall, 249.12 MiB peak RSS, rc=0 (stderr=0)

The three BTF modes are nearly identical, which matches the presence
of DW_FORM_ref_addr in .debug_abbrev (forcing the serialized
merged-CU path).  PMU counters on btf-default: IPC 1.664, branch
miss 0.676%, L1D miss 2.223%, ~1,962.4 cycles/DIE, ~207,722
cycles/BTF type.

Flat perf record attribution (btf-default, symbols >= 0.2%; the
remaining ~23% is spread across smaller symbols):

  12.07%  libdw pthread_rwlock_*
  27.66%  libdw / libelf parsing
   7.59%  libdwarves hash / lookup / mem
  20.32%  libdwarves walk / recode / encode
   3.77%  libbpf btf__dedup() & helpers
   0.83%  kernel page alloc
   3.73%  kernel other
   0.65%  libc other

So on a single binary of this size, libdw/libelf (~39.7%, including
~12.1% in uncontended rwlock) and libdwarves (~27.9%) dominate;
btf__dedup() is 3.77% and pr_debug overhead stays below 0.2%
(compared to ~9% in the colliding synthetic case).

2. Collision buckets and FWD-safe 1-hop hash simulation

The produced BTF is 1.39 MiB with 18,492 types (12,994 STRUCT,
166 UNION, 3 ENUM64 — all 8-byte; 2 INTs > 64 bits; 1,176 ZST
structs).  Grouping surviving STRUCT/UNION types by the current
btf_shallow_equal_struct() key (kind, name, size, vlen, kflag,
member name + offset):

  distinct buckets: 11,188 (49 with >= 10 entries, 3 with >= 100)
  max bucket:       292 (STRUCT 'Some', size=8, vlen=1, [__0@0])
                    followed by 163 (size=16) and 119 (size=24)
  min pairwise comparisons: 79,648

At 18.5k types that quadratic term is still quiet, though it would
grow quickly if multiple large Rust crates/drivers end up in one
BTF image (e.g. a 10x larger 'Some' bucket means ~100x more scans).

In a static simulation on the same .btf, adding a 1-hop signature
from each member's referenced type — intentionally grouping FWD,
STRUCT, and UNION into the same class and omitting size for them to
avoid breaking FWD -> STRUCT/UNION equivalence — drops the collisions
sharply:

  max bucket:               292 -> 8
  min pairwise comparisons: 79,648 -> 142 (560.9x reduction)

(Obviously a real C implementation in btf_hash_struct() would still
need care around unresolved references, typedef chains, and
anonymous types; this is just to show that most of the entropy is
already one hop away.)

3. Static BTF name audit and btf_dump -> gcc -fsyntax-only

Static checks on rg_default.btf:

  Non-C-identifier type names:   9,033 (8,869 STRUCT, 164 UNION)
  Non-C-identifier member names: 0 (0 duplicate member names)
  Non-printable ASCII names:     0
  Names >= 128 bytes:            2,149 (2,117 STRUCT, 32 UNION)
  Names >= 512 bytes:            167 (all STRUCT; longest: 957 bytes)
  Unbalanced '<' vs '>':         115 (e.g. fn() -> ...)

Running libbpf's btf_dump__dump_type() over rg_default.btf produced
an 88,360-line (2.52 MiB) C header in 0.039s.  Duplicate names are
already disambiguated cleanly (4,031 'struct *___N' entries,
including 857 'Some___N' + 1 'struct Some {'), and it emitted 999
empty ZST structs '{};' and 17 mentions of __int128/u128/i128.

Feeding the header to 'gcc -x c -fsyntax-only -fmax-errors=2000'
exits with rc=1 (3.435s).  Breakdown of the first 2,000 errors:

  1,342  generics ('<' in type names)
    332  other / cascading syntax errors
    193  missing Rust primitive typedefs (unknown type name)
     54  tuple / dyn syntax ('(' in type names)
     45  closure environment names ('#' in {closure_env#0})
     34  reference / slice syntax ('&' / '[')

Hopefully the real-world numbers help calibrate priorities between
the btf_hash_struct() scaling issue and the Rust naming/btf_dump
side as BTF-for-Rust progresses.

Best regards,
Ichimoku Kagenou
