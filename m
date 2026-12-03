Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310699;
	b=UsmeviHKSfL8UF/yVYVRKCSgzrFr5Y1EjPynXoV1Oey13WRUfA0N1e/QxT7anilItYso
	 C0Hi9Tb7gEGtogJdX54WHzUwUfNUvCe4cDeZwxnc6uNVgTph6k0H6TEj8eUstJ6vjQnEX
	 J+z8DYCz3rkUDz4SdtzDBigfxl1VtK1/S2X32Dp8Qd4wzDHyU3Wy4Rby5K4NQiTJWDF6p
	 K+Njb67fOs33/CjxYNRhZFDToRYb6GoPgF8unAAma3MSJH0N4zW9c4HcGoRU+/9leywvE
	 NDMjOwylFTm6CdG0RImdGZLISSQajmOlletB0FyCrgr0m5t18mQyKBHm6RBG/r25jRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
	b=WMT/kdv74iYcxveWR/pHKMEiSqZlljBMro6BrM69eZ/oYTHwtGELcXl+qtUSEHXL2+Ge
	 Qv/KPIT5VI1QAbnIEl5iQATSQ0qc09aRO9lRp9huo44FNJUu7x2/UdZ9an1lBXODGZhpj
	 SZt5mDzj8mHzU6aGkh3W6mfeNHCfrAKVCp1bZIz1OVjoSjyIJsrh+ocWm2i+KNSCdK+m/
	 bD4/lDNAj0s2aMChn/ixIqg6OOYJhvhqWmfhmsJz/pROss0Y8+a9h+cyu4cGF+ciYw0Lb
	 1JYjcJMjxNqiHXmNRfSzA84Sg3RjAnAqiiWp7Nc+smbHtZrUY0wU1LzzUeJ6+qO9WsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEpy7Ffd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27954606A33C
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 15:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27954606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEpy7Ffd
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c37d5e3b40so69394e87.3
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 07:11:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310697; cv=none;
        d=google.com; s=arc-20260327;
        b=G5AbjmMgwIdcLK9Xz3J9nw2tzEucgAffcPIFM63DqaqSKjZ5x73tWrrJ505RWbRFof
         UYccbpEluZbnlfaJOtp4fGmn7Lx8gGlkSycTgr0s9A1vMQB32DC2aoYIksuZoQc5CSmw
         NXn2uFsHP7CcAGXcUuP11ZxyaRIXw6I5NRC8A8v21kp7led7f8uCwFo8vjON18hZP4fV
         rlTEFVxhvY/XZk55CWuM1mCVT/2U7NDGjXVy27xFMyiPiyEXMDfQWyz0AMzYMczCvG3n
         f6YGQCMHM7EWonyrWWcPpR2xClA2BUiwAXvfCq40gBMMRmGgbOjsHUNY3nsNrFJpvU/b
         Id+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        fh=1yJjWahbxPu/atHSYXhdI0CYVkud7bvW9efKWb0SvOo=;
        b=UMCl19+DCoR2fVIfnOGFObtViMhZkfb/luYjjMAhBBR/cL3mCI9z6GZcAi3lDvBCYs
         oEY1nsZQBukrFAfPbToPWvlUlizRjMxmTl9+Wq8Z+w9ZCeGF79083QvutqXXtxBkVl4P
         T+A7jrnlQnTrC+FqKZ8/a2BJOzLPWuw84v9Vpy4TedPDDJAomHxZ5lWpV1pC1xDruNSE
         Vi88Y81gYBwvJDsRBXdzVSE/cThJZaVKASSP7VpECUCAGVj7Xi5Ompep9Co+rlnAo+RK
         w0i2+Obotrz+jGF4EaBvWiQZ1SH6JQzWUJwkOBelswT+Xpy54ct+2JgZTWmxxolL29u/
         Z6wA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310697; x=1796915497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        b=EEpy7FfdG4Jy9SASeCsnt0rXQUTQPEhPcOuAAjU9UH1UruzC0ogre/CKY/gA/SzLyx
         zqfe+3NVOMSm2ElswJk7hc/3gwu/0sJjyoYwqHvgQTusUat6cijvKNIHVfFlf0QZbhTF
         TidYVNNvi/x1cTZeaK+kc5FJKlPkvnfyzwNzAeAUKVDhKl/CElLztUvZpoDaVHbwmube
         +edAvpf4gcUG4WgfKIfFJoh44+sCQC/HSzxhlI/4/UoOfqsM+QYPF0zSfzvvUGkH7gqQ
         VT/EwOdI2HJdwnY5OobRpYXG1ZZkJWs0fOW7w+YF1dD5qP+T0FawpixeRFoiV4OYdnMP
         TWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310697; x=1796915497;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        b=CMwIQNp6P4QJ0ZNqyhliyU0rUwhdnYEnhtX/jWqn+JDmaQ7wn5+6tgCVdVRZK0He0N
         kY4nVEvHOpwtbJYHAgkO+juNg0SmWYCFqM6Ug/unRvb4ClSBvTj74i8jLLFyqBReYrTv
         DOpItXO9uN/9df0r7i78Rp9ooZyL69U45ptdNxxFTYVoWvhUew7tdKLxKISIW+duXCjh
         Wrs29KyafPizwFk7MyfOVtnNJvi7E3faCYXmHsckvcpSccLH/twqqrVTz+iYNLNSODgU
         jXIE8+GaHaDYVMYOnG7IHnlmeomOGkQbdSPvu35+29P8FEBhJXrCKI3gadL4bC1z3rgF
         RWTQ==
X-Forwarded-Encrypted: i=1; AL+hErGNmQIXDoaGT15h/oVbq367Dap1cxzkDTyJLBBtI+AwA0BPGdM0mmaydhbgh4gWosBAbVmJTAfmkRRuM51j0A==@vger.kernel.org
X-Gm-Message-State: APuU4Z883mUEDG/D1JGQRCji19I+MgZxqFlOWNUnsL6u457M9GHCAtSV
	uIPIV2eXjSxkCh8J6W9MOkvZlEZKA8ybXs3zMonsoYvSUsXF1DpGRVH+N1refVKlLxC8RJ5HitC
	5MDmxuBji7elIPW5c+RX5NAf/NhiWCXM=
X-Gm-Gg: AZFdTZeM+p6Hm7xL/DwYMD4QFlliylIy3bz6hgnDGQ1kzO0V50t11G3xu9ARjYxFmOX
	6K96HwWRIU97FZ/N/00CaQi0/uKhIdrP3jOiPMGXQRqteuMgHAG3Xq/9ALVUF+//zGJmGBHMG54
	5315GQgZZsUHqVDscnX4q+RMiDa5YFeOI8zL1i7clWpdf3pfPz7rqWIvfxIheUG6e6+q8lIFkC9
	sQqqOcdsHTAERW/5w/wlsx1z70Asr7tJIVB2TI7d/w1aJ20Y0ct3CeeHms/LR5L5jOAI4JidkSs
	am/LFJ05twYuNLy0ZBza9UYW+AGyLGvfu7BR3uyDCflOGe4kt/i7VMQIGSTAVXsYyf+LTle4yKd
	eqt5b7WtKTE+/hw1eqsP5tJHRaZEgt2+78YHO36oPqWiZZfVoD8jOVPsuEEbsj4wd0+IXGm/3bH
	lk3979JyVC/wIlHFROEgWY54ihjH3t6vPQ8KfyRETGd1wIfhLWAnzU5FFz6ZJ0YpoT+pSRjZCag
	cTJXosXcE/nxOAOKFufLLxVHmO217hWtpZldavAdJBaJ4kn2R9wC4zxpl14jGhVYwZl+NnO
X-Received: by 2002:a05:6512:250c:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c37b1a7a30mr869928e87.3.1796310697200; Thu, 03 Dec 2026
 07:11:37 -0800 (PST)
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
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com> <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
 <axFUz_LkQH-VHc8N@ashevche-desk.local> <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
 <axFf0BwAZAcU1mai@ashevche-desk.local> <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
 <axF5yvztR_VnOXmO@ashevche-desk.local>
In-Reply-To: <axF5yvztR_VnOXmO@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 16:11:25 +0100
X-Gm-Features: Aa3M54qmqaa3L9SLwmsNpgEJCAfJKQHQjVseoyR6vaqWZALnn9F0xYTvJFVHEZA
Message-ID: <CANiq72kGySL7Sc4cSecn=AWmLBK5KjrkfCX9T=z83LbFtkt9pA@mail.gmail.com>
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:16=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> Please! We really need to clarify more to avoid such time-consuming
> discussions.

Sounds good, will do.

> Yes, it's fine, but Closes + Reported-by are distinct even if in a wrong =
order.
> (and even if there are 2+ of those pairs, but yes, order helps to connect=
).
>
> Link is broader tag. And when unreferred it's really hard to see. Even in=
 the
> above citation the Link is only allowed when the issue is fixed *partiall=
y*
> which means to me that the commit message should probably mention that
> explicitly and use _referred_ Link tag.

Hmm... I am not sure I follow or if we are disagreeing or not here.

If the issue is closed, then one uses Closes. If it is partially
closed, then one uses Link. Either way, it follows the Reported-by and
thus it is clear it is about the report. It is unrelated to other Link
tags used by the commit message (which yes, would ideally be
"referred" from the text, and ideally not placed right below that kind
of tag).

If it is not obvious why the commit only partially closes it, then
sure, one can add a comment in the commit message. I am not
disagreeing with that (on in general with adding clarifications where
needed).

Similarly, Suggested-by can be followed by a Link (the docs don't say
that, but that is my suggestion, so that we can consider those also
"referred").

And then there are the msgid ones which are also "referred" since they
have a different domain for that purpose.

And then there are other Links, for which, yeah, I agree one should
add a reference when useful (though not mandatory today, from my
reading of the docs).

At the end of the day, this is about trying to confer information
without repeating ourselves too much...

> No, the point is to have the same (or close enough) idea to be implemente=
d.
> If the suggestion was a doctored record, how can we rely on it? It has to
> be acknowledged. Or at least it should need an acknowledgement.

I don't follow what you are trying to say. The tag doesn't require
permission, and thus nobody should hold you accountable for someone
else's mistake.

Nobody "relies" on this tag for anything, or at least I am not
understanding what you meant by "rely on it". What do you think people
rely on it for?

> Yes, if anybody uses *my* name for something, I really wanna check that.
> There were several cases when I explicitly mentioned that Suggested-by
> with my name was a mistake. And that's why it needs the acknowledgement.
>
> We need to clarify this in the documentation as well.

That would be a change to the current policy (from my reading of the
docs, at least, i.e. not just a clarification), which may be fine (and
I understand it can be frustrating if someone makes a mistake with
your name), but there is a cost to require permission in all cases
too, i.e. it is a balance.

In any case, when someone adds such a tag, there is a chance to
correct the mistake, since one should be Cc'd, plus the maintainer
should also check the tags make sense when applying. But mistakes can
still happen, of course.

Recommending a Link to follow the Suggested-by may reduce the number
of mistakes too, which is why I was bringing it up.

Cheers,
Miguel
