Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796302894;
	b=yoL6iZOD1s4/eyw3Y7M/Ji0jmMQts0oJm+Vg5GM5nQjDmRcg40mPAg0L8tVDBJkzbeAB
	 b/xRlNIMiONJe3BpU/qGOZm3TOaR3HCsikuVaO6HrteVXt+jv0Y1PXs8Pk6w+pnxhJspO
	 +a7Zq/6vNXlHHBAO/pVcYyPWYNyQR/r31dLAh62udOWGuuhIv849i9gkkfVxCVkeIbVEs
	 PR7GWyS4/XO2zxZmDxW1e+Z29OZZGZvFHChzNCmIBTm/S6rxdIW99JXJgeHPBf0rPyhNF
	 pK615rclEX/CP59N1Wc9pLiLla7NnCGuSuzZV+2l885OMMpuWIhq28xp0cug/Bk661g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
	b=vXKFtVFQGS0sw2okuyDyASl4f8fZ1fkG6tazy+AlX1eIdU40C8/i8xrVBCzQ90pFMFKG
	 VfRTwK8yuywKGmqiwDgiJy4rsjRMep+xKJ7z2vZ2zFWODu+Kl3LuicrKHLkPrljD7qhxF
	 oWjKKvPQGmbNQaT/Z+ZfNv54dtaexwsP//xXk+80xqJ0oE0c/MljXXhU6M/yf7uzSRCnY
	 FAN9gyxgLvI9aOUdEs16lgXwrGQ6x45Mq6qZFcgn1NbczZd5Hk5EX7tv0cg9UXi3pSA8G
	 QFi2PNdbxuc4pohjdShUMT3JmHrsaQ634AwZ5ryuAkd0gkWGfYJH2EiBdRjK329kNfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jnA0nvb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BA3606A330
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 13:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3BA3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jnA0nvb
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c34ba1de84so416570e87.0
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 05:01:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796302892; cv=none;
        d=google.com; s=arc-20260327;
        b=dODE+JTSZXb18yeNi0QRt8vhDjvbguKsG8jkRslNaa10LsZwTNvUIkGr8v+eGrTFtX
         byiBJY84cy5Y1euAePhjXek8pDLCQBI1JetVzSPkRv97wP2yrR/pPJwHQ4s7yFZZFqPB
         kZLj219DHKjLTjZlbwlet/doHn1ojBAilMTWAXYDe/0sW/qlx1dfuvWVbVhBoUcdocdm
         QDYY4fmC97WL18MOelmSSfCCbYmcX8wbqETLWdsmFndhRN+Hj7L2GX8HsKmcbr+3KwiW
         6eWnhiqgzWa60jnfqcpmsCXpExH+qQSd/kLfeDZsi7Lh89dupaRuwnsMdjeYcR78m+0K
         k00g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        fh=gJj2ex2Qa2BCpjzxPtnoKbIXq5QnSEqTFiGNCcInZfA=;
        b=cJhZIkZWZEyrVZGw4fjV/db6eI/IC0D8duEhVdH90mwWLM/1w+kgv3ZgBlkeoHZ0z1
         /pSpiFdA02zdCc//naW881KwZZD8hMQFzFb+boQVnItBa+X5YdzsnMvIoMy010H3oTr5
         NiC155F4AKh270ercvazk/+ArJgnfr7hA/tjKAGbBHjHlnrXyxgN/8VSS8sJAdrvBC3s
         75RB/rUx3uApEO+f1KA/Ug2OOQY31tfGAGJNXXNaOfM6OqdV9D8ffTyfCBo+skUQFENR
         z91oixpnRQqKa9hoz6xHXrEa5gwsNzAyaPRymFHu9Yboc1W/Zsi3rYJHiYC07uQX/2Pv
         mI5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302892; x=1796907692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        b=0jnA0nvbAyYZMN7YOpaKI0DcEnqhGyJfR2Uc1pScPfsUZ1NJgyY+AMsM8AtG1goL3E
         73aE5W090M0ckGQbWt0PIDPX3q4/KqXXh9kCrOMx9O9gnToSugrMDymCmVZiQGQhnWzi
         cJo7TrJ3yY5d+4NV6wCSBdslsQREFxXzz0uh5ayE9u7fAV85WpyBGbdYVAaMrRSyis97
         abLowD1zG+JsJMQV4Kv2B23z1iR10Ehs3Vve3YDpSjqoGHROk0Qfk5tob8ZV4D67HlWh
         tLXsdqpLrPBV7EhDZ0EzNZj90JK556iM/3tZ0B90vogLBePA2XcyaXFTmNo3UfkNXLGa
         2Hxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302892; x=1796907692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        b=jGsPRWkei8Odl3LI7LQl+TRbZSIn3O4NgH42sw/gC7Z+5q99e7H8mgX2kRjfmeBwEi
         6mtwFv94cMpbFG/iSVhkmUNF8CsK8ZbzTL/SS7wOeX+VPT7SbSHMxOdsdI6sewNpDffA
         i5lophLyiMCABgVgkDr+7zp+gqHo2XcN/Wah10FUGGTEx8ovvKAwxywTMTVA8cOBgprW
         SPLm5S2SvZucsM4NQwb/V3KOZyxzgi0sCzf3xkfsDyN0i5Z4oJMtDi8JfYKNF9kalN3L
         x6yCtE/mMcJvtJ9SYgh7TV96cfczNYdkENO2T1TPn3AqwvVD04oGeOqK/ofa8vEIxE1K
         Dg8w==
X-Forwarded-Encrypted: i=1; AL+hErE5lzHXTWfYTFhiOf9nIGYkwqJoU1WTt29raDpvOETBE9galV7aLkEQwE8xxgn4ixuTpHa3PUrD/+ysaoq7Og==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Tvutcs/keOcKWG7Fnl8+CIP3t6vUVuKprqwnki7yDIco606fV
	XOY5e7NJ4xf5VrZyMoczc2al4UFR1c4JlH3YN5/umnBfKMZybZ7MDGh77An35iRvch5qOmyF9Ed
	CrKc6JaSsV02H7MYX9pNq5xF6E+YWMYA=
X-Gm-Gg: AZFdTZchW8DKrQo8pVS1UQvZ47M4xYPAe7sz8yqjJT1l60WBPezxOl2W9YFcsB9T+Uj
	+qookDDfSWNK7bs2Q75yCrpdzy5W3oP6ZCCs9Eu2qPXviKjEa+x0YUvFEsBAIk71gKaj/pXqPWA
	hwwWw2l4CIpiDxvSjMPDe5kKRng4CTelH3lyd4wHOb9c6jNvRBwSq5N/lCqXeE7xri9UwDgJq7z
	IAsjTA62Hrf6vJgrpI44q7prw4Xf4R1XcX0pUXcbx6JvphtxzO4dqQtn2oyZLynFQ9C7J14ok3s
	jwzKRWzR27a3mTgLYZ8xnaqgmlglIj5U36i3WfAId/kMnlkNtjuCQmNcUr+xeeKkQHvcfcIVgwf
	hz1lLrQot0Mgdoj/Jc3v+xqDtHpbmcBdVJQmE7lURBK+e+pSJW12PxefwmHChrLRePM/zyMJWfh
	/+CcU3uw5EZOogOyKpFEI6Ax4x6Hp2iozICETXaQvJqlfJ2RDqKpIu5hp8OMiVfonfXDIf6+koX
	Ic3zNyprAPZOTpRj2OwKjKz02AJclQ1jgzCKAR3jT8As+FRcdyC8Li00jVR008onQkToxJvWLKI
	nIniJb168vCqlYoGwQ==
X-Received: by 2002:a05:6512:3d1e:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c37b6a6b4dmr839807e87.6.1796302891605; Thu, 03 Dec 2026
 05:01:31 -0800 (PST)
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
 <axFf0BwAZAcU1mai@ashevche-desk.local>
In-Reply-To: <axFf0BwAZAcU1mai@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 14:01:19 +0100
X-Gm-Features: Aa3M54q_sj6JO2-9m45sWlfKrhTRMXHvr23DR3B99N1Kn_q1Bcl_Qjf2KouNbvE
Message-ID: <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 1:26=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> I don't. To me odd Link tags give no such a connection you have.
> As an independent reader I can't see it at all.

The connection between Reported-by and Closes/Link is documented -- in
fact, it is a "should", not just a suggestion:

  The tag should be
  followed by a Closes: tag pointing to the report, unless the report is no=
t
  available on the web. The Link: tag can be used instead of Closes:
if the patch
  fixes a part of the issue(s) being reported.

The Suggested-by one isn't documented -- we could add that explicitly
to clarify; I am happy to send a patch for that one.

Please note that the "followed" implies the order of tags is
important, which is why I was saying they should be swapped in the
case of this patch so that they are not "unreferred" anymore, as you
say.

> Doesn't matter. Link tag is often added by `b4` in order to find the mail=
 in
> the archives. That kind of Link is unreferred (as it refers to the messag=
e
> itself) and I understand all of those as this one. Which becomes especial=
ly
> confusing when there are more than a single odd Link tag...

As Mark says, those links that Linus was complaining about should use
msgid (that was the agreement that was reached), which already
disambiguates.

> Strange. If you, for example, create a patch based on my mail and add my
> Suggestion it's kinda common sense that I may or may not Ack this, right?
> So, unacknowledged Suggested-by:s are meaningless.

No, the point of the tag is to give credit to the suggester, not to
make the suggester a gatekeeper of that change or to force them to
review (if that is what you mean). And nobody should blame a suggester
if someone implemented it wrongly or if they misunderstood the idea...

That is why "unacknowledged Suggested-by:s" are useful (and common) --
it is to give credit so that people will send more ideas:

  A Suggested-by: tag indicates that the patch idea is suggested by the per=
son
  named and ensures credit to the person for the idea: if we diligently cre=
dit
  our idea reporters, they will, hopefully, be inspired to help us again in=
 the
  future. Note, this is one of only three tags you might be able to use wit=
hout
  explicit permission of the person named (see 'Tagging people requires
  permission' below for details).

For instance, I give plenty of suggestions in the list, and I don't
expect people (maintainers or authors) to wait on me to use them -- at
all.

There are plenty of commits in the log with such tags...

I hope that clarifies.

Cheers,
Miguel
