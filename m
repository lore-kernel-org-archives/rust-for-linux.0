Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957177;
	b=VC7fejegd/dWOLFbdf9iH9PwxnHgDkvuusORUYnBsa4AJyB9mHyK6X5A82WiG2UWev0I
	 OaVBmdYHiSoXlT0VIpbH5dv7ld3LhMmKAOpCBMkRR4dSdKAYpgR9pjMqXlfrPBQE83vZg
	 SXNFBJ0ldmRdEI7yqOgBNYbIF+EwnYwgFhE8LTOzUWGRq3w1Vsq0sPrHpOxL8RZI3GEnM
	 vQYpOLVJplrsAOGlx1Krb6r3/UfEKVWe/qQqdo8Odzzy4QNaDmgDM8lDtbky+VNXMj2dW
	 OjnvPtHIQEuV+RdVYflK84eL499GQkCAExB1CCoGkTEUhsNUi9Gde2EI8iLqqNVTT/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BXxM+RBlQ8sQc7d0wgm1Xx2z8+uCrbnyoKZa/REYCcg=;
	b=SCo+zHKI2Mtdae/ryGOKBXlPzzyVk+HJJ50W8STX6GenWPTJLRxTpfiqJkexeTef4Qnz
	 MUyC/UwrP85FBBczsVt+VtkpuPZW+hVln77IVCuiN3e8FYzmBLaahhpIagYVg+Lr68CEo
	 mIgEZegfVlqb6eFjnVc4DVZXDyJUAhmdiJJePGU5OVXQAcdqySMtL5jucdHaPzSq2W3z9
	 e4qMfGpaYYvgIjlUSXyFSGUS5JOxY1rdODlqVf3TBf1/o365Ub3J888BgwfVdadY3Eu2E
	 jXQxsiJSDS89tkDNP+YyKlkIr0SyKUtxRkcq9s5cn2UDAjvDC6+12yOTJQl5FDf1ncg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N2jYXK53;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F24606A31C
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 12:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F24606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N2jYXK53
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48df02b91f9so5752180f8f.1
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 04:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795957176; x=1796561976; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BXxM+RBlQ8sQc7d0wgm1Xx2z8+uCrbnyoKZa/REYCcg=;
        b=N2jYXK53tkt5RooX1Mp0Z8GZBx+Z1AXVRsRVCxP63Cyy916C+s12iQPiaLxtbyM3aE
         i7Q+jwJ8t1B+GPwBmabVgxT+UFqu4ujrPCRBMEpdpWx25wno+PINYLBfGQxcteRxWrdL
         s6M0w2ql3/Kj7e+EPuSprxHxIB7lpf9jPeQzwyCx3nSL/XjaFpVz+YBHvKJ5eYfU9dfA
         Y8vLmDnarERP1fTvuqbb2mejx6vJhKv07Bm039rC42lDkroteg0SgphTPq39RCYTAU3K
         fAYryPE3+MNmTTwVZ+MpGeECRVJnbkj5D2XKVMjLZlteavLAYUwJ38iKeN0EQFhOARuI
         lBHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957176; x=1796561976;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BXxM+RBlQ8sQc7d0wgm1Xx2z8+uCrbnyoKZa/REYCcg=;
        b=vsjT+sE4KyXBPEcQneZuqgqkaIvvLkaW1Vcd4a34t7aH3RcH5i/X/x1bPwJXI0lEUJ
         vTvrTI8RcqQJnJajkJMyPqjqph/5Mseq5H9zbOTHZljlwhA9poZTiOr48NtoS4QNqKlY
         +FwD12igcOh9YxyX+8aT2+wm12RZBselncVU1RtGYIMFOnjyVJpBVx4pM1T2tWAtneMn
         GH2L88DX1Bie1pT2i6bMBjqGpWQ3Ui6SmlfL3F1oFPDatUrwRaHZfdeKTe52GTIwa/R4
         LRDF7vj7RXOwVoLDBf6fY68sbXBrNDbN/kkaXdK4UJ8/D/XWY/kXmZqVtbuGXh9eOGpd
         jwWA==
X-Forwarded-Encrypted: i=1; AL+hErGBOM2Kuj8prIy2JWSnOYX2enNDKGWX0ILHuNstoz3XrDT0J2btEGUPi5i6x6N3sOHYiKiusbS87tEuYE5pfA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9SrtgEhzoRGsrt3kPEHRL7lnn1oPMF6NzQWeqRo/LX5krGXlsm
	sEvPSvEx6oanSmqvrd+5WWZiOzWtYD6tcBn8/GJYJzhSfgenEjPCLPiZ257OWc25GPrMFY94nuq
	/ikBWWe1F7Lxwd9XfMA==
X-Received: from wrrm1.prod.google.com ([2002:adf:fa01:0:b0:48e:579c:53b5])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5f92:0:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4aa590a4fd2mr68393202f8f.24.1795957175671;
 Sun, 29 Nov 2026 04:59:35 -0800 (PST)
Date: Sun, 29 Nov 2026 12:59:34 +0000
In-Reply-To: <20261128154212.145103-1-adhyanshverma2010@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261128154212.145103-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129125934.1456994-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust_binder: return EINVAL on freeze for nonexistent PID
From: Alice Ryhl <aliceryhl@google.com>
To: Adhyansh Verma <adhyanshverma2010@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Carlos Llamas <cmllamas@google.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Nov 28, 2026 at 09:12:12PM +0530, Adhyansh Verma wrote:
> In C Binder (binder_ioctl_freeze), when no active binder process
> matches the requested PID (target_procs_count == 0), the driver
> returns -EINVAL. Rust Binder's get_frozen_status() similarly returns
> Err(EINVAL) when no matching process is found.
>
> However, ioctl_freeze() iterates over all contexts searching for
> processes matching info.pid and pushes them into procs. If the target
> PID does not exist or has already terminated, procs remains empty, the
> loop executes zero times, and ioctl_freeze() returns Ok(()) (0 for
> success). This silently succeeds and misleads userspace into believing
> the nonexistent process has been frozen.
>
> Return Err(EINVAL) when procs.is_empty() to match C Binder and
> get_frozen_status() behavior.
>
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Thanks!

Alice
