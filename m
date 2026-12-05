Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796485376;
	b=yXlI/miA7iwiVsuG7eNuq5EBJe4Qz6KaDJRnzgQS7sWUWcL47wX/qTQTTtSn8l29AALY
	 mEupoR+d0KeB6AEhfHJqYfu1BuPGrxLAw6g0gtCEjgmi+/JCreg78sBjVulK7klaDVOcf
	 6lELEjr+yvy0eNeaMbBX29DTYnurKOCxa7buL01rxnCH/5HAwSkt/DphN7bLIQjz7Uf0p
	 7b9xJfH7/SkF6WvrBd+AbLayGhxgaj0tXu7aIdb3Nig+V6cgE3nhCSgsiO0uPerNigAgY
	 f1JJHrzkCH6q6vNBNHBOlYbIUY4IlfLWdWjcbOUIlUJw6vIbFd+fJ2r/dURVWha4+9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
	b=XEBro4GlCRtNF1MLWEzKtzKFh5vzGzFwRzMC6qqXZNIKsF2beABsOdN/BqMGUi2bhZl4
	 XC5l9bfLgkd27GUqEMoP8Yx4++atzE8OpQNyWhLeYFUyq773ZSNYSaD8Wf9jT5jPFs20x
	 Y3Aw73F6DZfyru3y/jasgh6vMy6XJjstO1+1ZqjKCSyLXEeT+p+QL5oou03+yfigZoAK/
	 qfFZFHG+oKv2o7Y5OwD+F5PTbEYz7VTKJlEY8Htqaf3JPG8YhXgEcAg2N11NzU9gznn+w
	 JB813H96/qVb4nAEm+CIyIMLoE1/C+juBCmIIoRZx0pixJXiNNfhn56FwK9+cY82x9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTySCn6M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E53606A322
	for <rust-for-linux@vger.kernel.org>; Sat,  5 Dec 2026 15:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E53606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTySCn6M
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3aff9070f0dso2306061fa.2
        for <rust-for-linux@vger.kernel.org>; Sat, 05 Dec 2026 07:42:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796485374; cv=none;
        d=google.com; s=arc-20260327;
        b=ZSDJjbnU/W6IlePE302r4eIreCd178RWBpnfly+LAU2VyCUfR/AyhVSVO8E/l5g4sD
         MDCVpWsiG6+VUvoZgWQ+FBo5t2YWVB3ih1O1buit9P36E/ASGFF7mcRbeUeaXWtJjxon
         FjmSEh7rcJiS2qaJQOjYwNZhRm3wWtIzsh6PJidzdWye2hbbelMZq5IZsA45He5+qKE0
         VpWLQPuztV8fW8crR87cgdeSa+EFo0Idpw/J9VZShE8MHLgM0aUFpHXqfx/6mTVZngFr
         cCMwH3aXjURAVx6zX7yicfcD0x2IaDNEJQsnASkzxcwXArgwv4S/jK/pPRBNIqv2Hymv
         9G8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
        fh=pz9W5/f5ikv2BIwlTMLRi0Du1K61pUQferQAKuHpJzs=;
        b=Eafcz2ebZCO1tyELSi/xa4X5LxS/ICTD8vUDLYtPBz2c+Csc/ieXeWRgIVRoHaJ1Fy
         /dVvgRaa8Y2eoTrN6ZvakYmFUjCUqx7EETF/BtD/Lo4l+DOVVcvAYyDOuezmtaEVNyvk
         uN9P0GUzUjbC0kZsr1ye05Y+MplM7fDa4rC/apL8aCWlDSJdiqqHGmMUQxuXPcoQlvsR
         fxcaR0N7bugTDTia2lDuD1/DvQOhzHNF9G0USYw4moOWOrHrjoOqEgw9LbTx1fCBfA00
         Ll8SxxrPvycXTjkifNrIGeJ7C+CwphmJ3P/9NwNGpoIk1FaDJZktfWZ4uP2gMib7KyJo
         o9bA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796485374; x=1797090174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
        b=pTySCn6M07I1xfUHDaTTClHu7Xzxe4r7/t4zLBjSaJUIOPv4kBW3grt5hMcQAUjPDa
         der6fTt8uzKRgDUqxo/I1txbTwNO11yAH/8S0/ou9uyig4yBzXpf3ySXyRYGFIoyTpPS
         aF0aGpBc3G8cFQ8/xWlxPhzGGhnjkMOHMPgWJW8NFO5xxbI09UZkvg5WSlImNNpqNU7j
         iMU7QD7loN87ISQNDO+2mzO5rlwxZCt3Xu6OefEf97TxOhKvSx4soNxZ//oxooD08Ec+
         qu946/SvfSW5Yuiz55/+7SqITOQoVq6NmqdrU6+AXghg6pBPKk2akKNdMARQuhFzFDPs
         Jccw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485374; x=1797090174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
        b=M2zmalWb8wXcxFdU/az1SG5teFFxFoJU+G8cQgbpip6jcoaL7y5X0IIU7+f/8HwFYa
         qf7LKKYmu0w3JfReq+A9UKD5/B1mxGKNMUhj+u/Ie3zt0iTQgXhqbX6VQZ4UIDzEO9ul
         VwmJ7gAxithIjwkBg5zMcpajgVnK+sXMtiegbWglbmGD70nydLuj99mqABpkPCPcy/YU
         z3ZvC1upH3BZKwFipgd01iP+3n7EIEe/ZRxUZZSfiBgz8te97NbkWF3jO1BKlxTfU2o6
         L7y9wypIdduob0e+lxV6GEYgPP6p7pybQxLekWXpjqY1TnFX9SmfF9q2QKnqzgeb7EyX
         ZUgw==
X-Forwarded-Encrypted: i=1; AL+hErGUICJC7GBqFGrQZesQ9mO0KocxDM21eXNsohFeehppyF+L2GbuXbd8jfG2DgVfritV1AYTqtR+re9naZ8W6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGpoazkJ9wuA4UfZkj+3zQ8fzOSbtdnAwK0+PHr2CKsQgFvbAM
	Th9A7UfM0ddlUrts2/P0f7MIaB14CbU/RqItKd1411JXq50xNTZpppVLtLbfkVfkMHxC/yoo4vh
	WQ1OyNIyDhDy2uraVF5EXzQfjwuzABX8=
X-Gm-Gg: AZFdTZcj0kDwU6vQgUNUNTOTBN1UYzBU9chupKiz/jnA6gs5whTRelrMp4I5oD46HQA
	m2McNjwjbfrQ1LU+TY9lrn08f1aRBzl7ldwKg6HPM1AdWLx4oXRwpR8CkdVggj4ToR+WIAZsxI/
	DxzBZ2OgrH0R8wTNTirO64Vmg+xk1vz3al6LZ2yT3RUKzWYFtY4HoHA1eAbiPQD3obIBu7Efh4w
	TzZgZLqgJKHoYh8pmzXajY/jTUU8rLxUp+BT6cMyapXcbo9V9enGXMquJgXGQi48Hh/PG/1vUZB
	n37t1snUPr0ygMOgq/8ql6LYRF+IFWNR+YMr8nR1dFx67brwBu/P6i2s9HH8IgmtAxmCkHod3Xa
	e/TJNeVpNREX/6UTKYlxOHDuc1fq5wd64Q30iU1ZwsY0sMyduvI0ZhbWJ5n+Rh1jp9oeWIval1S
	bCMUMMWgr/vFNHpfH366RZvtEEz13KNzpjCQe9RgV2aFI+pejTuofpcHjzzMgthZj3j6L3eD0Ts
	50adPvDyVv9ViHvz8BSFqgPL4AqmSXtSfzp13T571L5c1objr5RB7HcqwQNHNxHlEOZsw==
X-Received: by 2002:a05:6512:304a:b0:5c0:465:3fc6 with SMTP id
 2adb3069b0e04-5c38baffaf3mr765913e87.4.1796485374109; Sat, 05 Dec 2026
 07:42:54 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106164521.116168-1-atomlin@atomlin.com> <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
In-Reply-To: <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 5 Dec 2026 16:42:42 +0100
X-Gm-Features: Aa3M54qoX6ytJruWtQR89rMYCyC1i_t3DgjZqQowipRcc7xpsm3JSxEWniqhJJ8
Message-ID: <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
Subject: Re: [PATCH v14 0/3] module: Extend module_blacklist parameter to
 built-in modules
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: jpoimboe@kernel.org, arnd@arndb.de, mcgrof@kernel.org, petr.pavlu@suse.com, 
	da.gomez@kernel.org, samitolvanen@google.com, peterz@infradead.org, 
	ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	akpm@linux-foundation.org, gregkh@linuxfoundation.org, mhiramat@kernel.org, 
	neelx@suse.com, da.anzani@gmail.com, sean@ashe.io, chjohnst@mail.com, 
	mproche@mail.com, nick.lane@mail.com, linux-arch@vger.kernel.org, 
	linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:45=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com> w=
rote:
>
> Since v11, this revision has also fixed CONFIG_RUST=3Dy build issues for
> built-in Rust modules (moving struct initcall_modname outside #ifndef
> MODULE for bindgen, adding the Sync wrapper InitcallModname, and allowing
> non_upper_case_globals) as well as handling __modname_ symbols in

This is referring to issues introduced in the series themselves,
right? i.e. the new `initcall_modname` struct. If this is not correct,
then please use a separate Fixes patch.

I am also not sure I understand the "MODULE for bindgen" bit -- unless
I am missing something, it is simply that one shouldn't add the
entries to the sections if it is not a module, just like in `init.h`.
In other words, it is unrelated to `bindgen`.

Thanks!

Cheers,
Miguel
