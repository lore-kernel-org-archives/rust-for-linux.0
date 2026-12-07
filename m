Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660428;
	b=IP9HUr9z4fftRfV0IYPq2DctEzk1irtohUwyCy6LxLfZyX5UztmCIDg9NsnZoR4Hdsjb
	 9jY6lr7Kav1yoIyzN1K0ZPMPkqDO7ebqSgAjbjP0DB0qk/R/PoCPHtwf9LYKYJmcpX5+z
	 W0a/++K1MQ+BykcmamhDO8K6KoP63kJ7iXVb5g/mJUqo1HgDMeDFqrv3eWqWyZbbANH25
	 TrCQ3pByPV4GJX2UshGd+zlkq8KcWHf3vmgqBVMavNKES+vLPfsR3aYtJE4hvhk6jg13c
	 3hNY6zo9ox2I3ynyRksHhFKgrE+sJF1+md/DqP0ssaHWS9VMlPqccogq3bQBQNlHMHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
	b=V+XDl+jtfENTece9dCZzzQ9GrUZfD9RinSUyvIoZ19gn47uIsJsRIwfDihnJ9mNdCiuc
	 DVByGqZdAIEMD9uVBGmoakUE9SAj7bWWk3amPuZLDCg57qwx2mMC4EEh1DVGz8YOgf/b+
	 5yoOF/TSdRb/IklU2rztM6jhh/erUSeXCBiJgpYK+wN4MGB5CYb9YH/pdrkBRFS7ih0a+
	 opf81Z8so6KOuQKc6L/VkAfVAP+/AHJ47IKRFxdjCxg6ZIG5IQBcvT2QTgwCdcsR7XVyA
	 1fsFqjCzXpfODk/jYI9X+89/FE1Ba3r3G0gLStv24fs+k8i51zQTEwTCVciRFFXnPbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syoUP+w9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703BA606A321
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 16:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703BA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syoUP+w9
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so13649141fa.2
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 08:20:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660427; cv=none;
        d=google.com; s=arc-20260327;
        b=T74dtMdu1WsB2gQniVcj2Wb6VhTuytaYkHM6L3hPiSfsmwBUDDlDpLAbjZwV2+GAQw
         LacUWW590KD89x+S6sGw/sg7dVdCanQNSYLCkD5eoI8u/dpjmz+AUX6T1BX1M9gma+C9
         nueaQzugWkv7SPBx2GffvmnOcTQmFS8Xtxg9KKGRuhyxfSBdyw+rfufiFIGqFzMMuSA2
         3gTVSEzBDfrsK3YiqABzPfI85KfMz4MYGdLSPbC+eRNn4qJiTcCe3filI/Df1WQSx7HE
         v032PSvL0W68Ytd8IOgWCLoUOSiHZtSWSzIP0BYHzVHzHG6QIlJhnW1WPh7nIHpf6Lhl
         DZVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        fh=tvs0PGWaz+VFLXpIy7psWhYGmyRFj0809s5ojKGbSdo=;
        b=k1gvOafJK9k/8awzuvotW/sTv6WtuxFnMODteoirtINzBvWpSN5FZTMrKXBy50F1AC
         +tOWP/41BMPf7HyAiLSQnIn4ld32jG7otBLigo4LkdcdBeN5gZ40zuc/+eAwBjC6qvPf
         fwaPgZY+I3D+1AZaVvWjVpWZUM/dKYo40vjkiHRoC201YtirzafOBraxVCXQn4X4fG18
         e1qhLJX7xJXjeciUxYq5T0jMShugIEeOMKQIt1ww9tuCWBlDEENFKPebJqo2nnCrGK7k
         xDWr/8LWXDcdm9eg2gCcO/nNE0igMuq4rxawEfUX3vq5GDeCv9RFZqf/cTt61RqRsPD6
         wcpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660427; x=1797265227; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        b=syoUP+w9LxcmNGJwxstv3/vCtQ5mM5UB8XlCURGvvz8Nefq48NiBh5KiKi1Nb0anpI
         1BuqP4wfHOlPWR90mpxgz8hQ51LY2RaQurvsYkvcYAa9aFUrwJPXmm5VPI2s6ZqtDucg
         OBCqUXqLpmqlG6XMPEEGSjlqz2WlxAcmy5NB5RAiymciKvT+63Ab+Eux/eHrPqlX4BOo
         ZPwMkD8o2PZkouzWFfe2GRwMYG7nbzeOef+cQmUuTNeHg5K67+Yg8lf4IZ/W6Oi8S0pg
         Me6Deimgzk+jfD/i+smNomZvhU56QD2f57rI5yuBWKWPr6whZ6FfWr0U6e/z6NvmyxzE
         DGbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660427; x=1797265227;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        b=mDXfx8FY1PfQ5KvUvR1RoTo3/NhLFbwa9GVVF6MSPznyrf4ybK2zlKGJdf/oFsjhi3
         0GmPht46Ryud0Ca43Na3vZOql7R+hYzxYf3fKRUBXu46G21lACic69YpAKuUCZTAPquq
         rwr3fMSHWZ4QXxt8yb3zk3bsapBqnqhayM54HOcpgaUz6FL2LZV17Ajyhwl0UaFgphsP
         AWsIYeym2kBNjrh1JVD3bEw7RzMQT5wJ9IbnzDUGrGVPZ02GWc7cHj+F7JejMDuhfWaW
         J2FRHzP41WiAjiIF5FTf+1aUoqYulXdMwWPnhp90l9AjlyH14A83yrl+v/cdEWt/F095
         yGEg==
X-Forwarded-Encrypted: i=1; AL+hErEyjkVD1d0mZ9gMGVCwyKZXpD/qpZ7Y7zrwadOD9KXeB4R+kJttWDbMQJN8D57d0I8AtAdo54BMKQNrKHxYxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbWAtQ0Pk3YzovxCa/PE/Qpa5nWqnYK78qME5SdtO2DPD/2bKb
	Sac2y6OCkToPaEU2frQwgRLCz7Eq/bOOWW8Asm+g5/oR0wllp2mN3RVYcW+Slh4xOywxZzhAasO
	dULd1kgigLzH9eBc76pWzHx6kyYgrQ9U=
X-Gm-Gg: AZFdTZdxvkyQKYDT2mDtxvc60EqVxKkbWrp0Q5RneTmO8e9ccs2EUUpv3pBeBrIJA24
	SK9CrbyCsLegQaHYA3yf6LuBH0XIL+wCOyAfMn/YvLzeEoZwEbDYqp2sV0lQJbUJlpCFcZlv0Jv
	Bx+8HSYrdfOhcNWaRYK6BSkJ9xgEMLT6ByE+GtypbbfEmW80dkDqb0jQjas0cjhvJ/Cofz0LQT5
	ustchxWM6r2zT1UquCDEUnzraQKvJBIMHZQvEX/ke+fG40vYkc3F3huQWRhQKqW+kiUeN3+K48D
	OuBNtFdxdOJ5KgrWoPuOE4v13V2Zo7htdNfOOIlBS98OmNHw5BDF9k60nV5Zz++dUJuWXYj63M7
	kyPRG7ztYyxgEuA33RxCf8+vEBIkpL18oU0c=
X-Received: by 2002:a05:651c:1994:b0:3ae:6302:e232 with SMTP id
 38308e7fff4ca-3b004046949mr23904111fa.1.1796660426626; Mon, 07 Dec 2026
 08:20:26 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-4-muchamadcoirulanwar@gmail.com> <axFKLYzOloxb9FOO@ashevche-desk.local>
In-Reply-To: <axFKLYzOloxb9FOO@ashevche-desk.local>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:20:14 +0700
X-Gm-Features: Aa3M54p8GlABBGYsQCcylFNNlt_iEkZ7YFapNg3lBzYboS218gUzpiVh_c4hlCI
Message-ID: <CAO26r3T4n2gEB0o3du4rpD8f=PXQOhU=SQmXEGgMeTRPA_C6uw@mail.gmail.com>
Subject: Re: [RFC PATCH v8 3/4] rust: add minimal IIO subsystem abstractions
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 17:53, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > --- a/rust/bindings/bindings_helper.h
> > +++ b/rust/bindings/bindings_helper.h
> > @@ -64,6 +64,8 @@
> >  #include <linux/fwctl.h>
> >  #include <linux/fs.h>
> >  #include <linux/i2c.h>
>
> > +#include <linux/iio/iio.h>
>
> > +#include <linux/iio/types.h>
>
> No need, this is separated header, but it's rarely needed standalone. iio.h
> guarantees that it will provide necessary types.


Ack, I'll drop <linux/iio/types.h> from bindings_helper.h in v9.

> >  #include <linux/interrupt.h>
> >  #include <linux/io-pgtable.h>
> >  #include <linux/ioport.h>
>
> I would like somebody to revisit this rather cumbersome list of headers here
> and try to balance them for not including implied ones (yes, this is more
> a guesswork, but feel free to Cc Joshua Crofts and me on the discussion mail
> you can start with this matter).

Noted. Revisiting this carefully would take separate time, as telling
guaranteed contracts apart from accidental includes looks tricky.


> With Best Regards,
> Andy Shevchenko
>

Thanks,
Coirul
