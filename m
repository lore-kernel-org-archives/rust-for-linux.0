Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122379;
	b=pMW+uDFLGqg1RLcWxnTsRA16vN3gSkE6bYbhDUBIDQnRDNFe3KHbSvqz2Y4erAatR7IT
	 Z1pJnRwtWHKKvMroCIGzZzETrFSwhefTuXlIJLV1Xxsr4M7+57S4LuZhjDqDH1Xnb1dqi
	 kUIvWgO8daD0tx4dQKgz1IiXaLFv2BKIZC2xdN3xqqRHCy/r8qO6SrI2wukF8lXdFE9YY
	 6h9ryreC4a9yqfazNJyrsWjx6NHF3J2ciNcJpGtDpyRZ76YHeS4K1Q3LVB9iITCi5Bupj
	 IZBtnsasvrp0MgwKhGjHMtCzc7wNNRtBbqpfda5Ckgq/ek0XNi6rjDy4AY3TNy2KJig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wIl5nwBHduJpqQNx0ndeQscohUyqOARINjvdO7bncnk=;
	b=hFjX5o357SSnuZTHcw0LOY/QlvQ+qzVFyxFdfkOdHajDuSp2n9e0+f01KgSqzXv6NHDJ
	 K7eo6NMZSLilKtS+Veem2NsUkFAsvhZ9b9gRKTRbC6BB7oIlSPhzzh0BwT89KgH6ParY9
	 tAIV2X+wnMp4uQ0nrw9IjDQURe+pxYdv/O7b/y0zMUZ0c1FsNNKGKl1GzQSpe10u5OGzs
	 R1EIM0NBGN3CWrvXQGAItsEMAteVcHZEPDxXWmQwLgBu+l2UZHccdIrrOrN+Nwu92qFNr
	 F6GcGEPGFxaAuKIn+b0BlFvzMCwBkijvpQqrtcOzGmXtHMBz6o+mjsXEnzkzWrMfzRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LiBec/th";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0BE606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 10:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LiBec/th
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c0ea47f5b8so1327305e87.3
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 02:52:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122378; cv=none;
        d=google.com; s=arc-20260327;
        b=DZd64MG+zGLjF4+7lniXMKf3yHlSUI9ZqzX0BiH5waGKOJKBpSm9fNzgKRMfueMrkb
         zULHGDNaSZBuYlYUlc/PHNorZnGXxZZmSkpY6otQTACCE2TZgxEJl5EYDo1xNJHqaXVr
         0fCJW93EwTSrVo9HPiKZzcBMTJambIslgLPnCXLT6fHE/eWYX7OO53dMci/eaUM2Kfh8
         stR5dv/yj2wc/KGSNVcVXWX8Bdxnr8gQVGoEx8/E8vvxZybGi3PSibR01Ids/KkksBxN
         GXjYRP2aqh9Yzw1ovKbD2Qhr1xU41Fk3rPHoleiBwoh8gp1ML+mICIdDV6X9GGEvnrbj
         l7SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wIl5nwBHduJpqQNx0ndeQscohUyqOARINjvdO7bncnk=;
        fh=C9HrrUCJHHWp1L5X2Gk2yYFHk6qNJcfqPrtmU4WoyPA=;
        b=n70VYNSXIz0uW6BRW/7u3vjbp82hPKZBVte/pc7cXNrcEfn9zsUiFwIJq8mUoGiLaO
         Xm+1ubpMDjXBN7hk7KkUljB3Nbd+Ls8+drFMIfxa5fck0wcIL3IQGeYth2cBQPq7einI
         pJCVJ+4/tgLYPP4rBeoXG5EVLw44XuJ8XoDFm5TaNDKkSCYub575c4dOn54muXxpJFcy
         /lVNiJOdKcxfF9izRs4dzrRcbonRT54CuutP30wz1o3uPigjMxkHZCBZJ94NULbQm+Z6
         qcGfeRLe4DnW5T7IDt/iy1DP6ApdSjUVfPk8/NIN3GnQ9DDGFN+2PCtrz7p4bR6S7EWr
         NrVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122378; x=1796727178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIl5nwBHduJpqQNx0ndeQscohUyqOARINjvdO7bncnk=;
        b=LiBec/thA5aVsQKFBbphn7Iw+PoxTyn8WYt8RIilcf1O8YWCkk3bWs4RyWc/XwcjPM
         K30RAgz0lED1ScF74l7NWnOllT4F6WD28FuzZjyREcAPTKhAX9ZxcTuggDu3PP2EFm5/
         qS46bBwqOTB5WgCKh15uI6aXvUsRQuMAlaxQTbMHdoryAv5BqoaWBCPEIiljGa9JGIwF
         D9hMd6508EX4jTGxrn8sbtHWYl4RIo0UTtT6MiSxjOKkE2fm8z4+9fQZo60KIsDh313F
         Ikz/mt2muywHr6WoieXxfIw66ufltliS+azRgWdPzcuy4Q4MsJ4citaiHdFIcOARnEBD
         gANQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122378; x=1796727178;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIl5nwBHduJpqQNx0ndeQscohUyqOARINjvdO7bncnk=;
        b=uqCw0UGECbiUHI/0Jp8j15eBerHVubYkmWZGwOAWh3foG4NN8bILT/9EPWJHhL6+jd
         Y3PElAtXoVlw2u86oULjvR+lmunCc7KN+jVUGbpwTuOAxETD4f2DnvsRHva8D9u89p5U
         lUT85LeeIAxSdfSgbKkHawpFr1z+P+CQy4PSSWcLFXD6l1TTRfn52rfQ3b/x6c8XzLRm
         ekZD59Efa+rviQ1u41ZBrNNiIfeMo061Lfinv3vfw/1TY6cqUM2GWpYaKCyISUhgnEU1
         +xba3rCxrzWHeAXCSKl4JYidi1m/acx38GVZi9h29MPuHjBdENQaatl0PL1k1zKCeJ1V
         KZ1Q==
X-Forwarded-Encrypted: i=1; AL+hErEJd1q72lS2DTDmQ79eDaD2+p1PRR6TYSJLC28bB56t9d8ZSl0FZBWnefcxl9jcACwz9da5UkidDq7aXLjGiA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/2jcqLatHLSNbD5f9nw2RbZSWd7KdslVIy/jbRjBXzzmdbaDBr
	z7SQgVMJ61EwVFcOKuLoKG6msN/J+k2CoUxGHvc8yNgtogOzgtxRRf2Hf9Xt9s/O5pieripzjDe
	hZynPCP1C96FJo9TlN2cOB5y0ZpFBNJM=
X-Gm-Gg: AZFdTZeMz6rP4027Tl/+z1UyVL6QgBsbterWNJyL1dzdGr1+WIXwUZgk+ra+JTZS5+0
	yUgTeaG9xH0SkT5GAMh60+AVpHBmli3abtTvb4hVLRwejQBMWsFNNMQv5DkHU2hxDsMZuKHqImK
	SXLAqUPZf6fzH1r/N5e19ZXgzJuPYt7ZncxSinuAK3JahVHtjNR0cf3dTEfTxlDuTZWKGQT7BqI
	VRQ3QEG+GTSmIH5QwQxRgJLWJsSPhYL3bz2nkbsVIHWax6KCiR/6AS5cu4mzjxXrbkSWRobHrew
	0BMZJF9Zws5JRN4Wd3F9NNpHaj14vJCdVujS2JBoMnXJVs3wthmDQk0PTnV1f/D59jTcxQZMgNl
	bxN4TkfIZG7cQfFIOupacUcLWKwfPXBneDa+17QqKCAGBX0B3+N1B1qc5+OlY4BsL7SL0V0lAhW
	OhPnBY1mmOrk6dAvifZqAm7YDwFx6OfmEdpGkxL/kyg7AU8rSZgwz5ZbrVfCGxhelhMIqfDfJdH
	BfaZRTdTfx2ufCyGWjh5UGYaJXtmIF8xLgDse7VB5lwrSa0lUnASvUFEZ98iGKF409hs4IC
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c1bc76a33fmr14056108e87.2.1796122377620; Tue, 01 Dec 2026
 02:52:57 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <Mf9TNvNPTgERimoWnx-HXvSDdGaI4X1aH9iSG6qeVNn70w9dd_u0rKrIaSqNi8YN3O__uOmCDl8AWxrgV65JEg==@protonmail.internalid>
 <179610727734.137620.3884652165779521586@gmail.com> <87mrqps4a2.fsf@t14s.mail-host-address-is-not-set>
In-Reply-To: <87mrqps4a2.fsf@t14s.mail-host-address-is-not-set>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 11:52:45 +0100
X-Gm-Features: Aa3M54qYnfzNUCv3z8YvSVkSJGwRCGNSzN_qjeJc6UCcx6c2B7ht9aUYfp0ha3U
Message-ID: <CANiq72k4ch4=wdpvuYfzE3-AhtH5YNngCg488-_Nf3Z=H8GVRg@mail.gmail.com>
Subject: Re: [PATCH] rust: time: keep Instant invariant when
 adding/subtracting Delta
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Franklin-Qi <yusq77@gmail.com>, Lyude Paul <lyude@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	Boqun Feng <boqun@kernel.org>, Danilo Krummrich <dakr@kernel.org>, rust-for-linux@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Georgios Androutsopoulos <georgeandrout13@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:36=E2=80=AFAM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> I agree that allowing the invariant to be broken is wrong, but could you
> elaborate pros/cons wrt. clamping instead of panicking here?

+1, the key here is that discussion, which started in the issue.

> We could also consider panic if overflow checks enabled and clamp + warn
> if not. But this may be too confusing?

I think that also makes sense -- it is essentially what we do with EB
but under `OVERFLOW_CHECKS` instead of the other one.

That assumes we are OK with panicking here under a default
configuration, but that is already the case before this patch...

Cheers,
Miguel
