Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798531295;
	b=dzpMr6fQPsbaZ7zISv1mDtkHVGjWjpduy4M0Y7bqgHVAMkEJXDDJLef73R2la7uJw4np
	 qhZobTidccx/gB1VFnMh59HFgzyT+wBAXJYMbGCJOgn65m/GS8zpk2SEuncEci37OgdBV
	 BmXgk4qnN2AvkKAPHInAL2UdOJBl8yV86va3nK/QIsFQBzVbwso+1O2UtS/kxDtXcm4SD
	 N3BTo0ZQ+am9/QmVeaxuqfMo6IlM3XhdVOUhpBsZhTBzhcWBQw90lhfcE9BEU8tRjvLdz
	 qRb2SQ3W7PB0UP9YpY3XiDMmuJK6VOIREz/S0ZWiEgYGC9Fi0fwwl8nSK4WMWqeD5jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
	b=01r7Tw1BCpecXH/aYmTniDyZ9AAzPSPUwk6NqYo9T+mBTQIBbT2gyGNuKdQ4STR9mu/5
	 srHJ+2GRPBnUaf/GGqtGs4k81QA1YW+o/8jyPdhExgAjI4dEVmcg/WNyea/j3VbQl/+mS
	 qezYKFRQzjEKlg5w/U0jf0nqH8LbEtKV5RCHIuvcuCGSUTb9ZyFBCe78gC25WafxtKWeK
	 q2YZPq5D0Im0R7tD2PBgXS2ArTsvCrsLXI9UPE5Gq6+WPBrhNBx6g4Wv0IsIyvTo+Y41m
	 cfsqwA3L0EjdixONXxWCEf2s1Rf+Y07p4bAZJh/ggBf7e1KWw9tbs8LMBbs+8XFbBkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pB/kI0R3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E29D606A330
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 08:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E29D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pB/kI0R3
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7db7f87b82aso1595030137.0
        for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 00:01:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798531294; cv=none;
        d=google.com; s=arc-20260327;
        b=BpXSzlrbnApokBBMuY5UNwwe4MxhIhnJbvIMb/D3WuIjtNFkVs8NJIekHB8vrcU8Pw
         QrCosB6hH9NlZWUTfgUSkkkQcNw8CPDXAgfUDDvay63dbFaYOwtldu1BY18RWFLA7/x0
         1akl6CcPkbmyRQJ0toMgCA5dDKqlrzNPq4jNmxVU9K1K2AVft367W97O8AhNjUFnQKDZ
         1e0tZHPSgn+MBLHE/pAlZaJ0iS+RnHkmivXYPlgpzRVVQV/JZElK45PPhc7NmZL9mP5Q
         yn5vCVTJusIKKoCEdBj3SlDu/geCsD+K2eRkAKWLpZp2oIVmWu3wC32nv7ma3rCalwR4
         CdtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
        fh=l6bnzQv+bIfitEVGO4v51DRKVoS2lY+FL88GhnfIjJk=;
        b=WU2q54Q8y/Nwm/vpmrddmKaTC/ngRQgwgglK0uaWd1kY/w3Z9185fZlB6ZlcCPaadu
         zzwWu3/ypV1rXGGysc1poW7jRUYl62J+5Lz++CNFdCLA3u2r4iaDPvTxkQ4K27frxJm7
         7EQrNQNCUOcR5BhEm8yG/sRmw7HgBKdpE7QHEZBDgL8TiMLNnT4LhkTUFd+n8Hh7UfuZ
         +VmK+qspYEMjDuY4K4mNizPP37vpmpTgiECTCLPX0/JNhABEULoEUkU/CQFK2kVy8Lta
         MczQhXWUG13omrRWSL6hM9j5/z2X+M8Rul2Q37YQZeK5x46nP+fetYO7p+x6gSzGURZO
         NpYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798531294; x=1799136094; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
        b=pB/kI0R3ks7KupS8xDbn04moV7OeVNrheSuY0XmCZ22plLxkpRhTJHVXEiLi3yVyxP
         sdmmDHgoLQlcduYkxIXX4H/2qHyfuzhtlYaSzUx7D8PqkdPFZxu+4bw3DhLxfFrj/F5O
         X+7ft+QaFVJMsh0vF6M1CpNOjNQMU5mYSJNwTcqDFLJK3x4AgsRjToo9a0x1hLpfYpAz
         5/8DC//SeEKuMQwJ7i9BP2OeJ/P7TJzxdfjKOLYWcO3mJt2mD+5IOycoGfRk/V8H/bbX
         7S+4yBrRvTHsqvvKIDUFCSYvTbKrxV2AXatjGxUCqUiWcF1caj2sk1gmE11mDgZTknty
         K11A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531294; x=1799136094;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
        b=Jv0nCRrNB7wxey5jtr6XwuICAB8vdkiEEeddS5Ua+6qOqwZ2uvrNAR34FJ9OJfLr9p
         zP331ydkbyq8u80iuKesep0s/vcsVBVCggzpl18+zTgTfp60Spso2hVDSwy8bLgzpi8Q
         qClLAzL1TKeC08t6qrUuHbSPM5MjFQogOIULoeXrovnugiUfceaJ5lmxGkhfIov1340g
         EqtN6zl9ea5TdpCmY0qx1YlKc8FF4f787NLYKMPDkvwQD1Id/ZMLbia1yosUvrDN7GH3
         LBtD9GMgEEc6ykAO+pfnui1UEZHhB24JfXaZdS442MmoH0cdCQvTmSTkbBcyW+8LDJIB
         U1Lw==
X-Forwarded-Encrypted: i=1; AL+hErEJv1I6YyV1QWBcBj3A/ZGM9NIIp+cdk8LGspQwKGnyhYJTTBCF6qu4RKP78yq+3XE8xvEDfjvZz4WU+/XzUg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlBvThmKRNCln2ZCZaAA/d8iE4a9OyBZH5m+SDJfLNm6SNaa1z
	YiKKa/G9nZ6PLXJhxBD5epQ3Qcy99SsxPcD/kNFxbJlbKUVUSm4E9RYum8E/biUAeR0pAFavJk1
	6m4uqumJzBYOKf9MQLTabPeHX0HJfEkA=
X-Gm-Gg: AZFdTZc6jlgFOtwZtjZ0rWPZveUUTK6YN3oK9BHbp/B9npsbbVoQ1oFzq+gmW2xgrLX
	1lYiRVT/tHQhMpFyk5qos1nEKGvYtT6ttDxx7tmbD30UjSuXAOP3YEjmPcUbSVY8yxU/zmRmcHi
	GkEMxiksEcZ5q1k1CKOQT+gGCDdeODXlgrgLmbHBT3dFszDg49vF53ZoYpUNpNL4O57TEo9s9Ym
	jBSFAVF3zy/jSG9D3+yxqgLuALVmEDSHiYMfxUqH/eLkMvgMg1knv1D8Mkgi4xdBRU/iehSYTRb
	5RT7IJvkAn+gzAdLkgOk/goB4eB0r6BnjQPBeGioY9QrMxddeA9r1EGj2zK5WMqxU3jcxPdGLDM
	DAPHuyyRW/28Z3OaeoyeiE4ZiQJpEomsh+7Q9n20va0uhExDWY+bJPxhoCqLZXRV1IsJCoCOifE
	njpFX8bqPt0qURudz8SX7GsHT6ZnjGOqanXTmvjIsBv9PAEYuOOrxnl6fo47usy0UsAv6FR5sak
	wugaSS+fEvpoKUI1FSokwUmYg==
X-Received: by 2002:a05:6102:5112:b0:7be:37d8:1567 with SMTP id
 ada2fe7eead31-7ddbffe557bmr5624591137.10.1798531294144; Tue, 29 Dec 2026
 00:01:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 00:01:32 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 08:01:30 +0000
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 29 Dec 2026 00:01:14 -0800
In-Reply-To: <f87d7267-8bcd-409f-aba2-53ecbb8355df@suse.com>
References: <20261123-rust-helper-namespace-v3-1-b83e2923324b@gmail.com> <f87d7267-8bcd-409f-aba2-53ecbb8355df@suse.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Tue, 29 Dec 2026 00:01:32 -0800
X-Gm-Features: Aa3M54rZj2w7EjiViWnWnUYrTbrgPzzbcIPwe2doaSOuyObPzQJ7qyPcvQFHTtY
Message-ID: <CAKHwh-HAbyM9TFbYS+nVp-Hj_8DrvTu1eac2S8h0WmMKjLhmbw@mail.gmail.com>
Subject: Re: [PATCH v3] rust: put C helper exports in a dedicated namespace
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	rust-for-linux@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Wedson Almeida Filho <wedsonaf@gmail.com>, Giuliano Procida <gprocida@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Petr,

On Tue, Dec 22, 2026 at 11:13:58AM +0100, Petr Pavlu wrote:
> Is that of practical concern? If so, should the logic also somehow
> distinguish C and Rust objects in mixed-source modules?

I couldn't find any in-tree C modules calling these helpers. In my
v3 test, modpost rejected a C-only module for missing the RUST_HELPERS
import. Linking in two Rust functions that just returned zero was
enough to get the automatic import. Both helper calls still came from C.

I don't think it's worth tracking individual callers. Matching on the
namespace alone would also lose the diagnostic for C-only modules.

For v4 I'd drop the marker and the modpost changes, and use v2's
imports on top of Giuliano's assembly conversion. With out-of-line
helpers, module! would supply the import for loadable Rust modules.
The only manual import I needed was in kasan_test, where the C file
provides the module metadata.

Miguel, Petr, would that work for you?

Thanks,
Peder
