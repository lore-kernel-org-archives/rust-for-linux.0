Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796218324;
	b=bNF6uKXOppjkfeqcqeK0SyqbmGR6gZx6hT/Uk3KIJjNJOZnLxyS6WE9RyyM2MPojDnuL
	 oiw3GhDygeqMCJoUKNuY6KkdIStjq1dw6rHxUVj5yj8Q4UFyVUEb8JjGEveTW57IEZCO+
	 ew9PYIGRst3yaY5vEdcyi0XbOwwvYQgluLt9zrnmrRBQUyj6Q2Pzux2A107Tacv3daOmm
	 qVlmQq4RE+wORAkHNTutBVy+vSEhZpLC4OYlv33ksXRamkrI191wx8Xb3BgAV4pjd0s3C
	 xIcLc9IyNMC3Q3EHzO2W8pQCXX/vq67JCMoybu63hnOPpU8OcWGuWNg9XVCDe8T0iow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=114ZBg5wfzejVYYB3lRK/7r354smpvb5iR0kfdArEgE=;
	b=VemxrznE9Il2XbteC8tz17ZyN08icIQiUadufVe5gbVZf+mI9ieglpZv3qjLOVkWR+Ri
	 27+1qvFzSGKFfQ2PdJ4kfVvYGsGA0IZTyzl1w8AzS+BQTKs/YEUK36z33KAmBhGrwrW/P
	 rMepceEcIGfRLqJ9yLI87n0AqsAp6F6W8IdQU64QsCgPgZRGM7X1Yahe+yc7Mk2ISByg5
	 fU2LvPvoB1WHUiwCenY1SQU1rzWKSnn2btsmwaUY6neKxodarEvChC8bt9ZmVk/LehmxL
	 tdgEJbOHZCXGyW3K7txKr+zHJNG+GNN9xxraeJ80WHkkUpIo0mzjVrSWofThJyWP3Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9H7TEJZ;
	arc=fail smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6445606A322
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 13:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6445606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9H7TEJZ
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c335ff4666so593150e87.2
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 05:32:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796218322; cv=none;
        d=google.com; s=arc-20260327;
        b=mULWrhYLLSr9xuKT3vU+G52buw2z2lm1glmw9UzkQX8byGODWzZz9B0qtag1JykwPQ
         SlpcDudkbCE6BavoLBU3Cqw4cVwPEahFG0ZXI/0YogTkmrht2fqKZjM4JM55Z9XweOmO
         jVYeUXdjzCfva9wOPoEdVaMqie1mIycmmcnvfqIK3x3hBMY4Bd5RJHX8P3auLzkR2HgV
         mFSg1QEo8eE7WmqOgKEn4h6lvDgOCVy35ffKBTqukTpcU1MKQwQP/4c71DDVD+7uYi5l
         B70lCApXsBB++cDVdURtScYnsTEva5s5t3wkU2oC5axxOlFH8YFqM0t5M1NfMpk8JoCj
         /s2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=114ZBg5wfzejVYYB3lRK/7r354smpvb5iR0kfdArEgE=;
        fh=vS3Sfrfl2uVESShsa1EY03Xs7orRMupOekMNJn7N3to=;
        b=UX2A0F7k2wUI9Y4Qs+Wt/slIIE+IxWRIH+tzLv5LnLVuzhAj8c63ItMjF6e9YQdeeb
         5H8aLF4g7N4nD1sqE3feZAuZwh0VYBdbng3KV+Bt2Y0w+AY5jdTx71e7jUbGgqFGaIiV
         1R2J5vw+ZWRJJ71fKWaCBC/FE8Ri9UaVjyIAp/+sjeFnr3LZsbGZyDGXWVdUCo67yQ51
         7OP3MDfotWLPFFBeAdN7EvtMjTdxp+uIv1VC31uQVoBHakldyJqzcDP9qZPheLcQs6Zf
         2pnHwy77VeuCBqAfILm0qhAd+N25cNJ0MawqLN2v0/Wn+m+1j48hTLwSN6MDIPRqIM98
         PZlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796218322; x=1796823122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=114ZBg5wfzejVYYB3lRK/7r354smpvb5iR0kfdArEgE=;
        b=H9H7TEJZ5rMBHiNzJoFM21o4SolNnrHqqQ6MRa0HnSiGqlYQPkp33lATUQUi7J6Y1A
         4IcupCLzXLh2SHDLJV8nmZ8qiLn96x9/0EPXPR1v7FBT7tp3XHChxduwadT5HYq2BC74
         ZRZSzZTsYTHHQZ/Ny2cx2NPcSYO1TI4xTl//l3RtgPcZC/kqMUb9dklA9F02ZkvzC9gM
         4KhoQTrA6A3EvKyHm4DQrCqGHd46snG5nwhO3H8vSaVat3OL4vujeTpPRWTDfXpJ5l5E
         J6BduzIxtVO2HY9cTDTpmuGbxrf2ZDlCcmSJK0dvbNF97F5bHV6e4VJdmej74haqCp58
         0KBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218322; x=1796823122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=114ZBg5wfzejVYYB3lRK/7r354smpvb5iR0kfdArEgE=;
        b=UAhYRMNlqcyHRnPyR4TBDdmIPx5feChAtWqYapG5y7TZLKzfR+qa1GrPXvC6y+zqZH
         rWBALYwNmX/1ra0B312ZsRC/0TIBbzQD6FQPqEeRgSTyqUbVoWDZiwz4ceBuxUysRLhu
         H1HddFq/Um0cYiTSiQ8bSnpwBCLeN/N+fEHVMORTtSGJpZSFry+L5rpp/BuhRijLzjiS
         0FO9zEAyYDKIDO25tbmb7CV8kQrzDilmxxnYU7F43Ph5N2+BOHByG77gIV4Wgd1sIokP
         oNWgPs8fYlH+D1hgQKBwdDoie5/+MC9V/ZDb+eppgpGOoK4toiE7oKLgxnFxDMuWReJb
         8Idw==
X-Forwarded-Encrypted: i=1; AL+hErH82MLeb+hPqxJcKwW9D1HmnIBmuH0TR0ejXz1PpJjXN29+glRunDBMqfT9kjSfCzBvzDRq/AvN7bAssCZrOA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9HUSIv7krD/rwvT4PT6fNSxpz/vtEqh00hpKqzRHL7KtgF3Pfx
	pu9/OYzUK5rVeOcHQZb9xyq3PJN2tM7y0YfSaOax4HnAGLwZrMoV7EywQ1qR0lyWjuGhFUd+ht6
	z6JEVFn4fLPVAHqykKFd+gXkGd77iRd4=
X-Gm-Gg: AZFdTZeA+65Tx5iZvLUGV7XAVzZh4fxqrMkQVgtijRSB4H3HvsVhMrGL6e5TtBeNmCz
	hKNbBRgZLw9J1e/tVA1LDShtwI863BpamL5tHPIkFtSn4LWOrbyydLoGMkCUp94RoIkfrvOj7Q9
	H3J9DkDSYPwPmkoz9Vp7hmMLNE9081kIOw4L6f7V0UXoz1n7LAPATPPhomQ3kWH3hnqZXKcSA5E
	60CB0JrtFXZmhsxSd3vRL53qPRUvvIo+jA/1MJyb2mJFa0qHTgmJV91SXzFOSIrfLHp39IuisXU
	euWYHzRl/4JrMaHf+1xHoACHWxAIfQsDEtky7n+JAfOe6mH2Wjtke85timw5zQWRUlGB5AZuF9j
	kK3ojLZo0XwN/p9Wc/Jl4Ob6Wj7iQjZo7m4GNEdfcqccqItnsxSEHQQBxQcRyInRPJwFiX4MQ9U
	gKp2artojtSoFd2mwHfYOXnaePFwTsLrvMAqPFW+DydbvHcVBPYQlxpaeboprulccckQ18/vxfj
	TeMlWQy6lP+ZRTDbQVFeTMqEgEv/rYkXBzmdj8JB+lNOG1gtwaCYAg+5sfCK/T0YhblB9EVVi/D
	7SFOVs3wtuuAxWdOImw=
X-Received: by 2002:a05:6512:31d5:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c1bc6b22b3mr14927915e87.2.1796218321833; Wed, 02 Dec 2026
 05:32:01 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-bitfield-conversions-v1-1-2f0b127c0857@nvidia.com>
 <20261201211840.12778-1-ojeda@kernel.org> <DN9TFQTNX1MR.1PSGP4CSESEFF@nvidia.com>
In-Reply-To: <DN9TFQTNX1MR.1PSGP4CSESEFF@nvidia.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 2 Dec 2026 14:31:50 +0100
X-Gm-Features: Aa3M54rYSesQDYEiBFACvugcnEqM-EeIVhJpjNIsPzjOFWGwm209YTjBQo7B83Y
Message-ID: <CANiq72nLEdHKE9MKony5zhsVE29oJeQttEOzM19SdoUP5TYoAA@mail.gmail.com>
Subject: Re: [PATCH] rust: bitfield: add conversions to Bounded of matching width
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, a.hindborg@kernel.org, airlied@gmail.com, 
	aliceryhl@google.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	linux-kernel@vger.kernel.org, lossin@kernel.org, 
	rust-for-linux@vger.kernel.org, simona@ffwll.ch, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, yury.norov@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:23=E2=80=AFAM Alexandre Courbot <acourbot@nvidia.c=
om> wrote:
>
> Note that this is going to create a merge conflict with `drm-rust-next`,
> some of the Tyr code has been updated concurrently. It's a single one
> though, and taking "theirs" should solve it, so more trivial than I
> expected.

Yeah, I saw that once, it should be no problem.

> Which makes me think, there are more patches affecting `num` than I
> initially expected, would it help if I maintained a tree and sent you
> PRs, timed to avoid such conflicts when possible?

If you want to maintain a tree, and send PRs, then that would be very
welcome! But please don't feel like you have to do it just for
conflicts.

Conflicts in general are OK, and Linus prefers to see them rather than
e.g. trees doing backmerges, so delaying work due to conflicts is
generally not needed. And if it is me seeing the conflicts, which I
think is unlikely so far given the trees I take PRs from, the same
applies anyway.

(In any case, if you want the tree, then we can set it up in a moment
-- I usually offer a quick call to explain how PRs usually work, but I
think you have done PRs even a decade ago, so I guess you know how it
all works... :) Though I guess we could take the chance to do the
spreadsheet one we had pending).

Cheers,
Miguel
