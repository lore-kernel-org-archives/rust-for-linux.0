Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049003;
	b=IQ0RbQDQN0+/YcqtPtlol596OqvyWS/bz9ty3szqAeO+1gS2lWFEn7XCRAHVXA0OZy5a
	 4lFt3xl56msrdT2qqResAppv+feiTbY3Fe5eYSqLSO8ahzxS/Sti6j/J0iUbwYd8n2clv
	 6A1gju+JOhHmpf9xWjPYdKLdDP4HRMxIM4nd2BKOb9gT1nd++b0CbBn9rioH0lRC3MdT3
	 atvnUVKCDY9gNaRcRkC/YhvwW5dAbb4bXL0YopVYShLGvt+Ij/1O4b8tC9IPw1WCo3Q+K
	 76LLWIp/+DRfCch01l8PcxLYP52SKwbxyqrKAPMZhSKFgcGl1flzp59YODE3NdTsKpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=CVNM6uJNISPVS+TObfzfoEOuDNDBCtZgpTiGOVySUPo=;
	b=eiUk9FgOQ+tBy1JbGlEkqqPTv4LifdBguBmjA6TgXYIUiOOTkky8wW8ZUZxw/SCb4bWM
	 engFTrv7g8S9167ruwCGwgkwgyYiVP3FweHoWnhqxrskvdA1wcmRwjOLXKYm9LWb999Hv
	 wpIiJueIS5eDkBF6qtGFxTS2If9TNTwAFH7WEcuWZ2XK5IIEZ0OA4rsyeHcbfY+VIlP7n
	 lWY/dFWBQ6DDG1LlOWxYcBo+14w23D4rHfjMxMiwB/+rMMnOpX4IIQ0jdec6is9Zo607/
	 3uBJQLWeXCGRAz6s/vmygilef2wxuR3MEFftYehTqjnvUje4ehhrgVWZWP8MFUJ8imw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofs4cH4v;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E46606A681
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 14:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E46606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofs4cH4v
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so2351690a91.1
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 06:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796049003; x=1796653803; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CVNM6uJNISPVS+TObfzfoEOuDNDBCtZgpTiGOVySUPo=;
        b=ofs4cH4vcG9zVjXejDxnfBYv3MdOG2PBCb7qU13wiglqHHVcHuEll1TZ7GJGkWk2II
         QHN0PQVMLsGmB/3eUiIucnsypCeFDy5rYt2LP/DgxRnQqlLlqU8rX39BgyWe5K+4KfDn
         nmt3sVm/Jyk195LujuB1+FqLCjv08WTGBw4I6SLajIWAmFDhuhu9nnb02+5Z95kGcbkO
         7fJJUx8hnM19N27IZn61/5dEpK8nYA9KGI/kAETeW9qDk1if6Wofp8tm4wdmCKhgGGcc
         4xnHBNdoJD++h+VKr4CJvAMgS12Il6fWMDdDK7bU0vSOYPg3hAxMVaiF1uPuWc4uuNJw
         JGYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049003; x=1796653803;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CVNM6uJNISPVS+TObfzfoEOuDNDBCtZgpTiGOVySUPo=;
        b=zNyk0UFpZPhQ7jMRK4PlR4jpFvrx/gzj4/mjlx9RiithnV0Go54xGtUIax7T4eKEeh
         wr6BJ0UBGvMu380shYhm4wUWedKk/JnmzVPmWIyqtabn7HRq9QtmB9PQsLJYkK0Wecdq
         FfxukHm79naQJNKsi5OtXxHeeJ0cnN5kXKVSkU5rGfWHjTMX+9JhulwohmSgnReKETtf
         08yPutYOj+YxWl3TS9zn6pzC2g5iCgb9+Z3bmgKHhlN2RoX13P08bK8F7KP+KsurQQoF
         4CFRpzRIJFEu36IVJ6biPDotEyI+UYXFaw9R98MdyTe1n8WWNuiRXYCqTBon5qrMvFQp
         rc0g==
X-Forwarded-Encrypted: i=1; AL+hErEYW+7us3J2RVAIxDbg8wzcfO1RgStMI1kQ0rfnozSI9fdsqVbJbUVXdsQn38g4saE8PHloPog/DjRkVhRU4Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/i2BDbD+uDYmsiQbbSML7niW2bZ7H8lVFrI6HNKlCMUmmM/2+E
	oXjRwNqwbX39d/EO3pjWR3osIdKRGchBvzWXxTdVEWdADF6Jrxppe4jA
X-Gm-Gg: AZFdTZdxs+LSwBm8PCwXbOD2O4DcGKGN2fAsX9jhoWLA7xlUyUtjuNAHmtngWvc2aPg
	VEG6OafyaHw1COTRU9z8l7RdocedM5c6dfAdG/5kwriNm3bqi7cXU17PL1e8RSRcV8qNX0ohCUP
	mfG2gWnBRSL6b+PaaTJs/jr+j9orAtdNzvpYRjJoBOTECcTz62eoeTV2WBNBq6ycCzL3rQbbuoG
	G5/K8ZUsKY90SUj4dGfXWJs0AQHRU04jsCLHePTxaNuKryNN3fYIUHIzLZ/nFmlVGopGlUGydcn
	SvfIz0vwOlNvGmVWAGUfDFnBAd11qcD9nxg1p5iBWLyu+qIG+D8whuj5HLP86yns8i20SNbH3kT
	9i/xtIBHmJuoDYpvmmJA8AEEO3kDYL3GV6Z+J4Qiuuvpe1Gx65zPQTggn+NUELVQr5XqJfPvBK6
	NMUXWzurPzmsCbNXsHSfuD2FvZLhwofKnGiOtQHMt0Y82YCJRePQbOESzivG/pXIMDYRAMgV7iG
	do60XCqDvHya8zZB01f7L5KR2jnwGI+TvPSFlqvmux1BtkcdybWemVvFjBeR0Qbuwc6VvxKWBuv
	GSer4/vbgbGgODEz6+BZShjsSd4w8gsjr9wC7a2ScdLXBq8g2WmGjMO1gG+AqGi1uJw5nLc=
X-Received: by 2002:a17:90b:2496:b0:3b4:fea3:180 with SMTP id 98e67ed59e1d1-3b4fea305f7mr10073688a91.11.1796049002617;
        Mon, 30 Nov 2026 06:30:02 -0800 (PST)
Received: from localhost (61-245-143-184.3df58f.per.nbn.aussiebb.net. [61.245.143.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5624d0b07sm10893157a91.15.2026.11.30.06.29.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:30:02 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 22:29:54 +0800
Message-Id: <DN8M8DCCA7OQ.3V4Q71NFH4DOM@gmail.com>
Subject: Re: [PATCH 1/4] platform/x86: clevo-laptop: add minimal WMI driver
 skeleton and Kbuild plumbing
From: "Nick Dowsett" <nick42d@gmail.com>
To: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: "Hans de Goede" <hansg@kernel.org>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, "Armin Wolf" <W_Armin@gmx.de>, "Werner Sembach"
 <wse@tuxedocomputers.com>, "LKML" <linux-kernel@vger.kernel.org>,
 <platform-driver-x86@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261122-clevo-laptop-v1-0-881debf4d4b0@gmail.com>
 <20261122-clevo-laptop-v1-1-881debf4d4b0@gmail.com>
 <96a85228-50fc-1670-63f4-4234c7bf9177@linux.intel.com>
In-Reply-To: <96a85228-50fc-1670-63f4-4234c7bf9177@linux.intel.com>

On Mon Nov 30, 2026 at 5:56 PM AWST, Ilpo J=C3=A4rvinen wrote:
> On Sun, 22 Nov 2026, Nick Dowsett via B4 Relay wrote:
>
>> From: Nick Dowsett <nick42d@gmail.com>
>>=20
>> - Add `drivers/platform/x86/clevo-laptop.rs` with module implementation,
>>   DMI board check, and Driver registration.
>
> Mostly, don't use bullet lists to describe kernel changes. Only if there'=
s=20
> a small part of the change that clearly is a list bullets may be=20
> warranted. LLMs in particular tend to overuse bullet lists for things=20
> that clearly aren't lists so don't fall into that trap.
>
> And definitely do not to describe algoritms using bullets like you do=20
> in the subsequent patches.
>
>> - Add Kconfig and MAINTAINERS entries and Makefile wiring.
>
> You're expected to add Kconfig and MAINTAINERS so mentioning those seems=
=20
> useless detail for experienced kernel developers. We can see that you do=
=20
> from the diff so stating the same adds zero value.

Hi Ilpo,

Thanks for the feedback, its much appreciated. I'll improve on these for
v2, which I'm aiming to send in a couple of days to reflect a change to
the Rust bindings.

Note on LLM use - I do use LLMs as a tool but I take all responsibility
for any poor quality code or comments, and unlike an LLM, I will learn
from my experiences :-).

Cheers Nick
