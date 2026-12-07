Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663483;
	b=CD/BoaUoql4BqkE7QFbMPr9f8CLHp12Ar8ayaxAmHAPctEZ9yLkafZI002LZUKNUS4if
	 dxU6mMN0HP8KpY91vK/hY0UROZ0xRliqQSMB8qDuOkeK5h+8uXomyz+bNM+sCghK5mSYw
	 a95M5BUGSPcTQXthj8iBFZ6sI92XM+aBbapMH1Sc6ypUhdohryREXtueAIpK/z3n48+NR
	 8j2sEK4aUcZd0lZSz+wth9hlMuqk1jmezSNj5LcQuJ2Z+emYnD5Qx9nmBIV7/aNTmHSAG
	 45XZbK2ped3A6JnP7gKuL8SMxTNLJOKjEEf9m9tVuTNIhEZpejRwAZpjjrlQJ53NdFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6j7CbHjJAyUVze82n7sA6atA8LBbe0+8yfWVLZGd5M8=;
	b=zeZUuRqcYvx6KFpFIEV5LF7RFrIQTB0YLQO63WsqKhXPtdM5eA4dFlMxeOLD41Kx3e/v
	 u9RzZibe2eXAbVnyiIazAkUl986FG7JLicxtQ+strRt+NWPrvnUMMKuxuF9OsrlVBmad1
	 O1Ygq4MmrGFMYeYmzteQPzxMgVwx580imOudG0wcw+AQvU3AvJj/sr3lPq+XVHGP1j6In
	 oc3yZB5UP4iyTU3pjaUynQ3IneEc6Q8z58UqCEXdVMaiT9VLo9CFmu7/5DHJB5kHnFGp+
	 w2i8kGs7BFPvIvzoVZUBSD/3gmHGtPZocJQWD+PuU7qXd1boBtbfhq9US3u7eN22W/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cr6eFG7u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0425D606A321
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 17:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0425D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cr6eFG7u
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b025eca586so1163191fa.1
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 09:11:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796663481; cv=none;
        d=google.com; s=arc-20260327;
        b=Lb5blBeKnA6/9FPeBia+zeFe5/4rXTXGsQeEja0en8cIoQ/eJ98b79uOHJiFUjS+Ru
         2mbuFqUd/dt4y1XGtcozgjUxh5sPXHmQFzU7ajTZxqPAcwZc3ZIAYKF/AsvL6/9qlkpf
         mPw8ZEVFChP4l5HaMJPVjMUtPQkjX4UDt9Yql7u18XzBsK+bqNzd2sRts4CQM6sPs5J6
         pdG2/x356jbmqXz0Qmias4dIK/v7BqonltCWgwCU+sbThELmwjCc2O5F6R3na6sKIR8b
         nsrGAGbeogMgNPR5POTkZ44kRhamk1I6B/1/NK7mji5iijWAyI9y0+kxtBHKCBqD6iaO
         hSBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6j7CbHjJAyUVze82n7sA6atA8LBbe0+8yfWVLZGd5M8=;
        fh=nBpuB1XTXl57PzyNTuj0uZdZYkxKjvDM19YKlEXbINg=;
        b=eJ62EHf4Cl7f/Oa7pMy9/GID38plYjSaJAGfM27uHkma2A/mH0TwQJ8yh/F7siU8w2
         +oOw2vs4qoTf9ECvLVVLSckp9gHl2NOpVgDbSLRCko6A/YCUg9Q7jJ4JzkuEPfR4Gvyt
         4BhUATf+WdaovJ9dohvrZuxvWb5O0aPKl4DK6lrInyifVA1AyrAFogO8YIlslblxbFKP
         tESDc3AwfM+AmPDPwxbVsRUE5EFl6ZYbPO6zbDq3f+Ng0yByBHmxtT16auP9vCGbgXzK
         LQv/+JMzM0LrvKix7SkrcMegFHQi9j55o3ZbKgHV4O+29isHHFNS59T8NB4KqoC/YI6z
         m5Nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663481; x=1797268281; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6j7CbHjJAyUVze82n7sA6atA8LBbe0+8yfWVLZGd5M8=;
        b=Cr6eFG7uk2L0Yq6R04k+DuCvdrrcXpSLSW13cRDmNEkF+85T+YyP6Qt1dvF8VX9plM
         Q0u6Qxha0xQhoEw1su0W8y4oTWyLtGTrhL8Fn1+4SwTpmfBIZ8VghW44yUh9e0RBR3rQ
         oCo8UjBrB5CD/6QRq7V/5LhgH1ILs3bC2YeJoocYW/kevaIZa4Tthrlj8+3XLoX3Njvo
         ZpVkElhs7XI8keWVn/41WEMhXIfAQpbHCwA3cMSvyF/Tvif9+KGET4mE92xCdOBtkgOK
         WirvW9Oofs9EO16/oTLkguiKCEmk72Wxp6slxnbcjshr4kxVobsuz9wzPFUrHki7KCwc
         eOiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663481; x=1797268281;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6j7CbHjJAyUVze82n7sA6atA8LBbe0+8yfWVLZGd5M8=;
        b=wFQjzXKmdv/nFKW5BuKUZ+yMkTm3iWfn4P8WHsrmhqk9rn9jWT7BbWvxvf8AeslCz8
         8TyUKId/2suP/mpaBJBqtydCGSbWYArpEjXmf4q63xJbpF2nY7vhhPHxONanPyBFO76w
         CZp2Sz++49QRbTUd/0KwjBYtVBu3RRMOCQoNcF+iAg+QWhc2gq9gT5jRWMhW9vgFwZuR
         I0xX3eOnl+wuuZhOPE3BQtPNvYHxV0YjPC6dw9x+YW0ewobfKMCeT5QCeB5E/RIZJOYy
         U8PsCHAiRV4SmQeGq4FLfq2vbtGG3PwkTfQs1pS6ajwfnJ37JEBLSc2gmxUu5h+xpn9m
         IGNg==
X-Forwarded-Encrypted: i=1; AL+hErH/I3fNsAFIe8okpROnYSOEBWUdLUm/VzVhVYbJdsncug2fb60ZJqKrkBkfynH0wg1ok+oyohY22yrwRyqa0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ87X747951zA8PPcnE+4N3E8ACUEv5FX2QphQFkbrwfk+/Hrw
	8dETb88H54WKt+nUZ7GwSs6ibEWHxz/ccTDfK7MDKoINKBFkLEEmtrQiDbE9Zi5xmNOMHNhH80M
	+9Vm22tE4GsqWs4qE5uRoJtA/Ulpm8Zk=
X-Gm-Gg: AZFdTZfWWARmCjuSwfClu9P5+1ZxMkomuizsDXVUxYXoogdp6W+2dOs2npNiz03zgPO
	Aa0GZeNxpXmFs4myjl0JlVBV7bb9T2Mf1UfohQjC7qlimqfYg47MNGisj5vAZtnGzN5RTdL+ADJ
	XrLpzrJoLKI6V9qxdSdRj4ccSmOSh/2cpehVxiSIFQkGmnxkakLW2am6gQZS0Otl73+tc6QPMR+
	+ujBm9ApyNimRA7pBjvcd4OKP/qEUc/U+tuR658k27xl3dA6fdRpunqSWuj1PNEHDC/KoC2BoP0
	uNggRNqOLa1E5p5X5aRIugo7jDYB5n7UWyRmJQTsUtevOnBxrv6pyhAwvJcyffiwKxjGLm95tQx
	1n82O6LOJZ7H/+Px+WHjjljEDK7vNK9WLkGh/zyEGhveh34nRmBIrUD9ntaCoFdUoBhTdO0Bont
	EIzJsk3Fz4WXo+e8Ikqum/b7KZYkTol9B6tqpOZ0A8mc/UOsGjn//Gxlut/ZvbG5jJ9pdKO36po
	M4SPxw69cTbbncoldGhWT4YwHh8gxNB2he/7NJCrbxgBZNzsChEiFgNiG/G41yXtinbrYwB
X-Received: by 2002:a05:6512:3e0e:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c38ba44936mr2639553e87.2.1796663481084; Mon, 07 Dec 2026
 09:11:21 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-emailbox-review-0007-v1-1-c2c2e1ee8118@gmail.com>
In-Reply-To: <20261207-emailbox-review-0007-v1-1-c2c2e1ee8118@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 7 Dec 2026 18:11:09 +0100
X-Gm-Features: Aa3M54p65v63uArtIpgbxQ5hRqT0jI8ZFlInTfjAPyxIHMQSvIHvqdnxtSAni8Q
Message-ID: <CANiq72ne-P50G6avBYjiU+q52SVhfffYcG0CNK40mPwcB+E-sQ@mail.gmail.com>
Subject: Re: [PATCH] rust: configfs: set the module owner of attributes
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Andreas Hindborg <a.hindborg@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	rust-for-linux@vger.kernel.org, llvm@lists.linux.dev, 
	Breno Leitao <leitao@debian.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 2:47=E2=80=AFPM Shengqiang Zeng <poilandgginchi@gmai=
l.com> wrote:
>
> Fixes: 446cafc295bf ("rust: configfs: introduce rust support for configfs=
")

Should this be backported? Would it need prerequisites?

> Local patch ID: 0007

Hmm... Should this be here? (I am replying to this email mainly
because I noticed this line, which seems out of the ordinary... :)

> Reviewed the error paths, revised the code and commit messages, and
> ran local validation.
>
> Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
> CLIPPY=3D1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
> module-unload behaviour have not been tested on a running kernel.

Build-testing is of course fine, and it is always expected. But for
something that changes behavior, one should run it before/after the
patch to verify it does fix the issue (and in many cases that allows
you to e.g. copy into the commit message the errors/logs that get
triggered before the fix etc.).

(Of course, sometimes there may be reasons why that cannot be done,
which is good to mention, e.g. one doesn't have the real hardware and
there is no easy-to-setup emulation available.)

Thanks!

Cheers,
Miguel
