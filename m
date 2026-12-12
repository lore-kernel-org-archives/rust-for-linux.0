Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797049069;
	b=CCPchXhH6LuWmiNcacrV5TJ+6Nl53f5+53fGXmnenXdBxomMV39P0DLKyuxbjVfWAjrl
	 nDLyktkMbjqVLaBRRh5kSxGlOj8QQdeSBJpzxljmBft6Tqk84rO0gRMhY4ENrQHYwDKsM
	 TQ4cmh+/FbDwCKo9Jr5U0/eMa9AY/xu+LgFLy2md0kxJ6pHFOWQVZbAgb07/tCKyIIi1N
	 CVzwvrlo/qgX/XLboQVoEQGktuwupCc48Oz+Vr3VkSsSWoqWQfM/+z5AR5pCWmWdHHN8Q
	 RXvcoN/P3+9LakOvySp8inwTAVM5dg79KcahZ4UhD2ZeNxay2jmSXTcx6LITxaG4MYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jiKu1cVxwe8wYykVYVwN1rmNzKLIy02Ve2EdN1+OhVY=;
	b=nYQxfEuWPx8KMRyR7LibBfCSvyQqz1dnhGhLc8qQQgtBDWJYJCWh7E6n2dkH+80th2Rv
	 ba7A6snc9j1mkjdqdG0t3CX1bF0TIrBIFI4HUQGQh8UOMtvZJ3w/ZA7o4FjOc+QDaGboS
	 31MSFiiNXSTGAaXKAv11LyHFfYDI8hXnevEg49fgn3Xy9jFFNFxc++d6o3LbZNq9YQ1wf
	 S4h2OSNSXqGNjmjdLSLpL2VAnyfCTIZFORlnpghXKGTWhyV9hGY7aXJQxYX8gNoKTPswc
	 Qarh1BSTvl4TdMUfnTCEdWh6+qhr5TEnJCLoTOCvD2MZnG/3LcyXlBMFYNDzjFdUwZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=UOtpmyDO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17ABF606A325
	for <rust-for-linux@vger.kernel.org>; Sat, 12 Dec 2026 04:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17ABF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=UOtpmyDO
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4a75fe043b6so27217fac.0
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 20:17:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797049067; cv=none;
        d=google.com; s=arc-20260327;
        b=Z5bmpRTDY+cVLMTjdQc5TZA37Ztk4lpQG8CcSmrbES2gEAq7co/Uz9vQqW97/jSE85
         HaIfjxOLVPmXWIDnkp4nIv4hWAAlwApsNTLMQzFg/qXTqM5Ed+iYnwkQ9jZ38Rpne3TR
         loa93hX0QQ0lV5o/lVhX5nHhBE7xXwz12BPoG/ADXVE40TnS6Lo5b7MbcsVrjusd4sGN
         evzvcLIksuyhHQkyd+apGpBC582C6eo668GcmYIxGFC9XSvTwLkkFzODgyrc+qCoYgr9
         HNoryLYcSlg4qTSC3djFI7KMtugANkbZVWFmF5aBPlMK6pU1Cx20rotAi9LjhdleXcRn
         5QiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jiKu1cVxwe8wYykVYVwN1rmNzKLIy02Ve2EdN1+OhVY=;
        fh=cN+XtBnyfcszeK5dl0DOqLpHeZeF7xXX6DEJZ5YC9kA=;
        b=NNgxKFKdzYBfLpxEGyBBRX75dUg3Rc3JdhSFPIVW0eW5h055k6A0+5c6OgTV8Cmy5w
         WiGGbb+gmtVz/GIQZOLfb6/LSVtJrRiSTf3JH48P49l8uF0nw6J13E231NgM+mI9Wpyr
         S+r6tLqfLLmiDQGSQWEFjk4MqDYH1TycKd9XbUUmMBGaxpoVd8liytn8XNtugMqGfm0i
         0P6LS/8EyO42fdD1TCjIbKczSTPfgUkh5g3/tJKC7+4j2Ffy8ciOHBAa0WXxSciXGDyY
         vRXBkgFQg1mWd00XKdhWYu+qnqxo3hhIQk3MBt35aBGMY9yS6NB9NmU7QjwMDa4Egoun
         YL4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797049067; x=1797653867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jiKu1cVxwe8wYykVYVwN1rmNzKLIy02Ve2EdN1+OhVY=;
        b=UOtpmyDOlvJTbQT14pnKMwTOHHx7Y0e19bEHh7sZef6BG5vQnfPQvmMCuQNs3GLu6n
         7lA4d5ajpSUA2V/oLJj/Tau1oGmp9iBLhdYBndsy6utV0H5eQFDvaieFXAjeIralRPlQ
         lA7aPO8l9rFozrXbXZ/6+VzjU3f9px+Cn/i0CUf7fzEJGYUH3NoI5sDXEGnkrI2534e8
         qlRUmBuSzIrEDEJcsGWcvrYZvDaf4f7VwvKplxDJsmR3c8UZVbO0KbYXGN7BJDLay/1m
         j/cVNWAffUiU0cnJ90hZbCg077uBxAmXtlT6ydIg2nVdFPF2QXF92/D/kOrb7fVQv9su
         +Zuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049067; x=1797653867;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jiKu1cVxwe8wYykVYVwN1rmNzKLIy02Ve2EdN1+OhVY=;
        b=anjDOdYkATVuCbnwVPG2Vj/q9sKAkq17SZyH7Rc4CPexyF7p1BcG1fYh3Y+t5a69py
         3GPn6HASHhpdNMi4n5aTIn7iKnTzT4hytdQHwUCi48/Mib4eM4IKTYk6i42H5h9mjx6A
         rRqYp0O5VP7MnmWaMAWYj9Ce5HmSEeIBDyhRfDd9RcuM1FPUFlWEmvNwBsepR1mSenqN
         ZC5OT1Qo+4ycoeI+eT6jIRlQ5L1RNPcLjrrEnpSH81mubh8ZaD4kUFpl7ybBnkpE6eRL
         qCtOhU5itspUa06k+Kd5BmGdN1mlf+CfDi96XW18vloEAb28kBwxqHmDwNsxjLfifuwV
         nTCg==
X-Forwarded-Encrypted: i=1; AL+hErFJUUQcQF42D1lJbY8ecB93mdHq1LZF+E4xxPbGYnXdJz3069EOTTG3sKRwSqTskwAnNFvKkaVvGl2vVsUe2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9/0qBbiP9bvTedHwTdoXuV9t13eUqW0aJlUsBrsJjiwlhfP6z
	dq09XSPsK9ZPS9a7WekwN47Sjn/F7kiG4FtFTE4AKT+U0ias8HzYsdYoLZ+eYp+8ftmG+zqJLN9
	TWAOXulJqOz7wqgfIFJqWi9JpX10ODRWL9tzXSYy2IQ==
X-Gm-Gg: AZFdTZehO/iKTP1/Op63oMxhOdXrRwxLunq7jSQUkYxnyHDSu4nv60lWinGe49CDpFt
	E2OHVSF9Heqg9lT1wgJE7Gm5zJhs7etaIX3wBgugkOt0fRqq8/C1KNtM3bR2yZCrvX9QBHaBU+F
	q2DU1qKr002p6kHtnb2h6pV+h8qOSMMeSXgOcHSt4fdUjw8tCeTT3o7FXA6GMplIjOMYthIwpDj
	2UT+PLlx6YIuMf+CHA5GXaBA/B4X0DUL/FDb72oRice/QlRd0TndeA3K/1Mh3OiW3LyrIvilYnj
	4sR7RZgRL8u82rS2i6ywI2HBPXK+qL9qoUPLRpcVP6xZgMUga3rnmcEuk9fBuTo3rybuiNCNpqo
	pmZKeEL+AzQZE/f4Xq84yWCnYxd9bKFAIB9mZ8A==
X-Received: by 2002:a05:687c:43c1:20b0:441:21b4:c9ee with SMTP id
 586e51a60fabf-4fda3caf41fmr1403658fac.1.1797049066918; Fri, 11 Dec 2026
 20:17:46 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-update-hw-nodes-arg-v2-1-e07646834b0c@kernel.org>
In-Reply-To: <20261210-update-hw-nodes-arg-v2-1-e07646834b0c@kernel.org>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Fri, 11 Dec 2026 20:17:36 -0800
X-Gm-Features: Aa3M54p2Z8M2XA_Hdrb4PsEoMn1q1h9RvnAdEc3swHKh9l8rh7QNjVsykrbVvLI
Message-ID: <CADUfDZo5kdDQUQj84LVF02+v+W0Otpwhbx3emOUD6b1yAxw96g@mail.gmail.com>
Subject: Re: [PATCH v2] block: change arg type of blk_mq_update_nr_hw_queues()
 to unsigned
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:22=E2=80=AFAM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> The parameter nr_hw_queues of blk_mq_update_nr_hw_queues() is a signed
> integer, while the field nr_hw_queues of struct blk_mq_tag_set that it
> updates is unsigned. A negative number of hardware queues has no
> meaning.
>
> Change the type of the parameter to unsigned int to match the field.
> Cascade the change to the static functions
> __blk_mq_update_nr_hw_queues() and blk_mq_prealloc_tag_set_tags().
>
> This is a cleanup. It does not change behavior for any practical use
> case. The result is the same for all values up to INT_MAX, and a
> hardware queue count above that is not realistic.
>
> This change is motivated by upcoming changes additions to the Rust block
> layer API. Rust has no implicit conversion between integer types, so a Ru=
st
> wrapper for this function that handles the queue count as u32, the type o=
f
> the field, needs a cast or a range check when the parameter is signed. Wi=
th
> an unsigned parameter, the value is passed as is.
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> ---
> Changes in v2:
> - Retitle the patch, it is a cleanup and not a fix (Jens).
> - Reword the commit message and drop the claim that the signed type is
>   wrong (Bart, Jens).
> - State that behavior does not change for practical use cases (Bart).
> - Describe the Rust motivation in the commit message (Jens).
> - Use unsigned int and %u in the fallback path of
>   __blk_mq_update_nr_hw_queues() as well.
> - Rebase on v7.4-rc2.
> - Link to v1: https://msgid.link/20260608-update-hw-nodes-arg-v1-1-19aba4=
40b32e@kernel.org
> ---
>  block/blk-mq.c         | 17 +++++++++--------
>  include/linux/blk-mq.h |  2 +-
>  2 files changed, 10 insertions(+), 9 deletions(-)
>
> diff --git a/block/blk-mq.c b/block/blk-mq.c
> index 5ae22d556540..65835caa2922 100644
> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -4857,10 +4857,10 @@ static void blk_mq_update_queue_map(struct blk_mq=
_tag_set *set)
>
>  static struct blk_mq_tags **blk_mq_prealloc_tag_set_tags(
>                                 struct blk_mq_tag_set *set,
> -                               int new_nr_hw_queues)
> +                               unsigned int new_nr_hw_queues)
>  {
>         struct blk_mq_tags **new_tags;
> -       int i;
> +       unsigned int i;

Pre-existing, but looks like the while (--i >=3D set->nr_hw_queues) in
the out_unwind path could underflow and loop forever if
set->nr_hw_queues =3D=3D 0? while (i > set->nr_hw_queues) { --i; /* ... */
} would seem safer.

Regardless,
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

>
>         if (set->nr_hw_queues >=3D new_nr_hw_queues)
>                 return NULL;
> @@ -5171,12 +5171,12 @@ static int blk_mq_elv_switch_none(struct request_=
queue *q,
>  }
>
>  static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
> -                                                       int nr_hw_queues)
> +                                        unsigned int nr_hw_queues)
>  {
>         struct request_queue *q;
> -       int prev_nr_hw_queues =3D set->nr_hw_queues;
> +       unsigned int prev_nr_hw_queues =3D set->nr_hw_queues;
>         unsigned int memflags;
> -       int i;
> +       unsigned int i;
>         struct xarray elv_tbl;
>         struct blk_mq_tags **new_tags;
>         bool queues_frozen =3D false;
> @@ -5232,9 +5232,9 @@ static void __blk_mq_update_nr_hw_queues(struct blk=
_mq_tag_set *set,
>                 __blk_mq_realloc_hw_ctxs(set, q);
>
>                 if (q->nr_hw_queues !=3D set->nr_hw_queues) {
> -                       int i =3D prev_nr_hw_queues;
> +                       unsigned int i =3D prev_nr_hw_queues;
>
> -                       pr_warn("Increasing nr_hw_queues to %d fails, fal=
lback to %d\n",
> +                       pr_warn("Increasing nr_hw_queues to %u fails, fal=
lback to %u\n",
>                                         nr_hw_queues, prev_nr_hw_queues);
>                         for (; i < set->nr_hw_queues; i++)
>                                 __blk_mq_free_map_and_rqs(set, i);
> @@ -5274,7 +5274,8 @@ static void __blk_mq_update_nr_hw_queues(struct blk=
_mq_tag_set *set,
>                 __blk_mq_free_map_and_rqs(set, i);
>  }
>
> -void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set, int nr_hw_qu=
eues)
> +void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
> +                               unsigned int nr_hw_queues)
>  {
>         down_write(&set->update_nr_hwq_lock);
>         mutex_lock(&set->tag_list_lock);
> diff --git a/include/linux/blk-mq.h b/include/linux/blk-mq.h
> index 1a2f8d48adc4..57b113e9da43 100644
> --- a/include/linux/blk-mq.h
> +++ b/include/linux/blk-mq.h
> @@ -977,7 +977,7 @@ unsigned int blk_mq_num_online_queues(unsigned int ma=
x_queues);
>  void blk_mq_map_queues(struct blk_mq_queue_map *qmap);
>  void blk_mq_map_hw_queues(struct blk_mq_queue_map *qmap,
>                           struct device *dev, unsigned int offset);
> -void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set, int nr_hw_qu=
eues);
> +void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set, unsigned int=
 nr_hw_queues);
>
>  void blk_mq_quiesce_queue_nowait(struct request_queue *q);
>
>
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> change-id: 20260608-update-hw-nodes-arg-940ecec0380a
>
> Best regards,
> --
> Andreas Hindborg <a.hindborg@kernel.org>
>
>
>
