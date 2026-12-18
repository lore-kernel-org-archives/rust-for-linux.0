Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593795;
	b=zodxBGLux+Z9fnSaFfZj+70hGO/ZmJ0+nfMuBLMGd3NahVQkWqzWsw4ypcmkG//XhRGH
	 d7irxg/g4uLnxmR42WSSv1xwwlhiT3aN6lCu5vu+OyVXMUfx6bHbtHruSfG/z3ZfTTGZl
	 ZTeWws1nnX4UTMDMcLxM2VwyjdFLMWJaFH0jgqTOxS9q+1DVvQ4tzzsCrZd3rJNSzGD6z
	 jCXhCjdqR5SwVDp317sGIFwBHA9wN0qA5bBGMDSldOW8NWVPdvkda2RLy2BLhIw8GgI9W
	 LKzAHAl7KTk6aKN09ETqsedSS8s7cCAryAG0mpN76W104vjDP4KWNuRiom+7xf1xKSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v1ASwFcAuA6mjp8JzPcxO+L62098ZqH2NpBCEei8flY=;
	b=5h7v+vdL+EukIRPxLf0LX+Tw2QHYPVHlm81pOfW44/qvH4VGCc3SOHCVIIxLiUx9K/CK
	 iutp5jxZy4hGn2WT+jQMyorUL2WiQ51HRqAzlRN7flNTgquPlMclLgwjypqE/9uN7APFB
	 nKcj5UwnBRdapN0fGFlLLdFEjtJ1HU3dWR2kCw+9LLNF2G4I9XRu9SqRfvEO1JAk/s0zT
	 o5pAhx8hXCLhkHWjXG2ch2YeiKKjSrZ+E+tKXvdEqHpzzsTPX1kH8Zht+X2hRfDHfipdG
	 UbiW3YHH+1Uc6bGf6xOqPqHnwn89SUrQe+zLp79bx+5dKoafEHZ8sC90LBHt5R1Y6Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrb5vgYH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CF5606A32E
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 11:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CF5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrb5vgYH
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be4716d76fso187020e87.2
        for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 03:36:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593794; cv=none;
        d=google.com; s=arc-20260327;
        b=CazINUEoSZ7rXC1EdEpwDDVrbchvYAfWvg7AHAdAkdl1qzWp4WOk0Z9lwAkJPlSfkP
         Mn2B8+BzXDnuj1cPThqO4FsxjUhPZz1zF4WAUunZBJETVmTulVyUp9PLUzcyyrsdSEhJ
         hQUceuLGJxBfmvHF67IYJyPUThh9j4Mmq+ytgGX7sZsomUW5iSYpqLcpbkzLcy9o1pYO
         oJMXj1yF1+AauHjBJbvMYoQwxZGk5I4/QpQa6ZG0MB7PUJQ8ar5o8zHkSTUD2ffF/JZM
         7R7mFzPsaA/3LDzrQrgI+L3hDArkQtJj09uYCeCPfe38Pj/k6gVPlwTYtRuuL0enmgo4
         GfOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v1ASwFcAuA6mjp8JzPcxO+L62098ZqH2NpBCEei8flY=;
        fh=4I/Rw/op7PJs4B2I7isIzk0kG+x29lVp/ib9OZQViJk=;
        b=bkg5UHQTWpxPaWErCSl7Rl2NPWdS0C6sh9SUZSQWCTk0pdFc1Ngc9kk6F6JmxfiBg+
         JQ7T0s4gww8nkpI5l64sDvOMBm9TxORNEN0BOzzSchgsWkgLlrztDueXRA61RoySuTiH
         NnX0biFWgSjrPBUXkbPsABh5xFyyID4qlEH3pdb12FNNAdBA9LLXWMJ6dP3mbmKRL83c
         hAUx2iZ/LE3v9QNdaHt37293EEbj9aFYtsAZ9oIRbcNjTHkplJE/ROnYcz+KLKJWhKb9
         U1T7hw4BZBuUiaxka9/CGM3NB6wT9NScEnzNa99r0RDVLFQjVMO7xOxseF6v572jLnMb
         WJVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593794; x=1798198594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v1ASwFcAuA6mjp8JzPcxO+L62098ZqH2NpBCEei8flY=;
        b=hrb5vgYHK94qolb09POT8TtvFr12bwb6+Zx7EC1waq0m7R7mDJmcg2DEo7EAbOfy+W
         F6qL+7w9XawTxRShPzOhiWVFQWZS8O3xnvF3gqokPRbyimhngxUEBIrpnXyNmuWSLEiD
         qd7I0UB0AWkMcN2WBADghj3VqOZFhmGLTD+QpUA9IfJ+FhVVHiXuRqWm1tUtUHX58ElY
         y5RxM5638sY2QzfnmLmORCgk3OL4GdZ4saatzjgVlK2PcTUtlnFrrCCY09+mLGIzzPha
         GZ6B4bF2UA1qdXbOBSn+cfHX+LO2q1qlzBEI1MXRDH0sZnY0IkkA8lbxK+sSngL6qw3C
         8spg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593794; x=1798198594;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1ASwFcAuA6mjp8JzPcxO+L62098ZqH2NpBCEei8flY=;
        b=wvilhRjacsHmQMFGA9onZ3LY3vXVC8XAg+VWl3qlzpOcbGSH1ENv6QeN4ZB6m6wfHz
         0QkvKSj5OkP0NISrje/lMXE3B8602P0jNx2Qq4nNExm21ycy9TUU+nfZ7iFZ6HtACBfu
         MMYJ3RReqz/hkVui2JMEV8H2O2e9/sTHYxUMP5tyo3AdHF7wVXNBX8gIm5/5K4qufLtd
         pPdRgXdArFubBKhKDll9MJJV1zdqzxte12UgO7XNWo6mJhhwV/EMriGm/1jDqmYUXIGr
         QQb937W7+Xkt43I4clHmuWJiluZ8bHVBPiKR/kANsoA5mGy6MFwL5DpiKQZKn3kDKRXJ
         FuiQ==
X-Forwarded-Encrypted: i=1; AL+hErE+XKHkikxg8DnPnRDTYKYKtvrBqqSwhkefd7GNqYSWwWQ97SrIFIC7dO4/mJqYelA++ldpLNqyx1FMMMf9Gw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpuwSAKeRRgpJxN+CDQfbf/J2M9MQ/7H3JclIq125oMHzuqi01
	kZdywoK83B5OnBpv30q5gyBYkPN+FhuFp3qyQZB62K0U74QXSOzS859niCShO235M63oRQcR6FE
	Tn9Dh+I0RXrfyq4lrhNshRE08+U6xaiY=
X-Gm-Gg: AZFdTZcI0njeths4+HnGbLNDj4ZRsytOIcCDkjGuUCUEE914IiGhRGW0oBgsN4hGixA
	YhbCzSpI3ux9YSN/q30oI0BZWJ80lZfLGSs0o3mlXJG1MQAsEcDRPAm4SJd1Y3MgrqDTL4eK5Cn
	BdCRctGDyBnIX6bhF+G/64WTT9QkvPfexH+dJG/7N4R22lWazJZPBc2vAck8vIpiOFdNyxtKy4K
	E6qhHilhhmDmiIFywNCFxVGjmj0Xgd1kuZqzfUZn7ie62JQ48qtwu4K8/OI+0LyoUADUw8i1Gh5
	npFEgkYIqeTaWto2j9CxRPY454otI27q8Tb08u0R6bH3Z4+6LzilH929QopX80LSERHQsd8QcaV
	3Ymu2RgN/4vyGNTBAn3qHy6Yqjzt7cRMOxLrVgW+yjdlV6jprNs6JelvRr20w5Zp3YXhC9tKqn+
	AHIKSob8YbJcCDLdYm+18LUTYljvV0M9nGWkrVkKgkzajA64T6oTyQgB/Z9rFAMh3B5LsIwCq6Z
	DTBKmu/l5cavd6TmPJ/g6ao4IYGwFOFc9WSQ7CBkoac47f5lkGOFkUEvbWngWG8gNDtNQMtcron
	fQtYmvAdUxiIAEz7QCM=
X-Received: by 2002:a05:6512:10c8:b0:5c5:4aa0:da1 with SMTP id
 2adb3069b0e04-5c55aea6a22mr1795737e87.6.1797593793416; Fri, 18 Dec 2026
 03:36:33 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218112604.73974-1-kylesonfon@gmail.com>
In-Reply-To: <20261218112604.73974-1-kylesonfon@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 18 Dec 2026 12:36:21 +0100
X-Gm-Features: Aa3M54rU6Nw_EDHUGBqjrwmSyTPSgSMNsaFTQuFchoSM1SwQ7Y8s4yu4pMwmezE
Message-ID: <CANiq72mz2zqc+EtrXd47J8b2LdJCEaBhs6f8OVPGCxmHrisC3w@mail.gmail.com>
Subject: Re: [PATCH] rust: sync: refcount: add documentation examples
To: Kyle Stanfield <kylesonfon@gmail.com>
Cc: Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Boqun Feng <boqun@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org, 
	Mark Rutland <mark.rutland@arm.com>, Gary Guo <gary@garyguo.net>, Lyude Paul <lyude@redhat.com>, 
	Daniel Almeida <daniel.almeida@collabora.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:26=E2=80=AFPM Kyle Stanfield <kylesonfon@gmail.c=
om> wrote:
>
> Refcount had no examples; add doctests covering all 6 public
> methods: new, inc, dec, dec_and_test, as_atomic, and set.
>
> Verified all 3 doctests pass with CONFIG_RUST_KERNEL_DOCTESTS=3Dy,
> CLIPPY=3D1, and rustdoc.
>
> Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>

For future patches, please put this under the `---` line. It is
expected that patches are tested before being submitted. Please see,
for instance:

  https://rust-for-linux.com/contributing#submit-checklist-addendum

Sometimes there is important testing or data to mention in the commit,
of course, i.e. there are exceptions.

Thanks!

Cheers,
Miguel
