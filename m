Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960480;
	b=f7py1SMr/cOGaL/HCDyl8tnztC1yOUxCJSILy0aH3PAX5MP0z9b2hl1meUVNw3tYaz3v
	 sZdVVCjPP6CMeeYgnNedxpuAwbbTxsJnBMmo/vBEoVYMFmhSoX12JEQvemEWrY8mOgIcP
	 QmpfQ6fQ0V6+Es6mbp2B/vzyrcA6fBo2Yl1pISS9Y4Pho4nbofqXfZDo30hMsa4cJW9xD
	 lUvefMDNE9UKMi1tItl+0+D2o5mxz/lFiIyOJZrcC7ni2jVdaZxRIO1DkB4yJXtGjsFNW
	 WVoPGXFa50DHdJa6WURHw5ts82UHqdtAXt5z6983nMW2xUFpfHCEez3sTRqbcIYUxpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gRGzqmUh2ro5OO+EqxZdPLdck6Ndw5ld/dXIW/Y5cGY=;
	b=yHaj4PVGP6E/D79iXv7QZfP99wmMHOAf4vQNo6lD3wLRdKwnedL8hnG0nuSJ2ienGXYh
	 ihn0onfjYMbYqDfbqToEX82swqoXZvxcZytSVBFBnKbuiaowKfGiOvZVKM9F8ZDwLDu4E
	 wPJJe8auBxIpuSwtfIANGIMiy72drFilzlK7zyy0dpOraue9jskerLLJUyWKABBW7lEoH
	 Zne8JkL3SNOafyBPOf5z1w0pZHZI/mMoGzQrqlEVCASlpOVXgoOOby61UQ958m5ypE9E/
	 cc/TYgzx4/B2rZqkt2yArpZzq0zua27W1VAIJ0J4/nwEYGqnQMcsYgHepfXg4NArulA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DBejchuk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F12A606A31C
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 13:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F12A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DBejchuk
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-679a254a724so3315603d50.0
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 05:54:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795960478; cv=none;
        d=google.com; s=arc-20260327;
        b=TWX9z6zMpDhxD47gmZhI+eq5uASTQI+timeTHlT3hyICZMhrV5+qW2p7SVlWTH/08z
         tbzIaj2JguOprHRPz0wqlZl7JtGRMbQOi7mrw/1XGy3hgYf233OeoZGR7sF+ZbuBYLpk
         bq5r/85PIjnxdC4ZtYmoU1UHWkSb9NqKoVQ+Qg8xg8xuni5nKwqII3oZyv4SjcOb13DS
         QovV67W+giwGwRHR4hHmUUU7I+ft0nGNC23+Cp2GRTKD1vz+PFk6ASBokgYcJ1wwVSXK
         HHuvUl3eNjeyi8Pk2UfzVo8YaD9onRiA0idvW0N85KWe2fpEcC9LsziP8E9AdH6C/SEG
         WqEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gRGzqmUh2ro5OO+EqxZdPLdck6Ndw5ld/dXIW/Y5cGY=;
        fh=IY8IIARKDWGS/qdotBF8vK0+QYce95txy00ekCKAvcI=;
        b=dxJ+HqpESrrsNeUlYwSshtqN+9Wd7FeCsTwwwc96ki+Mqo0PNUlNBycyGik3/YjG5B
         fyGy4VFfkZrML0s69+xyzUS9r3NLH1BUxnDYftPNzNymwJUB7lJnZRwtyvKLWwhzJjmw
         kHhFi6qgSnikqhjpu2uAwvqFSgULK8xojkrepkUhDSmRZw28Ttn3NnMHHYTeKvxdaur5
         6fe+4bJsq0GtQxShVnEyMG7pVz8qZoLImOnMjqByht8XJLd1uqruF2Ptk7NKoXofHzt/
         6Zqens+HkvuG7IXzqYxN46D4zHK+DZJghBJCrqJ6daGoF6wfbvExyb+fIFXNpWZGmrks
         Xnfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960478; x=1796565278; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gRGzqmUh2ro5OO+EqxZdPLdck6Ndw5ld/dXIW/Y5cGY=;
        b=DBejchukbJN5CqoI2D1mKs8R6aPlIxpwjpgVpdVMfeDUGppD4ipzqsvWomaBspxrDY
         DnnmRdPCYmDJzj37i19+ZxiEA5/+WCDy5xOsW5M6zd+yALOeNx+atUF9RaWxmwh/srlb
         O6AE9ci/WRJNiwMvWbKWiQqr2wbg17cS4vtJU83je90xImcEAPACfhVxfv4HQtAucrXr
         fEQUpBHhNy0LoDL5w9Hcs+mQZFh/RMM1ZcXbCE8+HIwvD5NWQV+0ngUylklVuhJjvCSV
         6pyXVStprk6mWws5VnpwyleiQzBJdVbW3rqTRtehPWeoycq78GQTGHPBZsotGZw3XbQc
         /o8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960478; x=1796565278;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gRGzqmUh2ro5OO+EqxZdPLdck6Ndw5ld/dXIW/Y5cGY=;
        b=f/qc3Lwvyv4XwHdQAqj8f68Fla5sTOnlu88TyE8xnEsa+6HwGqNA5oIQqkDr86xowa
         Fbzxs1NRIaQ9XsNCrY4PkM8FQlXHZLUPz3PV1E6zBi/y0eOfjEvOJGt6EPh9J4qtHRzc
         AzJER/jfbtLcr/G1zbB18mn5JKu4yqEE6TZbQEWcOXnC7I4SRFF5111qT1OFazJQWRD/
         hR8oajBfpNZVyD53ORKrqnoSE9RNnGXVCkPpUExJJtD8rDd3ZJQpFHe/xvrby5ZJrG37
         L4JGW0nI2KrPGaGCyvwbD4O3l5VcThOIg2UAJnOSGZpVWQEQXiWzX1Jqymuc8Zu2K4pO
         8q/w==
X-Forwarded-Encrypted: i=1; AL+hErE6I8L98gv0eMGQcfl8Dtp1Ze77dPYBoPQ886w37y4vecCTSIDvmpMQ4krhrrv0n1f5VdjGq12eEBV3c/FZ/w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+xnTD1IadZU8Vilu8OKoum9tJwnUNP4yLBpMEVqpL2laeqxA1D
	Zd5JUxkVqgY+0IM9yqn3mUbpK122Uz1v//bOaWf4e1BK8x4JG3eEm9fChjqvt0W7biZ82PRPKoh
	RFmTSxoR6pVTfXBuMym39ylzAqrCHsR0=
X-Gm-Gg: AZFdTZcF2JeKFPYzBi5Lf/kxMlwSjlEs5n+yJrj36Aw41jY8cqtPT7l3vCf0RDmr5Aq
	iQiOU3/zNrIg8DM/3KakherF3STuDU4stOYZuuyUEC+9AM3bgCBOnj8091CP6YEC4Df4eDV09E6
	y/MAepONQIol58+HdvcEQx41Fg1FMXc2C+8y3EA2UiUoE4tOy6uL+nNu54Q3rlQX0loHbNEQDca
	+nRvKRWHwAxOX8dhMdjtYsRsrk8/gCwi24c+gQOeCt9bz6H2Vn+P9KGQz2ANd0UFM21FRDXr53N
	gELvybnShNnttckUZAT2U8KzS79h1c9xu0KZxXwG30dmjhe+FbubuX4s7eyrWZtXqX1+8O1lUXh
	eOjitrSxkAVnU0vHQg5TtNyft1Bn3YyDzMpEtRZrEb6PJpHBLZf6ctQkC+6HkULqGrFE9JQ==
X-Received: by 2002:a05:690e:12ca:b0:67e:596:c195 with SMTP id
 956f58d0204a3-67e0596c373mr12923209d50.69.1795960478415; Sun, 29 Nov 2026
 05:54:38 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128175631.27887-1-adhyanshverma2010@gmail.com>
 <20261128194924.53915-1-adhyanshverma2010@gmail.com> <2026112904-swimming-error-d7d2@gregkh>
In-Reply-To: <2026112904-swimming-error-d7d2@gregkh>
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
Date: Sun, 29 Nov 2026 19:24:27 +0530
X-Gm-Features: Aa3M54pSTIXLSpBX-xlXlAePn2mCSK32Q3akJeRhgTAoFRUXU92szrmYS4mrRxQ
Message-ID: <CACyGsJ3o4Fzgderu3+ZDTkgantnZyUa5r1FOpWWUo+Rc6W+FtQ@mail.gmail.com>
Subject: Re: [PATCH v3] rust_binder: unfreeze process before returning on
 allocation failure
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alice Ryhl <aliceryhl@google.com>, Carlos Llamas <cmllamas@google.com>, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Understood. My mail to vger had been rate-limited for few hours,
so patches piled up and I sent them all in one burst once it cleared.

I'll space submissions out from now on.
Sorry for the flood, and thanks for the patience and mentorship to me,
being new.

Once again,
-Thank You
-Adhyansh Verma


On Sun, Nov 29, 2026 at 5:55=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Sun, Nov 29, 2026 at 01:19:24AM +0530, Adhyansh Verma wrote:
> > In Process::ioctl_freeze(), when info.enable =3D=3D 0 (unfreeze request=
),
> > the driver calls self.prepare_freeze_messages()? before acquiring
> > self.inner.lock() to reset inner.is_frozen =3D IsFrozen::No.
> >
> > If prepare_freeze_messages() fails due to memory allocation failure
> > (AllocError), the ? operator immediately returns Err(ENOMEM).
> > Consequently, inner.is_frozen is never updated to IsFrozen::No, leaving
> > the target process permanently frozen. Furthermore, preparing messages
> > with GFP_KERNEL before clearing is_frozen leaves a window where
> > concurrent operations observe stale IsFrozen::Yes, failing early in
> > top-level ioctl_freeze() leaves other binder contexts of the process
> > frozen, and dropping unfreeze notifications on allocation failure leave=
s
> > freeze listeners out of sync.
> >
> > Unfreezing the process itself is a zero-allocation operation and must
> > succeed so that incoming transactions are not blocked.
> >
> > Update ioctl_freeze() to:
> > - Reset inner.is_frozen =3D IsFrozen::No, inner.sync_recv =3D false, an=
d
> >   inner.async_recv =3D false under lock before calling
> >   prepare_freeze_messages(), avoiding race windows with concurrent
> >   operations.
> > - Maintain a freeze_version counter on ProcessInner incremented on ever=
y
> >   is_frozen transition, allowing FreezeListener instances to detect sta=
te
> >   changes and avoid suppressing notifications even if an intermediate
> >   notification could not be allocated due to OOM.
> > - Continue unfreezing all matching process contexts in top-level
> >   ioctl_freeze() even if message preparation on one context fails.
> > - Return Err(ENOMEM) after ensuring processes have been unfrozen if
> >   prepare_freeze_messages() fails.
> >
> > Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> > Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
> > ---
> > v2 -> v3:
> > - Add freeze_version counter to ProcessInner and track last_freeze_vers=
ion
> >   on FreezeListener so that listeners detect state transitions even if
> >   unfreeze notification allocation fails under OOM
> > v1 -> v2:
> > - Clear inner.is_frozen, sync_recv, and async_recv under lock before
> >   calling prepare_freeze_messages() to prevent concurrent callers from
> >   observing stale IsFrozen::Yes state
> > - Iterate through all matching process contexts in top-level
> >   ioctl_freeze() during unfreeze, ensuring all contexts are unfrozen ev=
en
> >   if one hits an allocation error
>
> Please slow down.  Worst case, wait 24 hours between patches.  There is
> no rush here.
>
> thanks,
>
> greg k-h
