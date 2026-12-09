Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810782;
	b=j4C1WUnu+s3Rl6MrQVX9CuUHOSW77gjZ2r4guHDQY4hOSWFi5nuXrUiqKuAP0t3T99MR
	 V7gOC2MerSqAcIEgVROADUw1QBPDRRCe0nx/+OvIqJ4OVjPlAc26fGNCIe2SSXKRXv3I+
	 HfHkgfxdAA4txsTR3x4HueF2cdxRHzr8gRKGCbyUKav4ilmQEbuPRiv07XNg/Dv5/CB//
	 yTR0mpi2+cYr/LR4oHX8/xf3qzliYnErYZtiKU5fXeqL116WOKKjCpBJI3rBtmzFsuxv+
	 8+15BiT477RQj2Ueu/nyHLEN/gQN7LayyKsnBXBb0+lMV+JVv6bODjDDLA57l+DoY3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810782;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=1PW4SdiRRFKWw+RcqtK4fyRierzPVYVFiZO92pOVztDUlr01nd9bNAqDyYlO12eB50CK
	 O1yWJ3wtmWPQl4ZwBORw81c7qVLmamIpEJJHJG3K4L/uWS4evOhpXSKJWd99qj78zmy42
	 o2dDoKD6J6wp14C+sBoyUwYTHxIO8nAeBCOlbRxz56FUxm5wQYfk5JSnTOQYu7TxjGz5f
	 CaSfqn8zJxeRtqK4CgsQzYXbf/q+mnYx+dBtggqRf/qW5WXauxbNbR1baNzcUPWlrWVs2
	 pMZ3NR6j22qRXuMVpyujbv417TMxz8NZtCUajb4TV2c4qDFQHhX3bXRpi+7HVnV9ucQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=WAeWp7xk;
	arc=none smtp.remote-ip=54.240.8.62
Received: from a8-62.smtp-out.amazonses.com (a8-62.smtp-out.amazonses.com [54.240.8.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12906606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 10:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12906606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=WAeWp7xk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810781;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=WAeWp7xkqK5vcO/c37g7/hr6hMLoL6Cy6Wt14A0V2AzGUxdsIaWOVHVtq4M/rtz3
	qJ3z03s7+4mzWQlhatPNzFFvu/gNpRjzkhKJ12I9Dw3G9M0fCtJfXNLVB+GF4lvLczB
	+ZCdbQI4XLa0P0vF9fBmVffG6eSojffi+vSpkKQk=
From: Customer Billing <support@mslogicmx.net>
To: rust-for-linux@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8B?=
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a44b14b-f4a889c6-4e0c-4219-b9dd-985845050a2b-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:06:21 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.62

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8B
