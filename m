Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671596;
	b=3LcxC2LFvHXyqgMoOh+hrLTrQBwSKCxHpdsNU6DLiA4iEHMFd8NKuSVRASwzWaEcIdk0
	 EgfisKO2et0PsVhBv0nRX1mEO5iAKabZgEo2Daixb+pJywh6TZ0wjH3c7nPAaG9XxOLXc
	 Hve+mBrQ6q/Ipfi7NHoB8ZcYSwNy8A3ESaiulBe/e5QrsNgBiQQd8poffNyRW7jd4qPky
	 UrrBkDcS9WMgph5wl15tJyLtM4pzZTZ8F1KZi9TDsZyejLoB85wAgvzHcEBbFX5/7DccU
	 IgzQtza89hkFLBO3iPLFpMf0CWScxEduqDY9mU8Wt5EGflPSJkQTTe1PZKZrK5sYWdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
	b=Jh1mdeDDMSpA2p2rdlxwHbnkQ+g0BPhVM3lZpZZLtJtZwzzRafm6RMiaP5qh7Dk8VWGB
	 0Q2hxziUnQ4YPkPAmupyqsKDrh2Ycb7Clxao1e3C0iaY4W3nsaI+9L6YJ9F0P3+QsKjqi
	 4VUGz0YU1Xz5/8mxjnjHJuNbVDqvn8Bdq60DJPHRL71J1cFyWMSoiA8Sf6cyHOaiFQq9t
	 lZFFI6FEuQRPo7pIYUtNlFabalhEQ7jctDegdR/bx3FmtTaWixnjp1iHqCr6qq+8GMNJq
	 l/87qz6Wawc8sD2WfnSKkT3nISL8ggvFuFzBWyvTni10eQi++IH6P/Y5WRS5xPpFr1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBAF606A336
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 19:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBAF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55df91cf1e0so35931cf.0
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671595; cv=none;
        d=google.com; s=arc-20260327;
        b=pZgfxEjvIxsKsZtsXCRjUJD492g2m6jT6fWYxAQyYgdP+ks4YflA35BEjX9FLA98fk
         LASVCayTmrJbzNlyidf0pknFxjRBW8ixat1Bo2y7FBz7+gRhMZiLaacEy6YvLwMNcoC0
         nNlS7BzokGJWOWtZGgyQaXKrtMhSENhveHVaTFds52jxIYAOTHQ+cBv+uF+HimMvBBJZ
         Po+NkiSdPN6MwIXWgU6Te++3gQJOZE4GimsE4zHUOTRmV+QgJUw6bev0Gt77wbkZT/KU
         cbik+7P7MLMH4uXd+5Dg7vFmM5DJGmSMPrH/U4HG9lzcDgqGiCue4JYyoLgnK1JhgkFQ
         DZ3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        fh=uni7rq00JUo+VlMsuvQOjtO3RwBEvhW2XrCu166Syls=;
        b=HREUxWrH5enTUjxKjMxMm6jlTPNUQ3w6xlMUhNQ8rRzc+TZfXBowh+Ug2/UM2dur+F
         qOibuUe/6xWQXB8ysilEp/8zqrn0Qarui2D68OJyciJ67VJH2wjuJXfT64CJYAjQpdkI
         jALfeBCtZFpDQ88vBtpaiSJHPaK09hPuaVc6sej8PJOK5b3KmpXSX77dEtwU8rPBDk05
         WSZdixstZAuiAes60SvJZny5lXn3t75zGNWPxMffbez7SDjmJ2VFbmvzU16uknIPvcaY
         714ExEWSE2gIX8ywt2hesTiBUX9CybtxpcHPggJakbaA3lU1ijhQR/8ck7d6GekqM335
         ZQ4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671595; x=1797276395; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=gYKOpguTZhpHlnzp51/DKhMC/mihc0elfdG1D4oIeoQdRxDoVIOrAEI9+bLCmIgAWS
         dhLGpxmO5eyP0BObYfNYCqnqevIlupl9m+1Equ1c470tV2AD5HoF1Aqz6Ts/EM06kIk9
         tBQA2KcLgfh2Yro9Z5jBtfCs/D3WUDZq48RAObDbwwIROabxBxqyeyxZ0z3zf+RXIYZ/
         QixdygSorqHvoa5tLwx5M7AScfxJcWegcb24aZdftxWBcHjvn5+0mtNOe/wccSRKMZBN
         ZQG4FOhikZgYikTsLJvulUaw66DF8+7v6OzrhkyGsu9JBAZNuPV4k7iSQ9a0YSizlo0B
         ULag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671595; x=1797276395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=k42APxcOVDvzQqiz3AjqDb18QskJ4n6sTRdQO2/fGHPc5f7z/1hRKOCbG5n2Af5h/7
         JyZSktAQ2cy1NejdSwrhr8HijYVWPgZMkGlgB6izX+T+hW5dzHJ2Ssufh5l9jOYI0bqK
         MdcNow00ikMTQn5ywsCqmiCCC/JNafQF3x4ry9h9U/xLhr/Tfiz1bZmYNT1SwFo4Iir2
         +/mYJ3F6A5oZYNlw9c2cA4dUndHo38UdtRNpgSb/0E0+LERdZB+CAbhRLYpGiE6x1fz7
         rK282Y9Har0o4toRJfHkkNy6HoVwHAGfAp9OrHwylDdpb+pzBzzV/QK2QVCreAlouL3E
         jVGg==
X-Forwarded-Encrypted: i=1; AL+hErGzK337dK2SH6FIquTsS7Y0sXfBXpWPCqhzqnaqMRGtU2g8XcK0dhybcsXSX3bjtg3ZdMR2BUaBVGGwrfM+aw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Rqc1vTFwOjA1hhuuk7QF917CpUml3W+lBIAumSNbtIvQMjdo6
	/wBvzINU5+xy25C3cqX0sADTHfzubyIhSFoWlWUIfrOrnpEX6mRhYv30iEBU9z9jouCxJFN1h/2
	fYRBhrFYeCj8GoTDEA7cRtGNf/+5uEsa4RfYd5Gj+
X-Gm-Gg: AZFdTZc465gebLcIrc+AxNDZT54tnuKjgiPwHumhY7kZVjWGjPxO9xk9MexRNMpMz8P
	iuf2JiMcLerk4+daxU10g5eSFOaNKHo7aE8XsDhPC81MT4ZdlrECE4doEPcyYhJhXCEstjVgQ6N
	urXJI0nhghdH73fQi7ErjdachShNrMnIfKxzmc5AD/e0zLtIfufv/RE1cOoKiF1H/gkwK0yeGpD
	m/vdWB+ddJ8OHVvacADwm5RNjQtAeG+eD0qmB7VbxUeoOlLp0Bu3rbodhZaQR8dKbreVk8pP1xX
	SJROgCqflHit/W+R/3LhZpLzPiqdmDkSO4eQ0kUUnBwJzEGVca/jo5l6hzkFmZuh3Ar+wRLqoF5
	ogrJQ/MNu/vfv1YEnF/sJ4SdAASjgmyCOFY0kx2/n8tErZDV2uYJS2eUQMvwYaag/1Uc=
X-Received: by 2002:a05:622a:5e19:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e6838c429mr1240021cf.4.1796671594322; Mon, 07 Dec 2026
 11:26:34 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-2-irogers@google.com>
 <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
In-Reply-To: <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:26:21 -0800
X-Gm-Features: Aa3M54pdSn1ACXqhMPZocD5LYCVsCwdKA7URQeB_jiDwlVn9sm56fs8g-vdaeU4
Message-ID: <CAP-5=fWx_4cfutuGh9Ld0Ysz4DOjL24YG7Z7HAbcuWf1F6vF5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:37 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> Hello Ian,
>
> great work, I like it!  I am working on adding s390 support on top of
> your series.  Some early feedback.

Hi Jens,

Thanks very much for reviewing and working on s390 support! I've
incorporated all of these suggestions directly into RFC v3 so s390 can
layer cleanly on top:

> For s390 support I plan to add the following:
>
> For the implicit DW_CFA_val_offset(SP, -160) rule, as the CFA is defined
> as SP at call site + 160:
>
>  * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
>
> For DW_CFA_register (mostly used in lead functions to save FP and RA as
> well as SP):
>
>  * @DWARF_CFI_RULE_REG[ISTER]: Saved in another register.

Done in v3: added DWARF_CFI_RULE_VAL_OFFSET and DWARF_CFI_RULE_REGISTER
to enum dwarf_cfi_rule, implemented DW_CFA_val_offset /
DW_CFA_val_offset_sf (for sp_reg) and DW_CFA_register (for sp/fp/ra) in
kernel/unwind/dwarf_cfi.c, and added KUnit coverage for s390-style
sp_off = -160, DW_CFA_val_offset, and DW_CFA_register.

> For s390 support I plan to add:
>
>  * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
>  *          otherwise, caller SP = CFA + @sp_off.
>  *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
>
> That would be used in dwarf_cfi_parse_cie() to initialize the SP rule
> and offset.

Added s32 sp_off to struct dwarf_cfi_arch and initialized SP to
DWARF_CFI_RULE_VAL_OFFSET with arch->sp_off in dwarf_cfi_parse_cie()
when arch->sp_off != 0.

> > + * @cfa_off: Byte offset added to the CFA base register before or as the CFA.
>
> As a non-native speaker I have a hard time to understand that comment.
> Wouldn't the following suffice?
>
>  * @cfa_off: Byte offset added to the CFA base register.

Agreed, simplified to that exact wording.

> > + * @cfa_base: CFA computation mode (&enum dwarf_cfi_base).
>
> What about renaming to cfa_rule?  That would nicely align with the
> {sp|fp|ra}_rule and *_reg.

Renamed enum dwarf_cfi_base -> enum dwarf_cfi_cfa_rule and cfa_base ->
cfa_rule throughout, and added sp_reg / fp_reg / ra_reg fields to
struct dwarf_cfi_row.

Also note that following Peter's feedback on x86-64 kernel unwinding,
RFC v3 is narrowed to the user-space unwind_user series (8 patches),
with the standalone verifier split into a separate companion series.

Thanks again,
Ian
