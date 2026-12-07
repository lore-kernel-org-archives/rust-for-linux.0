Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671275;
	b=hZWc6A0QRmmSCbKW2zo7kI7uFnMzDgHZ9OM3qMsST2OsmNRYjflO0sceeO0nlI5HM5mN
	 sbRxfuctImJLAIoADfLzQMoPtzI/BxbC1vd0RYZfGZLQ5Jcb7pxEz0TCTnkHY9q4UfF5I
	 K7N+FbyAw5LckaYmjv3etRFGOy/6BCgBBsCDBw722rzBuq+cTthGn0l9DHrneWlzoigKc
	 r+3bDnbA17XHSvliPNNe4tkfRj8TMrXFmD/YXt9o8z+DAqWBxUUeDgcE83cNAQl49u+bF
	 iJlhpUIbFMntktsSpBolo6ZzS4guf4nZ4zjy4i8FRWiu2bfJyYE/ct/L4hdgCTHjuag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
	b=3iI3/NkHQ6Zj77DjjPYfWlH4szwDeK7dIk6jZvb2Vqf/+aELRpc/vD/LSEUlcrZTPqrm
	 JRcHxBjpgFOqYcLUF1Ez/kAhkqv4iPRAUVQVOuScZP3fn8LvDn373AWNdkv4cv7aAjitf
	 8o2NjDKMygNHkfuByDq3p7Ci0bHPSprb5B7lnfDQ062jsbFhpaP1IyOdyAuU0/L071mB/
	 OLaCvKZ69xbFCoa8/c9uYzF1dXatPYN2lSkGNx+/4oMzjoNMzSKv9YIqoPQ4kPNLKvYHs
	 LkjvfZ42tI40tuysIe38X6LGg6tfG+ytExss+C4BqOSj9qob0eEOI9Mk15aKf8wT4fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716B8606A32D
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55df91cf1e0so34761cf.0
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671274; cv=none;
        d=google.com; s=arc-20260327;
        b=cUQN8osSBea+8w8fP67qxTlk/fKEG8jkF2bsznEXhUm9xdeGdowE56/AwKgWn3Ire4
         EBlbn+UB77LOIDdGgUZ5Yds+qXFC7zTyCGwmHgWaM/CoR6Miu3/ausVDoBCNn0pg7Dd/
         8z6QFieuP+UAIh9vLo30PD7bUCD+A/WAQAdRojKcqtdUxIl7d0epTrnOfQf0IkQsQOE2
         xuMj124rN9g882rN2MUvOPqdgX0/ihJcXmBYya5nw4B+VZGMRXlXi05qU8h/4eLSeDrn
         zBiJVkV9+IRmCpagXnsycHt0vC5c58IFO1Iv4chWVENn+D6gJgxvoBPF2Y3tqY1gWMO1
         /5wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=k91BZspXpnDt170M9bWopuZsMcniqLSigMfSMbb2wqQ=;
        b=h/k0UPnrx6uNvu7gswdzGhV5CLUjS9pyTXT3dQE6ffQMvF+Y7297cn+lK5x39nYeZR
         nvMPrXqfRMMyeZ9usTPoiMkUYkoFkZQu/2oc73oxBTUOpI8k5xgJeyZ6dDbCMX+hrDKD
         GpWUm+S9ExhUWBkmf1tqO0OxPHZbmhI+ZcnHZ7kJYdrmsbZ5lHKLVx6XiJkfGqsO28ZG
         oVcl8nhHLvKe7m+6rwJ3FA2neDE9anrO5JPe0uz/Fm3QfzEaQqxZK3QuCLoBARq/D8tH
         Miswa8NMJi/Ni9DAg22P54tb5tInhUXkyMr5uPPVDShhQaO6GuowPi87G2hgANMcn8ae
         wi2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671274; x=1797276074; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=g7AO7KIdgg9r7wnhEDcZZ1UBct4LNP7hKH8l5ek0XM9/TbE5htbcrRLy/I5P+2yAlL
         pXQi6+zfux2m7y9WZz1SVejMUVZqvaF+anP4taqrjXI3d0oWjCh8p7zolH3/1Ji1axyx
         LrKE419tAKs+T8aQccg435cUwQoSTXwwJ4+Y+7nD2a8ScBMJyUTi9wM7x4TH7gwfJDEm
         0wQVPRpi4oZPfVLrZQo1N3G8wnjyixzsQjNuRr3uEc87AsihBu8LTfi1rDO2NDJ3vQX8
         HGk7cYb7CiMYIpDPjrwl+r+Y+tmjLjZ/I3/d/ThnfT0F1hLTN3thtJO2nCWbRgjcO2li
         Hfgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=UBATxbn/BMzQN/WGr1GuZ4t0pH4M+f+Vvxhe+YZk2pZpjlYz3t05COowgMczS5Muf8
         Q5kMQ0oEkxvcE9VbR8mGPDPVFGxK6dRmSEPTxiQ3FmTNPx/NsL25dKKtk0/ZIKN010o+
         KZ+gaR1QfcKRC3u3gvmeOauMuPaWtIjGkuc9rQWPzgYD6DJxCKqnhZojXTB5bERZ5dos
         SSmWujoHdor4wCK8XejvGXAPpdIDcoDdc5vHZzUk05Ck7QWIUVSrr+rkVpPVq0jT6t3B
         Z+r+u/RpfBRozosdtrXcL+gjh+4RbrOzTsNnRiBLSkkN2vMlORFVwT2l0yopCCi/q0BU
         mlHA==
X-Forwarded-Encrypted: i=1; AL+hErEIxWMqRhOKVrvdyRPNeRfvBSHgCjhZntAF7wqWc2ChuUkDrOcPZh2Eqa3eFGNgArUBI3tOjM0JSTjT+2WjEg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/1ziEkbW79IqHWVwoK7sMAONbF5pBsaEqfCFJz0qACgCNTJ5Ec
	U3w5fOhmpmA6QTF1G6RSIvVGs7gT1rnju6XwzcwFKo7Un7F6q3nuZcZbwysBhmNnlyTJgyoZ1bu
	svAtSWViuLeJzrpKNWjs1bXhe0zoXclVGEC6cvueD
X-Gm-Gg: AZFdTZfOe1hLaUg0JZuzyYHSwNOSWKz6YT+U1Zu2wBHfPHWDSJl5qInuZUdbd9W1YmA
	G1r1gqFJ6lIQGsT7GtBNl83prgJ2hqPJMXmMkUBDyw9pCTa6virbSJ3Qa723Vk3tmlhtG4xWM99
	7N0hH5bFEm0jcQ2C5pVt6o/9/iKf5lvywI96RMoEi2Lz4m6jr+yR5shLRIQ937LjlseSs/AYfFy
	vID1wW0x4zxYFxmtymANpxe2tZF59cHdM2kXmbUs9WZnXA6T+jSnWUqdAE8ApF78hoIW44b+PT4
	CDGWmUAvgC5TxFCwaiCygOe4WerhPG1tYsRswXU9zzzmNaENPBPSysOy3M02bddHdOy0FQb71ds
	sZYc5KN9CvlEWUnpLZ560ZepnJxjE5UlnLReBNsHQr/Hfq6lE6ctUmot+vweiJUMWJms=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian
