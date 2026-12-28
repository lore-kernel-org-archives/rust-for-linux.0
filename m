Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.3.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441972;
	b=fsfn8t2oVay4DLE6MTEV0NUnHjXWuwmw5PMrzvrS3sH3LWY2JoS2viulSmnQa5ghflT+
	 nJM0nzg6SlfPofY8uuV9Q7lbb5VIBJltg4/lSJ4O/77xpQPAhdNxYCdCE68h+zWsJA/pv
	 KBA4LSNT3JWU5tmXCLLdDaMW16y7aw8/+RGw5lee1jDMlUfOqyUsof5oYfrYpkmE1OGwd
	 3N/2b+1wBtkAV8QZESGpBAD+FzS4kx9QIT2qJRzROd85Z1/VQRUYRSm/ZgoTkUl40Ftiv
	 Mv1a9DAkj87YVD+BxxWC7zbwVxebuczeew8YjgMVY9uaOQrsCwMNvIQ4FEXR8Edtd6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441972;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 User-Agent:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=FfnDMsRLiEmLtQOWcx/ptH6SxNN+Re/UX57yFygqbQE=;
	b=T3nxv7vddyhZrrMJb+OqoXATU53wNstltSBiwhM4pMwUDffnvhMceOrkLLHZlzfZinkJ
	 wt49ZwS9Snd42wcyRjQcNOtJ4o1IaG3hRa0eIr45vL4evGeXRMs4HWUnz8ArXEcWXmz01
	 +8xHUCFQo39Bj5FVyvpC28e/tx0hHTBGoTwmMEnBoJ+pyt8p+VaKtU5XrrLOH3fyzi1DU
	 WznKSmyi98eTTvuiJ8joXKrEiSx3EzW5BQKglU/kq+5yREyfcnUUNjXS+7bEwy2YQ15rT
	 mZ/wCq7eIz0p7VJEe6vkLJMb4Dzkq5LELoCkpZtDMoV1TVngJOh92VP52487U/9OpOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=faris0x.dev;
	spf=pass smtp.mailfrom=rsend.faris0x.dev;
	dkim=pass header.d=faris0x.dev header.i=@faris0x.dev header.a=rsa-sha256 header.s=resend header.b=esbhfhvm;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=gFACACfw;
	arc=none smtp.remote-ip=54.240.3.9
Received: from a3-9.smtp-out.eu-west-1.amazonses.com (a3-9.smtp-out.eu-west-1.amazonses.com [54.240.3.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEDB606A31F;
	Mon, 28 Dec 2026 07:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BEDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=faris0x.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.faris0x.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=faris0x.dev header.i=@faris0x.dev header.a=rsa-sha256 header.s=resend header.b=esbhfhvm;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=gFACACfw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=faris0x.dev; t=1798441970;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=FfnDMsRLiEmLtQOWcx/ptH6SxNN+Re/UX57yFygqbQE=;
	b=esbhfhvm/p8g2r7pwqRcoa0bTEQ/McHukxwblAxXOjNGd68nhFcL9k8oetg59JYu
	XGNSspIqdju8fC54Oo8GJJ1vQcg+vxCjgUqNUYiFCvqA5taia/l8nQl3tne2nteeCVR
	/+7Y3cZPrwBzG/bxUxKCOqXPKfY6H3ivfGoEJFN0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1798441970;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=FfnDMsRLiEmLtQOWcx/ptH6SxNN+Re/UX57yFygqbQE=;
	b=gFACACfw8TpbvP8oCPlcbVreIU1UJ3h9OPsN0rWrJ3AO3UhL500Lhb81FXuXjdVM
	B3rhX9s5nfXV4aQUiD9DJ1sP9KBEvSPAb6hByH7GjwzKEOrWreOQKb04BckDij0ZxTS
	Y61MlAU7xj3zqHT9YcpEskfyGeKzjZ8yhygwjm3w=
In-Reply-To: <50cbd6985588d57f8a87511e31536c4aff2a8f65.camel@perches.com>
References:
 <010201a2bb6f125c-15fd5fa3-3c03-4d54-b23e-1ce52b40df84-000000@eu-west-1.amazonses.com>
 <50cbd6985588d57f8a87511e31536c4aff2a8f65.camel@perches.com>
User-Agent: Thunderbird for Android
From: Faris Alfarhan <alfarhan@faris0x.dev>
To: joe@perches.com, apw@canonical.com, dwaipayanray1@gmail.com, 
	lukas.bulwahn@gmail.com
Cc: ojeda@kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] checkpatch: add warning for panicking Rust methods
Message-ID: <010201a2bb7eabc9-efbe9155-f586-446f-b11b-43859e2b97ee-000000@eu-west-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Mon, 28 Dec 2026 07:12:50 +0000
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.eu-west-1.DqRHLKijaGMkx+IFVMmt3hrkogvWkP5VTk8ZpHVn0s7vYsmCoNZC0Nnr6UTa5Gx8ibOeK5FaMJCOUZYPFJAJ/ULvApBQ24PbYT191wo90/nz7zwMaAjyu1+l2U50tf8zSKH+cQj37gnFZuf5mMcaehNiTgdHhbVIBDyOlCnwB/U=:1.eu-west-1.xc5b6Z4+0WlftYwtQHAHsTtsfYdZQImSOXWypZD9BdY=:AmazonSES
X-SES-Outgoing: 2026.12.28-54.240.3.9

On 28 December 2026 07:02:48 GMT, Joe Perches <joe@perches.com> wrote:
>On Mon, 2026-12-28 at 06:55 +0000, Faris Alfarhan wrote:
>> Rust panics currently crash the kernel, so warn about common panicking
>> methods such as unwrap() and expect() in patches touching Rust files.
>
>v2: no changelog
>
>why so different?

v2 expanded beyond v1 because v1 only handled same-line raw strings and
checked every .rs file, including host/userspace crates. v2 reworks
raw-string handling, adds nested comment and lifetime handling, excludes
userspace/host-side Rust, and also matches ::unwrap()-style paths.

Apologies, I should have explained that in a changelog, I'll add one in v3.
