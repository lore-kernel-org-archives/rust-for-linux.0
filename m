Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967109;
	b=q+m8sI0682sFKQcwbjjLllzfCpfWlKrTOMRxfRZxU5vAxeglGh86mKRGb12rEfsKZOC+
	 i+7wHNgDyAfknGj270/bttb2exOg6rH7QrghlR7gzvRAbdioPX3i2LwVKTDDdC6BGx2pe
	 ySRC9OR+OyX+ccEl3uY++r52xEK71vyLqjEyUJV1ATX9zMssxZ1HHL6oJD6oebXCquLn2
	 ZJcyeRqg327DHqPIm9nipI6dDYMxlcNI1ixc5C34O6q5ZPQrCI+86V8Loy8INon9pfHuR
	 KMHJyfW21Ho03Vuxqde6w9SV0TMGOfOU62wXzbDcn2ji3ioVJkQYpnOUqR1dWjCYHow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5IX8fbOejBxQ8M5BbWY/WKCuEdcwAaJf8m1nRYW5NBI=;
	b=Tcyi2cgvQS9V/SGog05FBPj2+laONfcic0zMuNA2JelYYruh3DHzg3z0oAuhBoQCeUPv
	 sYWcq4b/HSi9UJS8JWxFLPvAK26rqJjQhDmtdKURGcbtn5QE9ZW0WOmjcG9R/F4yebrE+
	 45IcPUfWRPikWSOQmNvOKLEsgSX5F8KUUHD0Wywd1ktSRDC9XMFPsL9JBhnU9l8xSwfsm
	 BdXuuhLBNmmbJzfZUwIllmtp6FpYb9D1kMNcPDaaLKPxT92pCJB84dJ6aMOs5yIFpgOOY
	 I1kL+E4wT6TuSFhdYaghH4ME1zE8UNhIoYYfxHCIOSG3NKpH2jyZHrmvhU8QPCG0aSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=M6r9xiZk;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1489C606A337
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 19:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1489C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=M6r9xiZk
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598afac7ebso174992766b.1
        for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 11:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797967107; x=1798571907; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5IX8fbOejBxQ8M5BbWY/WKCuEdcwAaJf8m1nRYW5NBI=;
        b=M6r9xiZkXmN6gEP7/vXmOnZg2Adp9TrjsG6tJHTpihb5zdMiht75s5IPPdn3CCZMGI
         aRS8KEK4cvZWf4B1NbKjq2oNfXsefxY2sq4LwlLqCMPwO1I2sfxuecD/o5iK8GXA4NN4
         JJE3b7Dh2Y4+BcvkOISGbVGhIKAFu+BnfxCYg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967107; x=1798571907;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5IX8fbOejBxQ8M5BbWY/WKCuEdcwAaJf8m1nRYW5NBI=;
        b=NGtH1uJfqT7WYmW+YKoWwAiwcClG3hnR57a/uCy3g5KIeMDToH0VI7CEKC3ULHuzCc
         yWEehu9owM/iAZuRCFEpfoeqJmmp4dKFmAz7cPqiZbcsBiv8WdYQa2EbyQTqVYh2UxV7
         j6fKTmJXwd6oBYM7QWOGt+Vu3uJJ+bDJCGjZQGG3dmNjPYB11V0Z9SSg5JLmptgOVY02
         drmrRmEprwGcWhp/UaB7dDxUVDLQP+5iebKwLEwnS9zoWgWat2vetyugd8IDG68rSSaF
         y8AXcNClGT7gypKrYdeP823ElaRy+EG0Z/91QUu4suDzlbBDknQyaMXskXjCThAzesOx
         XW7Q==
X-Forwarded-Encrypted: i=1; AL+hErG5j86nae06Wz7NeI6CqNFJ7+AQN+Hg/k5K2FeLfCu9pOMXRLRo/gN25AY9ZrnaNru9C1oSpxh81C/zyEg9Cw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+AiOT/PluZAfrhxg9Dl3cdKdVA5jN1FZsCR+pIpNnTeTNDjLG
	ASGqgW1u1gqkHJ4PBhhm1kNmDp12AjbOesKDE1lh0GiC9c/H26JWgkYtXblQHh/zlUWSr8Li/qT
	iuGS5asw=
X-Gm-Gg: AZFdTZcZ9FDzPbDMmr3diWwGXaFps6dxnyraPZOfCOHwGrotDFefQTV5PtOw85SK5TN
	SMjJkB2hwN0pJTMB9Ivind9wWXmS/AdBaMWLGawFTYCfdPVt33DRhou+A6jD+Ct54bAYlWzUtKE
	tSKohYkh0j9Rj5WgrKvhwZcpua+djzKpYSnIggt/qBc1im96KQnT9XeW1Ek6cA4twdWp7kY44zE
	rfhpRD3vpGzcNZDiokmuVdPmeql0Z8ri6woOLJiaEPx1ChuSvF4CGRAg0b7olMYI5U4Hjfn2/N+
	uigd6HS8FXrqNE040D4e/KOH3zZaZyLQauSeZUKMoqMUG5HA+1nC2wRHVG7adzaAVshVucVuJjI
	f9oSRNfJItK7zY862G68+tEqo9liu6OqK2pK9T2mVEA2JTFoskHwNCVCGYvFZVW+7Tbis1qFCA/
	tm3QW1AbQvxAoYzD4MRo4chr5TBwgP6DQy48dJjQXFSS7Dyd8FY91sZPfw9cxStJiVgzHjEVq7q
	V3xzN/yw8obchXqzE0vaQ6ETg7lsDLfe96O1PXnCvMab1vPM1+cFWOSjbXrK3h7peKbxW3KEPmt
	V1p1qNs9youFCvn/tmCCiNxwiGpq2rbZDX/1M7EdA4OKosjvUynNsewe7ui33EOzLGmZB0BTjKC
	Q+URw8LnEgGPaW6zrlblxiDU5cg==
X-Received: by 2002:a17:907:9d11:b0:c55:8c17:377d with SMTP id a640c23a62f3a-c59ea5fc968mr220724566b.4.1797967106984;
        Tue, 22 Dec 2026 11:18:26 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33absm263176166b.37.2026.12.22.11.18.26
        for <rust-for-linux@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:18:26 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c559930c761so144925366b.2
        for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 11:18:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErErSL6PwVELSCkOgl8pxNiUnxc4/we5mJ+u11gjX8ZjrOcVsTNSctMvXl7WPIt6IxqN14OwC2MqmxasPYss7g==@vger.kernel.org
X-Received: by 2002:a17:907:7b8f:b0:c55:6402:4565 with SMTP id
 a640c23a62f3a-c59ea93a1a2mr211016166b.42.1797967105991; Tue, 22 Dec 2026
 11:18:25 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DNPQCJPWK31P.3AZO40T4IEDG7@kernel.org>
In-Reply-To: <DNPQCJPWK31P.3AZO40T4IEDG7@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 11:18:09 -0800
X-Gmail-Original-Message-ID: <CAHk-=whwNAMN6XumJB2iovH7rtK-xSnTb2pOdw3SJ7u1M8cioA@mail.gmail.com>
X-Gm-Features: Aa3M54pxBlAMX3lRYYQTL95qVA1uCXPFkJeH66cEZUHW9GUlItorEm-Qf1Uf4mg
Message-ID: <CAHk-=whwNAMN6XumJB2iovH7rtK-xSnTb2pOdw3SJ7u1M8cioA@mail.gmail.com>
Subject: Re: [GIT PULL] Driver core changes for 7.5-rc1
To: Danilo Krummrich <dakr@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, driver-core@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 20 Dec 2026 at 09:18, Danilo Krummrich <dakr@kernel.org> wrote:
>
>   - Preserve untainted overrides for VFIO drivers, four UIO drivers,
>     PCI stub drivers, spidev, rpmsg control and name service, s390 I/O
>     subchannels, i.MX SCU clocks, Qualcomm SLIMbus NGD and Samsung I2S

I asked my trusty automated side-kick, and it said that there are a
few documented use cases that seem to possibly be broken by this:

 - vhost_vdpa and virtio_vdpa:
Documentation/ABI/testing/sysfs-bus-vdpa describes using
driver_override to choose between them

 - gpio-aggregator: Documentation/admin-guide/gpio/gpio-aggregator.rst
gives the exact commands

 - simple-pm-bus: its probe function has a special case for being bound that way

 - SPI new_device: it sets driver_override from the given name, so it
now only works for spidev

Those other cases may all be very intentionally left alone, but since
I checked, I thought I'd mention what my checker said.

Me, I'm just a monkey on crack, and have no idea how people actually
use the driver_override in special cases. I've merged it all because
clearly we do want to not have all those bogus reports, so this is
just me sending out a random note as part of me desperately trying to
merge up things before I shut my office down.

          Linus
