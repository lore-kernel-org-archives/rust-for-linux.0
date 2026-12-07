Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671871;
	b=C5zPZsNx549eQylgWNWMfaIs5jS9qIaa4bF73YUBap29N8z9vpgph8zhPzF/q5D/WcGh
	 3S//+V7gErj1+fvCSoCNxxuu/nOhMKcARnjpK77AYrmWJC4TiQfafkaaQ9Wr9yWPlwSAP
	 8zWCEECrQu7LKf88Z/0tkDnU6PLrk92AkLuLgd7TRaTrOp5SgL2cLD617MsVLLCe835qh
	 X5HXvbvfQtFU5xDGHXkPZphJNnp3s1rZnTvOqi3AMtoOxVgRc4HDuUqolPNFaUrzL30GF
	 ZfaKXbjdG3+XDnFugi23vfEUfgKazLgBCygp3c55zxCTxqYgJNAfgkfww4z2qyowTMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
	b=NfrWFp4LR4geOK9jOLitfsX0mUMpSZ+5kBNz0Rg9xcGUiIg4/BJzVhWizieenkDOi134
	 MaG7Nia2+orZwARhjNlGkoHQ36nwo3qDC0TZT2CBm7SbtY4h3ijvqqS7BMvvClxoN13Y1
	 thQcfJ9XJQ6JGl9T7oFKWXWRXY+EMck3mzvp8+1R3FOnTk91EpnYvTSZ8+p8xxwULVBV+
	 /fOtn2JDr42sxDt7WTDbk9LEg66S/VzriRes8+AwY/0LYUZtNd/ubvBZNpjtgOO5A0j+g
	 lUC99T+OJv5bIjFrJFwgy0Ru8QI0X11htNCmlystfECWO+Fo/cH0m67MKC5TskekCrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC65E606A333
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 19:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC65E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55be673e029so42191cf.1
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=r27LDyddc76IuvDSfY3RyG05Cspu5TAPz4Ag7f2o58cmcA+wXICfhJhfrXfqILVS+6
         +NaLSNn3OCjBs1DwRw0IYE2pXat4B40XSbrmljtQgRcab5pd2ksJpGjq821RFpj/bC4d
         hS5T97rt4nM1FrlHmg48EDQMWmUipwNN2/wR2X4fBy8NQXneVbXT8eUKlDRqSrWtrcMe
         542b/Caj0tmkGyqfnAIEqzyHju1GVI8yqOozS3iLDOI0HaeQoc2bsKes0vlWhw2bGMRf
         4q/8Tky9RAIVJcwW4H7sUb4PtCUjRTZpPQ8+QYll7iT4SKrqcY/EvV6+eDEHbCGCAQxb
         VXeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=GWGOEwVyyqZH1XeTWsbCOiLimmgpENj4XYFDtvftYBw=;
        b=mTsUMhWLx6lZpYjiohrX9HicG3QQsx31goGvdiXUSjdj8KS0pEUAcuvkaFHYTwtais
         J+nFXnN5dMP8vHM8RpSlKVmePUk00bSCjnY6Wo0sDmqPkpVY6yg2WKx+8+vibtcIqyKi
         wLx1ejSVrQrbxVRYj23wDtQLvOWlCtfKTvOR3PuaE9IVKqr9U0nfKnu+QN/FuV7NfUlj
         MmV9USULInKvINobDkjXwDCbDIQOwmkRjNfkjTDqU7hrjv2F7wPrUIDL6AqyNSP7GvfG
         erQkcTbZwkkOiHSeJQEiK5rDQIXUPDt3RpmfLr5k5ktQl4JQeyLKNxjozi4LsCanWAHO
         SVdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=ONomxHEWgBbbP96n5WIbrwDVEY2pRmkoiupVrqvyALuQKL+AHTsuu/7HVJZK6Zvf1D
         ZBCCl2Mns/2ES9MYm0rCyXet+SeaIYLdq+Zdn/jlTK0bL2NYig2G5Lvobyj/9hG7uQcC
         XXL3/GrLYOF/45EJXzLYHOnugxKzNb7bPSENtBkTEHQt86xamBptRSB6ACRQ3Y2lDrDj
         HKRgVdAH9zYE8xWzjMf/FesJoJW4eiaLAzqm5gwHhKbxM56y3j5ZK5W9kAwxouBh8se2
         x4Z+DbmeKe4uTqkYLaJMO6BxiidtSw3MeVlrKWuW+JnoWG8nFfXU4TQom+ZHa+x9pzd6
         09yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=Z238fQBZBJwe/hwuMYHrMcbwgho5UfEfAOA1tMIJX6FEOb+1z+CsZ9LBTqBWzPfHMl
         JWFWdCF9z9mXIMPt64l1UiidadPrN6Cxop1MJmTmfiBUzK/LmdB06k5XRoVp9qJvdic7
         Y+k5jCGOH8gXjgt1On8mtSnGoh6bz9lQB//pj1ucRWoEAYECg6dnxBlvBqCXuS0d6JQM
         owwTnWG8Tleq24sVirgJ2fVJYjG68drYD11USaUPHZITNvATRMMk9IJ+dWn3Q++rgx94
         pUGFHojt7SY3OCmBqEmR5/WZl/8gfuZP2t/daXPDC7VpFG5EtGBD5WV/OnPsTQ0/NoX+
         Wx4g==
X-Forwarded-Encrypted: i=1; AL+hErHOsBFQtDLCJqwefbhwJGVqBJAhHpvhp4lqfr0YgrpG/sO1K1Sl8gNjORXBnkBf34QrynJ+S1qb77vGPWLkKQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+8LZFgAr4QZoFuwSLpgS0MxfoiurC6xTGWaTTgR2xuyff14Ej1
	4ahXO+dEqEtT4NtSqpflpwXtCdkpCY839gFSATYV/iT6PV2U3uYTKRkseI8C41M4CWRuIpp7EUS
	2wPbENPA729E4dSGkBPhYkEYZE/KaYv/qo9CoFw4j
X-Gm-Gg: AZFdTZcLKBzCe3XJxveFo4LPZ80aGWmoAuxzezdIXroy0f3EPScU6mknz/S8AQKhCGg
	miU9N2K/VGhH5ZRSLnjKikKQRCRinoWk8wmcVYKQKqT/XjzINg3lvXiOhJUjHK7dt9psaoS7yjo
	1vjdbwRA2sCnSzmrV4AsiWdD4/zSLVpVrrnvXe1Nb+IroswsZAAocFmvU2dai7il+xNR67H2rIp
	mvUprRegJvPCotSJ1T5OkdPu1IfPFEak6/uSH+wc5oDpUXtLEbbcxEyEUqOTn769YkJW4iblePD
	9LdVar5HKXaJ8WcYb6LLyG/XKpvzVpsfFRdNSDoYQLrbegFQHf2kk1m9vFeGbRwik6fLLfaSX9C
	zmOzbxQ4Jf1Y2DrY6VR3VcgoWXKJZweiKhvNsC1Jb8oTj40i4bAalimU9OwdPCauaT1Y=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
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

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian
