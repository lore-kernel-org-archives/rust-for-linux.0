Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797804770;
	b=eFMoJDUneNVP5PRU5bthRj6Q92hgMzwewWUptS2kOTiKJYepl9A3lINqxWmz24Bulm1n
	 9WgS6vaazEuxGKkTy/kmuSA+ZjlvN2g4uzua4Xlep95QeQtKySdPTRJvhJe+nfrVUC0MP
	 K8gpGTarpDoLueJizTLWKQ9j5qFYMhvTezB2osqBV6BDSYxDlhtkgVt7ZioeGJ+Yy4CeR
	 2ZszrZsD27dmpDIsftVp4lhthyR8oJPQn2ipVanRfLvoqgRwG0SdNOitkkWrNKaCZatQC
	 QxcptPtjiXs58kAYstnR0qhJFowajHuUQ5IXCvxtn0yA3f0NtfSYjqWxENPPjiuqyUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=4GRpjy+z2K0TTIH2dpc2WLiuxSqTx1PSczUllQGDtyA=;
	b=gNPsDLtDGi17D9+ba8FHrrJwBygzGslbIU19kMRZn0qVdFd/yuzii17gpEvWwqcO0OCg
	 s7RS6SMzjgX/tjND6tThYBptGugBYhICCSHOZy61UYRoc3hAnsT2+p4/i8UZIwiB+cca6
	 PBmz0m6xTybYQKkZI7z8Jjp4Ec/eOQAzqsmoyK0EMyLyIPKUgQcFzXkcegimhvKZ+pE7S
	 0lTeySxFIfUkZc+pZYg65eqHWw1ZWNxy7CWM/poWUg47tKi3Dhc3msZwks8XniB57xO1T
	 GO0luGfkopxhb07OreY3u9wjkjZkyL/KNt8mEHRekIBhe3bHOTX5RWZoHwpxlMoD4GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbkpcoHa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3420606A31A
	for <rust-for-linux@vger.kernel.org>; Sun, 20 Dec 2026 22:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3420606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbkpcoHa
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso2158322e87.1
        for <rust-for-linux@vger.kernel.org>; Sun, 20 Dec 2026 14:12:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797804768; cv=none;
        d=google.com; s=arc-20260327;
        b=hPmhLvDbKuSKpoplYm84bXf4AnPd24n1XxnYwHVm99xfL4PT/whsx9ckqwwoXtaXuc
         32ErL3hwG4q6xaYt2zTsg9sKvu1IxEPKgKJ9Y8C6zB8gFQDkWRhVK9x1l6qRzwvIvd3G
         pHMy+A0bMj+c29pWX64raH7dcA51jYZnAgnsiETJfTA6MxRovfyi5lt5M0RT4QsMRL6o
         BPbEVBLI9Pb+U5J3XchSWijlhMjWdtgs7em5aBI6HYTBmduwXT3OKCS1LlXsLauVGcqH
         rBIn4EE0OXzU9N8OKcnMJA+o508lWF3SrGvqQRYv7T4b5KMhmlzWWwM45/fbs9bpDbco
         NUOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=4GRpjy+z2K0TTIH2dpc2WLiuxSqTx1PSczUllQGDtyA=;
        fh=vRcfjCZnRgGPCn7ozFAksCP7xixr74QBs+45W8O5PYw=;
        b=jUNAOiRvjBDFDRQ+AbsxYZfiZdBLeEFIs7/qOz66u2kxcc3eddJR6UoGy9MmHrSQNV
         BNmNs1oxBwD8fekWcokTI7fiZE7Hrjn1QGsvz5II/X0anUyTKbHlfVtV0GDFWRLdJzKx
         XZDxiSQDUWS/TfhVuwMZhYK8mapKC9zhpGQm+iOMfh0MPdbv6OnZGn75dVNd1g1XThfi
         NIj/YldSHl6RQ/UO4I0mJirfzR/ppkivABcISLJo9PNQ+6sTU4aQm7bmcyxr4G9sONSr
         mWICaQsUDnGktl/4B/RhquzJ0JYdppafv+6CW3u+/hAzDDLzVjRNPPJO9jIoUUcv+xFa
         PXoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804768; x=1798409568; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4GRpjy+z2K0TTIH2dpc2WLiuxSqTx1PSczUllQGDtyA=;
        b=vbkpcoHaLrkVD9VEsuq5AA1tl/RLfxtDCK94lESVDhG4isJ9AXwZKfR7rtWLGwJvPJ
         BzrJQVoomAJk2NK7k1jm+Uupol4okbFemUNXo97l0VdjMB/qY9lao68YIl7eGzEPFOhV
         hntC3yGIDnc+qgcQr0KI3GbVHsMtDSIGXj5K2nZiSbBGk1pqRSVW3vi86uN8ajmtJJJM
         uBFpS0qbmKjDZNXoPWdNmpo5YnooI6tx9uHQ1aU6364kqGlI9otze20plJV2QBfbx1au
         yUrrawbnN5oyasj+t5ESOfbvcWCU31pRM0b0Ng2AlzyfZ/ifQqEbYv75q+1JsYfNOhO6
         34KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804768; x=1798409568;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4GRpjy+z2K0TTIH2dpc2WLiuxSqTx1PSczUllQGDtyA=;
        b=OCY8r0n/SmMHgjsnH3EldfVWiz6SxFPBZqzS9ScRDISmYPfltf8B9ZaDK2s9vxUzSA
         TvgQ82VtHLrTX9Q/0vTeO3gH7wjFfpS1T91ciyJ3gy+toi1MjDeI01u2nWVt0Gy58KO3
         EMhjacOYQ/RQX2KmheMDruGdu2vdfdFI3ZJ1YDTpK+W+RpBbz7DaBW7kbzy4B6BF2Tg1
         n84iYE3+kus05h7+IIJyv2Z7zHG7KiBMAAliRJAZgfIf8P6Y74QUfgBtrHZbhYykq7OU
         3uyXEo7LNq9G8w0rAIL0+V1nbAxS/m1IvwMCm/4soEQTgmBWYQ6NY/1ZtEM79ZNCt0AO
         Km8A==
X-Gm-Message-State: AB4q+uFhHhyf8WKhzOotGAzM4WiCE8Ulrr3mAV02muXqGEgZeXUF8jeo
	W0s/0+1rZSyqWqeugcPVI75D70FOPZK/3uFDMDIs8fOnLD57j85R2kWg1Qm+ydu2auBeqQlY/I4
	RiMu96i7I/hz9p/HBnGBToNuvBF2JnpWWqonCvK0=
X-Gm-Gg: AZFdTZftsLxrg7rfGRFeS8hGGyeOkPzULgTHaImVHHIQeeV+6JnCs/n4KOVhbSVUPjI
	cJ3khxviYQecNQo3/REDlbvyGegL7u6RpuL8MqtqUhgnzluKZDUACCxADO5b1INknuVBHnXWV0G
	exa9jrz8QkD7zZwvTrh+9/obWCO/WDBtYyrYQwjR7GW78hz6vjHkLkRsg1yChR529gw2PsSddjJ
	eTpAjYQS7s3HklB+8YekIY9PDCuVMfCTd8wFdVqj0fDMB9B+4NzSn4FlT7J/0wdH6F0JL1Bw1uw
	fSkmZUYHQ2je2v7rBgSpDQ6jvddlkO+mtw2GFM17tn0dXOAPDFlekCTmM09GUa0DRp2V5PsFqAA
	JoJ9NifZMvkFFAvDjLORkbKDBdhEml8wkoH3M1pvvwxRP9fD6ztE2phT/IZPYrU9YYEG0ZKjP63
	iv7Iei53UYekrXSzc=
X-Received: by 2002:a05:6512:3f0a:b0:5c5:76e1:f647 with SMTP id
 2adb3069b0e04-5c580a23d45mr1016797e87.25.1797804767672; Sun, 20 Dec 2026
 14:12:47 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Sun, 20 Dec 2026 17:12:35 -0500
X-Gm-Features: Aa3M54qpbkjYfRJY08FMcd2ubglf677dcX6QgLGwjTy18-Iwiq_qE44uaIFQ8m0
Message-ID: <CAESH5oed=UhJv2kgP1O9aKjb4A10=CCRDzEsiOqJf3WD+SXHeQ@mail.gmail.com>
Subject: [BUG] rust: list: unsizing can violate ListArc uniqueness
To: Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>
Cc: rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

The impl_list_arc_safe! macro allows types related through unsized
coercions to use different tracking strategies for the same ListArc ID.

When an untracked ListArc is coerced to a type using the tracked_by
strategy, the tracker remains unaware of the existing ListArc.
Consequently, ListArc::try_from_arc() can create a second ListArc
for the same allocation and ID, violating its uniqueness invariant.

On v7.4-rc7 (0c2bc7e77f8a), I reproduced a KASAN slab-use-after-free
through safe Rust using the following:

    trait Foo: Send + Sync {}

    impl Foo for () {}

    #[pin_data]
    struct Item<T: ?Sized> {
        #[pin]
        tracker: AtomicTracker,
        data: ListArcField<Option<KBox<u64>>>,
        value: T,
    }

    impl_list_arc_safe! {
        impl ListArcSafe<0> for Item<()> {
            untracked;
        }

        impl ListArcSafe<0> for Item<dyn Foo> {
            tracked_by tracker: AtomicTracker;
        }
    }

    impl Item<dyn Foo> {
        define_list_arc_field_getter! {
            fn data(&self<0>) -> &Option<KBox<u64>> { data }
            fn data_mut(&mut self<0>) -> &mut Option<KBox<u64>> { data }
        }
    }

After creating a ListArc<Item<()>> with the tracker initialized
using AtomicTracker::new(), the following sequence triggers the
use-after-free:

    let arc: Arc<Item<dyn Foo>> = first.clone_arc();
    let first: ListArc<Item<dyn Foo>> = first;
    let mut second = ListArc::try_from_arc(arc).map_err(|_| EINVAL)?;

    let reference = first.data().as_deref().ok_or(EINVAL)?;
    drop(second.data_mut().take());
    pr_info!("Value: {}\n", *reference);

I wanted to report this finding, although I have not yet identified
an appropriate fix.

Best,
Georgios
