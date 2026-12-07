Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671706;
	b=L6dc1WUHok5pDlMVO3MHlWqGEPjHII8a9PwipwnqbsC7pfMK603yw+WptJoNW5aRW0vE
	 Qg0biNErhi9+pXtWP2SPqbmCUPVTQCJ1W/T3F179oi/QvCUhD1ZgvoRAwhojpmKcgIEPl
	 N0Ts5JtFlKpFcX/lTXG1tyWE9La5PLGRZ+VGI2slKfEcJD8oyD/AiP73IVE115bbvUoU9
	 cdJtvRMol4ujxfWk1ycObaNL/k8yZiWqpyPL+zKMTIBLFMtJjVmsIQTmw4C1zHBTn0Q7L
	 Sv0vSdhSZmDMOM3iW/JcSaykalxIcvokuv+SnjhfHmeuAcmdQZiWke/TvvTnSvjSb0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
	b=xm8ZZ7QjAwD7cMmPZTdUFx6wJ4FpUSxPCnS7r6G9KOB3Q6tPLp5vOVyfdcnz1IiOpTj2
	 VNu1UuLKEXOHEYDKEhWpkcw6stqgyLzJhmEfTHIKJydwaqYrtkhnyU1RGbbY7jZejbMr4
	 /tc6aTzJVbx58Fa9/YuzDo11ZDAyRJOCvEgbzZTURxQ+887PV2CUMrwE7AZWYFqROB15m
	 m0rsh5hCc6cUd1XOBOOoQFazw8IRHu0ga40nzOfeo63Wc4QFr3GTv7snrTCgAaCCJFv+z
	 iVWzDBoFgaqUbEpzulGr6yds0iAmblfytzxDBdOkYChz/cVXd8G/IMMFBEfrCAoDcvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="m5vdB/BS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2E0606A32F
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 19:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A2E0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m5vdB/BS
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55c7445cf85so40041cf.1
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 11:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671705; cv=none;
        d=google.com; s=arc-20260327;
        b=iLApryE+9xRC8A4SluHCHm8LS28RhuURPeh2upc6EAPC5esp4yfunx2jed8qa0AabA
         EwlHHQJ9fXqnxJ5+CSVbRPahj3nGWwc8mA3SZ7ysVkfieQEnLhBCDCz6xaFrzBlr/+av
         uvIS7VzZC0s9atlAU86rP7i1Gi9IXL0AURQcvBJ8uhQgXDGZq6znoSLDaPYZ+0PkGxKP
         YffS9Wl2sg0r2IZVHSGtDmt0D0eqWcz08CILtbF9cxUtCpnT+XK4UeRd9lLhEDV9hCa0
         INgD/2rFLJDqb5NkQshs586KV00dtp8c7F3Ez+MQ04al7R5F1e3W6x5fzUUNXd9KGSiG
         NdhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=+hg+cFFEZuz8Fjhf+grM1W5LG3O4M4Ce4IBMFSJb4Es=;
        b=Ox0JkXnN8dynojh2DOtQADu+ZUc7JcIcMvVFdALs3LKn0ve+5+jYahdUv+PtSIPlZW
         kGC8JRBQ1a2wIykVemEC9aBXjZwxCH2LoR5dryi7K0Pd/UiaKi4ktMHjcbHAoRT55DGE
         PJSGJhq0yfb6eY0XjKtAlcZIoZkU2SLUGu0oyiEu/m6F3QOnn+ARMiQAZk+XDDtOKRJI
         J6k1qXKJGPeG04bhrjUXNi/jKIY4La+TO1kkMiXKAeurswgnkiOinKvpNUB0ZB42SFEU
         /ehr0YtvFfwz+J9RldlNsb7W51YU5pyGIhtlkAh83hf5CSr64Hy8onKcTLuAcTHgEpeN
         v04Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671705; x=1797276505; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=m5vdB/BS2S/K0FWEK+PxIOfllhFDHrgJ+uPQ/kzOUB499QZXzFfm2dlHfRTOto9JP0
         f4KWTZn5eo+4saogjBkBDrBB+39pQ/KX4wfUUp0d537yXQVgCQDtyiJ02BLUR9dhYGTI
         Yn8CNZ7Ye7oTTRxS6Ppz6cfSRWJgqZ9PIq8oTGtL/qtfqFLAapIeVeH0qJ+6Pw/j6PC6
         jYbxHOrKgMfXY6NJsqS9zLi/jzVzMvFnypvlt2W+4fxIYVSIAYWghS39ZjJpUrP0Pzii
         sSAfHw9NsYOIFvuBjJ6KQm6ACjeXdLed2QYqbOEEy1JNYi+Lqusb/hp/BVkdgK8tPtZD
         pJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671705; x=1797276505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=FlF4fhs08RAA6/tv5V9/+qyt425knROxQVAC2ZQYeqq6EO/1gd0UqRQgfb6ST/+Hvg
         Y+cVyw03TihST+C6AgnihVK1XSyrA9U/MSwKFzlwQeF+z2kENs+u3oxUw6fFwJEQ7zHc
         ZVfBRGp9oIOIJuozZAT4f3z9z9zDv/I63BFd32/rk5wmtKCOjGd6lGDY07/syZNIBviz
         0FLqAqjtTngglkeZc9zrZCbpDZm3K+cIXh70j/TbbRoL9HU+dLWbSZnlZyjXpxKjsMq0
         14+ucB3ZngJn5h9GPSXK+yci2dzzVLUUguHyn0Wceo6gj4afC9tkqhWc6WPGkqwDG4D2
         JkvQ==
X-Forwarded-Encrypted: i=1; AL+hErFhB2wt0TucEq3Ju7lE/YSszhzaR2UrJD0uyyTT347YlPZK+e+AIWLoRXeO9KMQBdHgnfqa+sQiGumFYhyWpg==@vger.kernel.org
X-Gm-Message-State: APuU4Z91mi2+1wzuv6d+pUCSHRmm+2dsuEmPT4VlrsQ6KJcI2oGLMYZ2
	Yelk/zTkAZJIyMGMYqAMAOPvG/LX7aOqAAwkP1T/HXONsKLS+RnkQ1TyPEFo9RfWoHyT5CND+Os
	T95vyg60dYZFaLyDLpUAXNfwvTY3Uda7DpV5msnN3
X-Gm-Gg: AZFdTZfw7FFbr+wF9vxKRzAYuIzwtkIRF0AXRpKBBlQTv7kjOYykoSILLoihM6k5pqG
	0ckNB/NcmAYEiY1NxYa112O0xdH3biPKLRFhgwFdKafSj4XvHR8RIIxGgFr3n0Qw4zUon9LYo/g
	BF4y8GFUwFG/XlEaxP0GHt9bPII9AQCIwcBwvOXtM6U8Nxv9oQemGxGXG0SPZezPCqvrlbCHCmg
	lx7lX1Ltug4Z1G7SMU1YPoTcrR9lVWMGDnEzvV7fyWG6fLJO5msbZ44g43qZR2vEbD7JmWwCS6b
	PZZhPjTjNXCivoFuRlotDnT8QLAbl5173ri6/yEmWtpdKagQYf0eoIF7D515rT6JmfHNDafRtd4
	sWQcocufDjXl2Sekl/D8Srf60vHxtVAIQTMZdewYOM4+tXOT1XNXm8LuCTXlG44WpTcw=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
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

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian
