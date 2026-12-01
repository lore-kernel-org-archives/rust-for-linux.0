Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115189;
	b=Q2NonUA5saSRyYEUb7LE8ag5/8iayGyBNsKJ0n1vZ/XPX7/t00a9yBTUY2VEB8fXhofR
	 whXgOm10fouwKwsRsfWcpDp51D20xEFusdIMyPA7J0b67kvKHtBXfShia7y2cs8ivhUIr
	 bgCfsbzXWjt3H62oCKrojHI7qA31ALWFBSblZw83CCW4/J9c/9/WMmWG+aCu9icXHpfKi
	 hiy1w/vxlRwett0KzAzusfR7UPcJQbzxWONrzsRKkGvjAUnHfatItSrLHCqSF1ZOZHWrK
	 nnl5Lxb2T4MEo8eTBCIIcGJzf74Htk3NFVKOg37wKd076uEpdvBlUvUaCsYxQsuiadg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rVlShDd3E+RorXnSfSPcUlil0QoauYV9nBo2eipi6GA=;
	b=D9Vhm9NeYqSCbxfJ0EPz8pw5yx2OCj4LxOBSOVr6qtrHDoGXn3nfzlCjxx3zecLA78JV
	 V4r4n1Iy84MM0bu5XjXvNOmNLGhKBtlgyKpES6sb46dUpZNgq2245MsKZ5M8rDvwCdwz4
	 kWbKMswAxiHzOvG06Ir2johHLJmDdh8vp6IVtWRs26HPse01L/pQ3gsX/Q6oiEoIQPdDw
	 9SG5/flssNQ+qAFxYBnp5Po+w3kZRovMyI41k8uTvPL42cIQzasIs6GoQegmdwc09AJbd
	 geJwVURjj8L/OWDXB5iOZSHRKWbZcOsxD99dBwV7VqE9cLoztnz5oU3ZYGiOeEvpJYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgBKT0Ul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1CA606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 08:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgBKT0Ul
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94961bfe1a0so722585285a.3
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 00:53:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796115188; cv=none;
        d=google.com; s=arc-20260327;
        b=pcMB2ibOIdnPwrLQ5e+6FvZCd3kC6KnQs95yS2GFVwC2OI46G0takUH76W3Al0Kdfx
         n42ADd9Sq/zvL7rmXmZQG6KXjGwcFia6RxtMBNb1Y8E0E2S3QGapsxZV4lX6fb8ZS5on
         8hz6sNQiZ8WlwghkTQRIn8ovkKZurO5++RQ6albR5mhxYO9bJxi8Gy2sWxuC9S8fcevX
         2vyIgJvmeI2mYIALAZxTbgGrQzUTlSk1vEL2UuWM+j+VZH6/KcAxQiWXXm6s3krN8sPW
         LCGN8XqUChhdYk+SPEpvap8zQOuXJ8Z5Ihsa+WvAEp+O2W71IXg0nhXefVdAItemJmUU
         axYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rVlShDd3E+RorXnSfSPcUlil0QoauYV9nBo2eipi6GA=;
        fh=ppgvtBP1+nlPYVH2nEvEx+PvFEADm60NaRKZ/r7PXxQ=;
        b=sgVzy8W7kzOgRMZU5hhSTQlmPgMdsoHg2LtMI/DB6A5b8Y9eNKGM7Vkg3blcab9OK8
         1BnGGm6678tk/SNjbG5CSTjQzGkedH7zao+ZSmJ4QrFDqVKa8TQMY9r5KVl32uB2VSw1
         FpETQMymUC22PZV3PKxbew83bx3+LrY1ETEW4OPPto6A+p6LMfSc+nXLM5OqFjpG/PJw
         WOZUj9m5IFccS3YKOLF1lVAbQsje5OULAoF+LENvRKZ2EQw2RvaFDyh8/+Q/jzTngMIF
         5QYiCakv2rlkVed7x3Sdo9Q7LBf8E4tY1stKqtuf5uZxTda6Op1bDOj9EcLvy7lo19rJ
         qXbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115188; x=1796719988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rVlShDd3E+RorXnSfSPcUlil0QoauYV9nBo2eipi6GA=;
        b=ZgBKT0UlsVXx6O6HvWcu1aLFDqjGzwg18iG0NsTv8GZbOXtWlCK9CWIIcCwBwjdHgZ
         MfQfUveRMT+KrsebMLktcoV0Pe5GAXN1Qml7wPAuxlZgHW8+U9rPXFi6j7nayAXJGkP1
         aVBXiqC6g/StCIQiXnlkuwANhiteGMVEbl7dHdDgA0nIyHOAMqqL3AOd8ARco2DqBWUQ
         hVGp2KHav6GS3SZiNE8wFpzH+FZdd2ZEDz1+wd8xG47htwVimzB/yUeDL/z7BQjQJePH
         8z8Gnk/yI4LmxZlwUirsN67jsX3ymjpIKGP3wwsEr1/+/wEKkOoVfUeMPL4o0VGnN+mh
         DHuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115188; x=1796719988;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVlShDd3E+RorXnSfSPcUlil0QoauYV9nBo2eipi6GA=;
        b=FBJQ+uF+vKxBAEn6Vie3bqJ2iDTq46sIWPP6nzCbderuuCX7CG1REVhP+7zUnOI+Nm
         08TV2AzQywsGLQ8RrKEcXFg3whqptgUtcKzOhXSaD6SMFzmAGIeGYHJ674uzS+i+sQx6
         rLXr2mHS0Tamg+onywL2oW/UKviiji7auKQ5HDjHZjbE2MH2tchQ87HKdXWdKMXdQPKn
         g+9HmhcMmTqRAwrSLROVX+CFqc6rlCLDmKQr0WtjL26LTL/9uVpTfao8gnkzJIo2Yxzu
         ksAnSylFuA7uTIGSpUqE8I6sbo3QN9rQz5xy8Y6hpUYtqTufcAOr6WcI5hoV0nkrb3e1
         yuWA==
X-Forwarded-Encrypted: i=1; AL+hErFagRdJU9CWr34C/55iaA45FQDrNt5XbUM+W+xuFFamMXS6Ijyinvso6D2BXqxwYUdYIKroCf299FIGIeFl8g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ik4P4w59pEnT3uOoadZJauflWHIEwPPKkewe6n74gyQA+1Jon
	V4VHBTS549Y4y5B0fKpoT5V2a36/20PiKo6oacJ3VM/JzuTd+lZuE1V11fFiLan+BufbKUNWV4c
	RxqVq0FLHmoxAFEktnGFIe8yiEAolXEM=
X-Gm-Gg: AZFdTZdX7/vLKyGspgditFyhvEWUQ3lAD8PfPaEv1RShBgexIaK8bvYjRbVOQuf1xXi
	rGsM9nSoCxYuZ41KY0J8Zfr2TNft1LDQK2TUwL45oCl/LjW2dkIRDKelPMPsimvehYZThvEFUgR
	RGJUD2BzES6aMzG+jWMFwsxVeSK+c+Q+4pgATxzspWP6WBdVkPSnRhmy0+jykJjZP1+Mo/WDkrA
	dcueDWjhWgHrf+z8H+AytjJWQMHbWK72d8WPZTB2iIdV5LO0OwIcGUZEn+kXyESq0DW9X0wXhQi
	pmbB8iNviVQr9DDJGe+v1eidFE+5WmcvAkPoKG82Nqw8Op2uMZRtWP6gjsNQGZHruwAPQzDUU+s
	R182xSkGbbTeAzvk8Pfw2vh4bbro8CCJq+SA9lOv16u2XQMbPZtqPKHo1rg==
X-Received: by 2002:a05:620a:4453:b0:949:7502:695 with SMTP id
 af79cd13be357-949bab651bdmr6652475485a.68.1796115188166; Tue, 01 Dec 2026
 00:53:08 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126145257.192636-1-mbkchelofficialdev@gmail.com>
 <20261130141543.3699023-1-aliceryhl@google.com> <20261201.110643.1613182710699989646.tomo@flapping.org>
In-Reply-To: <20261201.110643.1613182710699989646.tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Tue, 1 Dec 2026 10:52:56 +0200
X-Gm-Features: Aa3M54rh0QdDsl5JSORz66FNLUpY35QyYvitQ3bNl-prWvB02VGvSuG4xXPWkDA
Message-ID: <CA+YDrKCmfxafJT1X+BZ9WpyscL+GQkTV-VX2AyJ9BGuV63aYRw@mail.gmail.com>
Subject: Re: [PATCH v3] rust: mm: warn once on invalid VMA range
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, liam@infradead.org, 
	fujita.tomonori@gmail.com, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	tmgross@umich.edu, dakr@kernel.org, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
	nico.antinori.7@gmail.com, linux-mm@kvack.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fujita, Alice,

Thanks for catching that Binder issue. Makes sense to fix it first so
user space can't trigger WARN_ON_ONCE().

I'll also update the docs to use VmaRef instead of Vma as Alice noted.

I already tested your warn_on_once!() series and sent a Tested-by.
Once both your series and the Binder fix land in linux-next, I'll
rebase and send v4.

Thanks,
Ivan

=D0=B2=D1=82, 1 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 04:06, FUJI=
TA Tomonori <tomo@flapping.org>:
>
> On Mon, 30 Nov 2026 14:15:43 +0000
> Alice Ryhl <aliceryhl@google.com> wrote:
>
> > On Thu, Nov 26, 2026 at 04:52:57PM +0200, Ivan Tverdokhleb wrote:
> >> Use `debug_assert!()` and `pr_warn_once!()` in
> >> `Vma::zap_vma_range()` to report invalid ranges.
> >>
> >> Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> >
> > (Minor nit: the struct is `VmaRef`, not `Vma`.)
> >
> >> --- a/rust/kernel/mm/virt.rs
> >> +++ b/rust/kernel/mm/virt.rs
> >> @@ -115,8 +115,10 @@ pub fn end(&self) -> usize {
> >>      #[inline]
> >>      pub fn zap_vma_range(&self, address: usize, size: usize) {
> >>          let (end, did_overflow) =3D address.overflowing_add(size);
> >> +        debug_assert!(!did_overflow && address >=3D self.start() && s=
elf.end() >=3D end);
> >>          if did_overflow || address < self.start() || self.end() < end=
 {
> >> -            // TODO: call WARN_ONCE once Rust version of it is added
> >> +            #[cfg(CONFIG_DEBUG_VM)]
> >> +            crate::pr_warn_once!("Attempt to zap invalid VMA range\n"=
);
> >>              return;
> >>          }
> >
> > I agree with Gary's reply on v1 [1] that we actually want `warn_on_once=
!()`
> > here rather than `debug_assert!()` + `pr_warn_once!()`.
> >
> > The TODO in `zap_vma_range()` specifically exists because we want a rea=
l
> > `WARN_ON_ONCE` here. Fujita mentioned on v1 that he already has a
> > `warn_on_once!()` patch that works across all architectures (including =
UML,
> > ARM, and LoongArch), so I'd prefer to wait for `warn_on_once!()` and us=
e
> > that directly instead of this change.
>
> I posted warn_on_once!():
>
> https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo@flapp=
ing.org/
>
> With the current Rust Binder, a bug in user space could trigger
> WARN_ON_ONCE() here. If a process unmaps the tail of its Binder
> mapping, the shrinker looks up the vma with inner.vma_addr and calls
> zap_vma_range() with an address outside the vma. I reproduced this on
> QEMU.
>
> Shouldn't this be fixed first, so that only a kernel bug can trigger
> the warning?
